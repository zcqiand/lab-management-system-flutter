import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:lab_management_system_flutter/core/api/session_guard.dart';
import 'package:lab_management_system_flutter/core/auth/providers.dart';
import 'package:lab_management_system_flutter/core/auth/token_store.dart';
import 'package:lab_management_system_flutter/features/receipts/receipt_providers.dart';
import 'package:lab_management_system_flutter/features/report_preview/pdf_preview_vm.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart'
    hide AuthState;

import '../../fakes/in_memory_token_store.dart';

/// rules/print 独立 dio 接线（接样单全字段表单镜像批 Task 1）：
/// - baseUrl 各自独立基址（rulesBaseUrlProvider/printBaseUrlProvider 缝，
///   生产吃 dart-define，测试 override 假 URL 钉真断言）
/// - refresh 域=会话基址硬不变式（android PrintWire.kt/ReportPdfPreviewWire.kt
///   镜像）：rules dio 401 → refresh POST 打会话 dio，不打 rules 各自域。
class _Probe extends Interceptor {
  final List<Uri> uris = <Uri>[];
  String? lastAuthHeader;
  String? acceptLanguage;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    uris.add(options.uri);
    final h = options.headers['Authorization'];
    if (h is String) lastAuthHeader = h;
    final al = options.headers['Accept-Language'];
    if (al is String) acceptLanguage = al;
    handler.next(options);
  }
}

/// Important 1 缝：readRefreshToken 平台异常（flutter_secure_storage 现实路径）。
class _ThrowingRefreshReadStore extends InMemoryTokenStore {
  @override
  Future<String?> readRefreshToken() async =>
      throw StateError('storage read failed');
}

class _Rig {
  _Rig({InMemoryTokenStore? storeOverride})
    : store = storeOverride ?? InMemoryTokenStore() {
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
    printDio.interceptors.add(printProbe);
    // 401→重放同路径需按 Authorization 头分流（UrlRequestMatcher 只比 path，
    // 后注册顶掉前者）；GET 无体，FullHttpRequestMatcher 按头子集匹配可分流。
    rulesAdapter = DioAdapter(dio: rulesDio);
    printAdapter = DioAdapter(dio: printDio);
  }

  final TokenStore store;
  final guard = SessionGuard();
  final sessionDio = Dio(BaseOptions(baseUrl: 'http://session-host:5201'));
  final sessionProbe = _Probe();
  final rulesProbe = _Probe();
  final printProbe = _Probe();
  late final DioAdapter sessionAdapter;
  late final DioAdapter rulesAdapter;
  late final DioAdapter printAdapter;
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

  test('store 读 RT 抛错 → 原请求不挂死，按换发失败落 guard', () async {
    // trace: refresh-read-throw
    final rig = _Rig(storeOverride: _ThrowingRefreshReadStore());
    addTearDown(rig.dispose);
    await rig.store.save(accessToken: 'jwt-access-1');
    rig.rulesAdapter.onGet(
      '/api/rules-ping',
      (server) => server.reply(401, {'message': 'expired'}),
    );
    // refresh 路由给了成功应答——但读 RT 就炸，根本不该发 refresh。
    rig.sessionAdapter.onPost(
      '/api/auth/refresh',
      (server) => server.reply(200, _refreshBody),
    );
    var fired = 0;
    rig.guard.onUnauthorized = () => fired++;

    // timeout 护栏：挂死（future 永不完成）也是失败，不只 401 形状错。
    await expectLater(
      rig.rulesDio
          .get<dynamic>('/api/rules-ping')
          .timeout(const Duration(seconds: 5)),
      throwsA(isA<DioException>()),
    );
    expect(rig.sessionProbe.uris, isEmpty);
    expect(fired, 1);
  });

  test('rules+print 并发 401 → 共享单飞只发一次 refresh，双方都拿到新 token', () async {
    // trace: refresh-shared-inflight
    final rig = _Rig();
    addTearDown(rig.dispose);
    await rig.store.save(
      accessToken: 'jwt-access-1',
      refreshToken: 'jwt-refresh-1',
    );
    final routes = [
      (rig.rulesAdapter, '/api/rules-ping'),
      (rig.printAdapter, '/api/print-ping'),
    ];
    for (final (adapter, path) in routes) {
      adapter.onGet(
        path,
        (server) => server.reply(401, {'message': 'expired'}),
        headers: const {'Authorization': 'Bearer jwt-access-1'},
      );
      adapter.onGet(
        path,
        (server) => server.reply(200, {'ok': true}),
        headers: const {'Authorization': 'Bearer jwt-access-2'},
      );
    }
    // delay 拉宽并发窗：两 401 都落进同一换发批，单飞断言确定性。
    rig.sessionAdapter.onPost(
      '/api/auth/refresh',
      (server) => server.reply(
        200,
        _refreshBody,
        delay: const Duration(milliseconds: 50),
      ),
    );
    var fired = 0;
    rig.guard.onUnauthorized = () => fired++;

    final results = await Future.wait<dynamic>([
      rig.rulesDio.get<dynamic>('/api/rules-ping').then<dynamic>((r) => r.data),
      rig.printDio.get<dynamic>('/api/print-ping').then<dynamic>((r) => r.data),
    ]);

    expect(results[0], {'ok': true});
    expect(results[1], {'ok': true});
    expect(rig.sessionProbe.uris.length, 1);
    expect(
      rig.sessionProbe.uris.single,
      Uri.parse('http://session-host:5201/api/auth/refresh'),
    );
    expect(rig.rulesProbe.lastAuthHeader, 'Bearer jwt-access-2');
    expect(rig.printProbe.lastAuthHeader, 'Bearer jwt-access-2');
    expect(fired, 0);
  });

  test('print dio render 带 Accept-Language 头，templates/schema 两步不带（// fn: M03.F09.I03）', () async {
    final rig = _Rig();
    addTearDown(rig.dispose);
    final chain = DioPrintChain(PrintApi(rig.printDio, standardSerializers));
    rig.printAdapter.onGet(
      '/api/print/templates',
      (server) => server.reply(200, <Map<String, dynamic>>[
        {
          'code': 'RNTEST',
          'fileName': '101_水泥检测报告.pdf',
          'name': '水泥检测报告',
          'version': 1,
        },
      ]),
    );
    rig.printAdapter.onGet(
      '/api/print/templates/RNTEST/schema',
      (server) => server.reply(200, {
        'code': 'RNTEST',
        'fieldKeys': <dynamic>['a'],
      }),
    );
    rig.printAdapter.onPost(
      '/api/print/render',
      (server) => server.reply(200, '%PDF-fixture'),
      data: Matchers.any,
    );

    await chain.templates();
    await chain.schema('RNTEST');
    expect(
      rig.printProbe.acceptLanguage,
      isNull,
      reason: 'templates/schema 两步不带 Accept-Language 头',
    );

    await chain.render('RNTEST', {'a': 'b'}, locale: 'en');
    expect(
      rig.printProbe.acceptLanguage,
      'en',
      reason: 'render 步带 Accept-Language: <locale>，print 侧按头选模板语种',
    );
  });
}
