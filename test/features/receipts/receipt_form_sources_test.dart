import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:lab_management_system_flutter/generated/rules_api/lab_rules_generated.dart'
    hide standardSerializers;
// rules 模型只在 rules 包 serializers 注册，构造须传本包（shared 的解码即空）。
import 'package:lab_management_system_flutter/generated/rules_api/serializers.dart'
    as rules_serializers;
import 'package:lab_management_system_flutter/features/receipts/receipt_form_sources.dart';

const _now = '2026-12-12T00:00:00Z';

Map<String, dynamic> _listBody(
  List<Map<String, dynamic>> items,
  int pageSize,
) => <String, dynamic>{
  'items': items,
  'page': 1,
  'pageSize': pageSize,
  'total': items.length,
};

final Map<String, dynamic> _reportNamesBody = _listBody(<Map<String, dynamic>>[
  <String, dynamic>{
    'code': 'RN-1',
    'name': '抗压',
    'sortOrder': 1,
    'createdAt': _now,
    'updatedAt': _now,
  },
], 200);

final Map<String, dynamic> _standardsBody = _listBody(<Map<String, dynamic>>[
  <String, dynamic>{
    'code': 'GB-1',
    'name': 'GB/T 50081-2019',
    'status': 'active',
    'sortOrder': 1,
    'createdAt': _now,
    'updatedAt': _now,
  },
], 200);

final Map<String, dynamic> _parametersBody = _listBody(<Map<String, dynamic>>[
  <String, dynamic>{
    'code': 'P-1',
    'name': '抗压强度',
    'sourceType': 'official',
    'sortOrder': 1,
    'createdAt': _now,
    'updatedAt': _now,
  },
], 1000);

const _pathReportNames = '/api/report-names';
const _pathStandards = '/api/inspection/standards';
const _pathParameters = '/api/inspection/parameters';

/// 观测面：记每条请求 uri（query 钉面断言）+ 在途计数峰值（并行断言）。
class _Probe extends Interceptor {
  final List<Uri> uris = <Uri>[];
  int inFlight = 0;
  int maxInFlight = 0;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    uris.add(options.uri);
    inFlight++;
    if (inFlight > maxInFlight) maxInFlight = inFlight;
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    inFlight--;
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    inFlight--;
    handler.next(err);
  }
}

/// 网络异常模拟：指定 path 的请求抛连接错误，其余透传内层 adapter
///（throwing_adapter.dart 同款形状，按 path 收窄）。
class _PathThrowingAdapter implements HttpClientAdapter {
  _PathThrowingAdapter(this._inner, this._throwPath);

  final HttpClientAdapter _inner;
  final String _throwPath;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.uri.path.endsWith(_throwPath)) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'connection refused (test)',
      );
    }
    return _inner.fetch(options, requestStream, cancelFuture);
  }

  @override
  void close({bool force = false}) => _inner.close(force: force);
}

class _Rig {
  _Rig() {
    dio.interceptors.add(probe);
    adapter = DioAdapter(dio: dio, matcher: const UrlRequestMatcher());
    adapter
      ..onGet(_pathReportNames, (server) => server.reply(200, _reportNamesBody))
      ..onGet(_pathStandards, (server) => server.reply(200, _standardsBody))
      ..onGet(_pathParameters, (server) => server.reply(200, _parametersBody));
    reportNamesApi = ReportNamesApi(dio, rules_serializers.standardSerializers);
    dictionaryApi = InspectionDictionaryApi(
      dio,
      rules_serializers.standardSerializers,
    );
  }

  final dio = Dio(BaseOptions(baseUrl: 'http://rules-host:5214'));
  final probe = _Probe();
  late final DioAdapter adapter;
  late final ReportNamesApi reportNamesApi;
  late final InspectionDictionaryApi dictionaryApi;

  /// report-names 打成网络不可达（透传其余路径到 DioAdapter）。
  void throwReportNamesConnection() {
    dio.httpClientAdapter = _PathThrowingAdapter(
      dio.httpClientAdapter,
      _pathReportNames,
    );
  }
}

