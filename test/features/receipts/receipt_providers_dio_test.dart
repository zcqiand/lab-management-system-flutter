import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:lab_management_system_flutter/core/api/session_guard.dart';
import 'package:lab_management_system_flutter/core/auth/providers.dart';
import 'package:lab_management_system_flutter/features/receipts/receipt_providers.dart';

import '../../fakes/in_memory_token_store.dart';

/// rules/print 独立 dio 接线（接样单全字段表单镜像批 Task 1）：
/// - baseUrl 各自独立基址（rulesBaseUrlProvider/printBaseUrlProvider 缝，
///   生产吃 dart-define，测试 override 假 URL 钉真断言）
/// - refresh 域=会话基址硬不变式（android PrintWire.kt/ReportPdfPreviewWire.kt
///   镜像）：rules dio 401 → refresh POST 打会话 dio，不打 rules 各自域。
class _Probe extends Interceptor {
  final List<Uri> uris = <Uri>[];
  String? lastAuthHeader;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    uris.add(options.uri);
    final h = options.headers['Authorization'];
    if (h is String) lastAuthHeader = h;
    handler.next(options);
  }
}

class _Rig {
  _Rig() {
    sessionDio.interceptors.add(sessionProbe);
    sessionAdapter = DioAdapter(
      dio: sessionDio,
      matcher: const UrlRequestMatcher(),
    );
    container = ProviderContainer(
      overrides: [
        dioProvider.overrideWithValue(sessionDio),
        tokenStoreProvider.overrideWithValue(store),
        sessionGuardProvider.overrideWithValue(guard),
        rulesBaseUrlProvider.overrideWithValue('http://rules-host:5214'),
        printBaseUrlProvider.overrideWithValue('http://print-host:5215'),
      ],
    );
    rulesDio = container.read(rulesDioProvider);
    printDio = container.read(printDioProvider);
    rulesDio.interceptors.add(rulesProbe);
    // 401→重放同路径需按 Authorization 头分流（UrlRequestMatcher 只比 path，
    // 后注册顶掉前者）；GET 无体，FullHttpRequestMatcher 按头子集匹配可分流。
    rulesAdapter = DioAdapter(dio: rulesDio);
  }

  final store = InMemoryTokenStore();
  final guard = SessionGuard();
  final sessionDio = Dio(BaseOptions(baseUrl: 'http://session-host:5201'));
  final sessionProbe = _Probe();
  final rulesProbe = _Probe();
  late final DioAdapter sessionAdapter;
  late final DioAdapter rulesAdapter;
  late final ProviderContainer container;
  late final Dio rulesDio;
  late final Dio printDio;

  void dispose() => container.dispose();
}

/// LoginResponse 必填面：token/user/tenants；refreshToken 契约可选。
const _refreshBody = <String, dynamic>{
  'token': 'jwt-access-2',
  'refreshToken': 'jwt-refresh-2',
  'user': {'id': 'u-1', 'username': 'alice', 'displayName': ''},
  'tenants': <dynamic>[],
};

void main() {
  test('rules dio baseUrl=rulesBaseUrlProvider 值', () {
    // trace: rules-dio-baseurl
    final rig = _Rig();
    addTearDown(rig.dispose);
    expect(rig.rulesDio.options.baseUrl, 'http://rules-host:5214');
  });

  test('print dio baseUrl=printBaseUrlProvider 值', () {
    // trace: print-dio-baseurl
    final rig = _Rig();
    addTearDown(rig.dispose);
    expect(rig.printDio.options.baseUrl, 'http://print-host:5215');
  });

  test('rules dio 401 → refresh POST 打会话基址 → 新 token 重放成功', () async {
    // trace: refresh-domain
    final rig = _Rig();
    addTearDown(rig.dispose);
    await rig.store.save(
      accessToken: 'jwt-access-1',
      refreshToken: 'jwt-refresh-1',
    );
    // rules 路由按 Authorization 分流：旧 token→401，新 token→200。
    rig.rulesAdapter.onGet(
      '/api/rules-ping',
      (server) => server.reply(401, {'message': 'expired'}),
      headers: const {'Authorization': 'Bearer jwt-access-1'},
    );
    rig.rulesAdapter.onGet(
      '/api/rules-ping',
      (server) => server.reply(200, {'ok': true}),
      headers: const {'Authorization': 'Bearer jwt-access-2'},
    );
    rig.sessionAdapter.onPost(
      '/api/auth/refresh',
      (server) => server.reply(200, _refreshBody),
    );

    final res = await rig.rulesDio.get<dynamic>('/api/rules-ping');

    expect(res.data, {'ok': true});
    expect(rig.sessionProbe.uris, <Uri>[
      Uri.parse('http://session-host:5201/api/auth/refresh'),
    ]);
    expect(rig.rulesProbe.lastAuthHeader, 'Bearer jwt-access-2');
    expect(await rig.store.readAccessToken(), 'jwt-access-2');
    expect(await rig.store.readRefreshToken(), 'jwt-refresh-2');
  });

  test('refresh 自身失败 → guard.fire（清会话语义保持）', () async {
    // trace: refresh-fail-guard
    final rig = _Rig();
    addTearDown(rig.dispose);
    await rig.store.save(
      accessToken: 'jwt-access-1',
      refreshToken: 'jwt-refresh-1',
    );
    rig.rulesAdapter.onGet(
      '/api/rules-ping',
      (server) => server.reply(401, {'message': 'expired'}),
    );
    rig.sessionAdapter.onPost(
      '/api/auth/refresh',
      (server) => server.reply(401, {'message': 'invalid refresh token'}),
    );
    var fired = 0;
    rig.guard.onUnauthorized = () => fired++;

    await expectLater(
      rig.rulesDio.get<dynamic>('/api/rules-ping'),
      throwsA(isA<DioException>()),
    );
    expect(rig.sessionProbe.uris, <Uri>[
      Uri.parse('http://session-host:5201/api/auth/refresh'),
    ]);
    expect(fired, 1);
  });
}