void main() {
  test('三源 query 钉面：page=1 & pageSize=200/200/1000 穿生成 API 打上 wire（// fn: M03.F01.I03）', () async {
    // fn: M03.F01.I03
    final rig = _Rig();

    final sources = await loadReceiptFormSources(
      rig.reportNamesApi,
      rig.dictionaryApi,
    );

    expect(sources.failed, isFalse, reason: '三源全 200 不得标失败');
    expect(sources.reportNames.map((r) => r.code), <String>['RN-1']);
    expect(sources.standards.map((s) => s.code), <String>['GB-1']);
    expect(sources.parameters.map((p) => p.code), <String>['P-1']);

    final byPath = <String, Uri>{for (final u in rig.probe.uris) u.path: u};
    final reportNamesUri = byPath[_pathReportNames];
    final standardsUri = byPath[_pathStandards];
    final parametersUri = byPath[_pathParameters];
    expect(reportNamesUri, isNotNull, reason: 'report-names 请求必须发出');
    expect(standardsUri, isNotNull, reason: 'standards 请求必须发出');
    expect(parametersUri, isNotNull, reason: 'parameters 请求必须发出');

    expect(
      reportNamesUri!.queryParameters['page'],
      '1',
      reason: 'report-names page=1 单页',
    );
    expect(
      reportNamesUri.queryParameters['pageSize'],
      '200',
      reason: 'report-names pageSize=200',
    );
    expect(
      standardsUri!.queryParameters['page'],
      '1',
      reason: 'standards page=1 单页',
    );
    expect(
      standardsUri.queryParameters['pageSize'],
      '200',
      reason: 'standards pageSize=200',
    );
    expect(
      parametersUri!.queryParameters['page'],
      '1',
      reason: 'parameters page=1 单页',
    );
    expect(
      parametersUri.queryParameters['pageSize'],
      '1000',
      reason: 'parameters pageSize<1000 会截断高位编码参数（IP-0548.. 实付坑）',
    );
  });

  test(
    'standards 500 → failed=true 该源空列表，其余两源照常装载（// fn: M03.F01.I03）',
    () async {
      // fn: M03.F01.I03
      final rig = _Rig();
      // UrlRequestMatcher 只比 path：后注册顶掉前者（SKILL 同路径覆盖语义），
      // 用 500 重挂 standards 路由。
      rig.adapter.onGet(
        _pathStandards,
        (server) => server.reply(500, <String, dynamic>{
          'code': 'INTERNAL',
          'message': 'boom',
        }),
      );

      final sources = await loadReceiptFormSources(
        rig.reportNamesApi,
        rig.dictionaryApi,
      );

      expect(
        sources.failed,
        isTrue,
        reason: '任一源失败必须 failed=true（合并错误条 + 表单仍可用）',
      );
      expect(sources.standards, isEmpty, reason: '失败源空列表');
      expect(sources.reportNames.map((r) => r.code), <String>[
        'RN-1',
      ], reason: '其余源照常装载');
      expect(sources.parameters.map((p) => p.code), <String>[
        'P-1',
      ], reason: '其余源照常装载');
    },
  );

  test(
    'reportNames 网络异常 → failed=true 该源空列表，其余两源不受牵连（// fn: M03.F01.I03）',
    () async {
      // fn: M03.F01.I03
      final rig = _Rig();
      rig.throwReportNamesConnection();

      final sources = await loadReceiptFormSources(
        rig.reportNamesApi,
        rig.dictionaryApi,
      );

      expect(sources.failed, isTrue, reason: '异常路径同样归 failed（catch → 空列表）');
      expect(sources.reportNames, isEmpty, reason: '失败源空列表');
      expect(sources.standards.map((s) => s.code), <String>[
        'GB-1',
      ], reason: '其余源不受牵连');
      expect(sources.parameters.map((p) => p.code), <String>[
        'P-1',
      ], reason: '其余源不受牵连');
    },
  );

  test('三源并行装载：三请求在途重叠（串行实现 maxInFlight=1 即红）（// fn: M03.F01.I03）', () async {
    // fn: M03.F01.I03
    final rig = _Rig();
    // delay 拉宽并发窗：三路回复都落到三请求全部发出之后，maxInFlight 断言确定性。
    rig.adapter
      ..onGet(
        _pathReportNames,
        (server) => server.reply(
          200,
          _reportNamesBody,
          delay: const Duration(milliseconds: 50),
        ),
      )
      ..onGet(
        _pathStandards,
        (server) => server.reply(
          200,
          _standardsBody,
          delay: const Duration(milliseconds: 50),
        ),
      )
      ..onGet(
        _pathParameters,
        (server) => server.reply(
          200,
          _parametersBody,
          delay: const Duration(milliseconds: 50),
        ),
      );

    final sources = await loadReceiptFormSources(
      rig.reportNamesApi,
      rig.dictionaryApi,
    );

    expect(sources.failed, isFalse, reason: '三源全 200 不得标失败');
    expect(
      rig.probe.maxInFlight,
      3,
      reason: '三源须并行在途（web Promise.all 同构）；串行=峰值 1 被钉为红',
    );
    expect(sources.reportNames.map((r) => r.code), <String>['RN-1']);
    expect(sources.standards.map((s) => s.code), <String>['GB-1']);
    expect(sources.parameters.map((p) => p.code), <String>['P-1']);
  });
}
