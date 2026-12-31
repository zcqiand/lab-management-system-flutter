import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:lab_management_system_flutter/core/api/session_guard.dart';
import 'package:lab_management_system_flutter/core/auth/providers.dart';
import 'package:lab_management_system_flutter/features/receipts/receipt_providers.dart';
import 'package:lab_management_system_flutter/features/report_preview/org_info.dart';
import 'package:lab_management_system_flutter/features/report_preview/pdf_preview_vm.dart';
import 'package:lab_management_system_flutter/features/report_preview/report_template_data.dart';
import 'package:lab_management_system_flutter/features/report_preview/report_template_seed.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart'
    hide AuthState;

import '../../fakes/in_memory_token_store.dart';
import '../../support/receipt_fixtures.dart';

/// LoginResponse 必填面：token/user/tenants；refreshToken 契约可选
/// （receipt_providers_dio_test 同体）。
const _refreshBody = <String, dynamic>{
  'token': 'jwt-access-2',
  'refreshToken': 'jwt-refresh-2',
  'user': {'id': 'u-1', 'username': 'alice', 'displayName': ''},
  'tenants': <dynamic>[],
};

const _printManifestJson = <Map<String, dynamic>>[
  {
    'code': 'RNTEST',
    'fileName': '101_水泥检测报告.pdf',
    'name': '水泥检测报告',
    'version': 1,
  },
];

const _now = '2026-12-13T08:00:00Z';

const _target = PdfPreviewTarget(receiptId: 'r-9', categoryCode: 'RN-101');

/// fake print 三步链 client：记录调用序与 render 载荷，错误按用例注入
/// （android FakePrintApi 同构）。
class _FakePrintChain implements PrintChain {
  _FakePrintChain({
    this.manifest = const [PrintTemplateItem('RNTEST', '101_水泥检测报告.pdf')],
    this.schemaKeys = const ['ypbh', 'c_ypmc', 'schema_only_key'],
    this.templatesError,
    this.renderError,
  });

  final List<PrintTemplateItem> manifest;
  final Object? templatesError;
  final Object? renderError;

  /// schema 键面（fake 全用例共用默认键面：含 flat 缺键样本 schema_only_key；
  /// locale 用例注入 `jgmc` 断言机构栏六语译名进 render 载荷）。
  final List<String> schemaKeys;

  final List<String> calls = <String>[];
  Map<String, String>? renderedFields;
  String? renderedLocale;

  @override
  Future<List<PrintTemplateItem>> templates() async {
    calls.add('templates');
    final e = templatesError;
    if (e != null) throw e;
    return manifest;
  }

  /// schema 键面（fake 全用例共用：含 flat 缺键样本 schema_only_key）。
  @override
  Future<List<String>> schema(String templateCode) async {
    calls.add('schema');
    return schemaKeys;
  }

  @override
  Future<Uint8List> render(
    String templateCode,
    Map<String, String> fields, {
    required String locale,
  }) async {
    calls.add('render');
    renderedFields = Map<String, String>.of(fields);
    renderedLocale = locale;
    final e = renderError;
    if (e != null) throw e;
    return Uint8List.fromList(const [0x25, 0x50, 0x44, 0x46]);
  }
}

const _defaultManifests = <String, GridManifest>{
  '101_水泥检测报告': GridManifest(mode: 'grid'),
};

const _baseNames = [
  ReportNameRow('RN-101', fullName: '水泥检测报告', templatePath: '101_水泥检测报告.docx'),
];

/// ReportPdfPreviewViewModel 镜像单测（报告 PDF 预览链 Task 11，M03.F09.I03）：
/// fake 缝 + fake print 三步链钉 load 编排（并发四取 → init → samples → 逐样品
/// records → templatePathFor 门 → grid manifest 门 → assemble → flatten → print
/// 三步链）与 fail-fast 三态；DioPrintChain 错误映射（500/解不动→不可达，4xx
/// message 原样）；401 走真 AuthInterceptor rig（仓指纹：dio 测试 rig 须真挂
/// AuthInterceptor）。单例缓存（Seed/TemplateData）逐测复位。
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// 单例缓存复位（android @BeforeEach 同构：未 init = 空 = 显式空态）。
  void resetCaches() {
    ReportTemplateSeed.init(parameters: const [], techReqs: const []);
    initReportTemplateData(reportNames: const [], links: const []);
  }

  SampleReceipt receiptOf([String categoryCode = 'RN-101']) =>
      standardSerializers.deserializeWith(
        SampleReceipt.serializer,
        receiptJson(id: 'r-9', overrides: {'categoryCode': categoryCode}),
      )!;

  Sample sampleOf(String id, [Map<String, Object?> overrides = const {}]) =>
      standardSerializers.deserializeWith(
        Sample.serializer,
        sampleJson(id: id, overrides: overrides),
      )!;

  /// 组 VM：receipt 固定 RN-101；各缝 fake，print 用注入的 fake；locale 缝
  /// 缺省 zh-CN（kDefaultLocale 同值）。
  PdfPreviewVm buildVm({
    required PrintChain print,
    List<ReportNameRow> names = _baseNames,
    List<RnParamLink> links = const [],
    List<Sample> samples = const [],
    Future<List<TestRecord>> Function(String sampleId)? recordsLoad,
    Map<String, GridManifest> manifests = _defaultManifests,
    Object? samplesError,
    String Function()? localeRead,
  }) {
    return PdfPreviewVm(
      PdfPreviewSeams(
        receiptLoad: (_) async => receiptOf(),
        samplesLoad: (_) async {
          final e = samplesError;
          if (e != null) throw e;
          return samples;
        },
        recordsLoad: recordsLoad ?? (_) async => const <TestRecord>[],
        reportNamesLoad: () async => names,
        linksLoad: () async => links,
        seedLoad: () async => (const <TemplateParameter>[], const <TechReq>[]),
        printApi: () => print,
        manifestsLoad: () async => manifests,
        localeRead: localeRead ?? (() => 'zh-CN'),
      ),
    );
  }

  test(
    'happy path：三步链顺序钉死 + render 载荷 schema 键全集覆盖（缺键空串）（// fn: M03.F09.I03）',
    () async {
      // fn: M03.F09.I03
      resetCaches();
      final print = _FakePrintChain();
      final vm = buildVm(
        print: print,
        links: const [RnParamLink('RN-101', 'IP-1')],
        samples: [
          sampleOf('s-1', const {'model': 'P.O 42.5'}),
        ],
      );
      ReportTemplateSeed.init(
        parameters: const [TemplateParameter('IP-1', '细度')],
        techReqs: const [],
      );

      await vm.load(_target);

      final s = vm.state.value;
      expect(s, isA<PdfPreviewReady>());
      final ready = s as PdfPreviewReady;
      expect(
        ready.templateCode,
        'RNTEST',
        reason: 'templateCode 由 print manifest stem 全等反查',
      );
      expect(
        ready.pdfBytes,
        Uint8List.fromList(const [0x25, 0x50, 0x44, 0x46]),
      );
      expect(print.calls, ['templates', 'schema', 'render'], reason: '三步链顺序钉死');
      final fields = print.renderedFields!;
      expect(
        fields.keys.toSet(),
        print.schemaKeys.toSet(),
        reason: 'render 载荷 = schema 键全集覆盖（不多不少）',
      );
      expect(fields['ypbh'], 'S-001', reason: 'flat 投影进 render 载荷');
      expect(fields['schema_only_key'], '', reason: 'flat 缺键落空串');
      expect(vm.samples.value.length, 1, reason: 'samples 落袋供预览屏补录门');
    },
  );

  test(
    'templatePathFor null/空串 → 暂无报告模板，print 零调用（// fn: M03.F09.I03）',
    () async {
      // fn: M03.F09.I03
      resetCaches();
      final print = _FakePrintChain();
      final vm = buildVm(print: print, names: const []);

      await vm.load(_target);

      final s = vm.state.value as PdfPreviewError;
      expect(s.message, '当前报告类别（RN-101）暂无报告模板');
      expect(print.calls, isEmpty);

      // 空串同分支（T3 deferred minor：过滤晚到的行 templatePath 可能为空串）。
      resetCaches();
      final print2 = _FakePrintChain();
      final vm2 = buildVm(
        print: print2,
        names: const [
          ReportNameRow('RN-101', fullName: '水泥检测报告', templatePath: ''),
        ],
      );
      await vm2.load(_target);
      expect(
        (vm2.state.value as PdfPreviewError).message,
        '当前报告类别（RN-101）暂无报告模板',
      );
      expect(print2.calls, isEmpty);
    },
  );

  test(
    'grid manifest miss / print manifest stem miss → 模板未登记（// fn: M03.F09.I03）',
    () async {
      // fn: M03.F09.I03
      // ① grid manifest 登记面外（VM 门，print 链一步都不许走）
      resetCaches();
      final print = _FakePrintChain();
      final vm = buildVm(
        print: print,
        names: const [
          ReportNameRow(
            'RN-101',
            fullName: '水泥检测报告',
            templatePath: '999_未登记模板.docx',
          ),
        ],
      );
      await vm.load(_target);
      expect((vm.state.value as PdfPreviewError).message, '模板未登记');
      expect(print.calls, isEmpty);

      // ② print manifest stem 全等反查 miss（renderReportPdfWithCode 门）
      resetCaches();
      final print2 = _FakePrintChain(
        manifest: const [PrintTemplateItem('OTHER', '别的模板.pdf')],
      );
      final vm2 = buildVm(print: print2);
      await vm2.load(_target);
      expect((vm2.state.value as PdfPreviewError).message, '模板未登记');
      expect(print2.calls, ['templates']);
    },
  );

  test(
    '缝失败 fail-fast：message 原样上浮，print 零调用，样品清空（// fn: M03.F09.I03）',
    () async {
      // fn: M03.F09.I03
      resetCaches();
      final print = _FakePrintChain();
      final vm = buildVm(print: print, samplesError: Exception('网络断了'));

      await vm.load(_target);

      final s = vm.state.value as PdfPreviewError;
      expect(s.message, '网络断了', reason: '缝异常 message 原样上浮');
      expect(print.calls, isEmpty, reason: 'fail-fast：数据缝挂了 print 链一步都不许走');
      expect(vm.samples.value, isEmpty, reason: '失败清样品态，不留半写');
    },
  );

  test('print 不可达 → 打印服务不可达 原样上浮（// fn: M03.F09.I03）', () async {
    // fn: M03.F09.I03
    resetCaches();
    final print = _FakePrintChain(templatesError: PrintServiceUnreachable());
    final vm = buildVm(print: print);

    await vm.load(_target);

    expect((vm.state.value as PdfPreviewError).message, '打印服务不可达');
  });

  test('print 语义错误 message 原样上浮（// fn: M03.F09.I03）', () async {
    // fn: M03.F09.I03
    resetCaches();
    final print = _FakePrintChain(renderError: PrintError('字段对账失败'));
    final vm = buildVm(print: print);

    await vm.load(_target);

    expect((vm.state.value as PdfPreviewError).message, '字段对账失败');
  });

  test('样品名合成：ext 补录值优先于内建字段，首样品外不动（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    final samplesInput = [
      sampleOf('s-1', const {
        'model': 'P.O 42.5',
        'grade': '',
        'brand': '金隅',
        'ext': {'sampleGrade': 'Ⅱ类'},
      }),
      sampleOf('s-2', const {'model': 'M1', 'grade': 'G1', 'brand': 'B1'}),
    ];
    final composed = applyComposedSampleName(samplesInput);
    expect(
      composed[0].sampleName,
      'P.O 42.5 Ⅱ类 金隅',
      reason: 'ext.sampleGrade 优先于内建 grade',
    );
    expect(composed[1].sampleName, isNull, reason: '首样品外不动（合成只作用首样品）');
  });

  test('样品名合成：三段全空原样返回（不落空串覆盖 sampleName）（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    final original = [sampleOf('s-1')];
    final out = applyComposedSampleName(original);
    expect(out[0].sampleName, original[0].sampleName);
    expect(out.length, 1);
  });

  test('DioPrintChain 错误映射：500 → 不可达；4xx {message} → 语义原样；解不动 → 不可达（// fn: M03.F09.I03）', () async {
    // fn: M03.F09.I03
    // 逐子例独立 rig（adapter 路由先注册先匹配，不做后注册顶掉）。
    (DioPrintChain, DioAdapter) rig() {
      final dio = Dio(BaseOptions(baseUrl: 'http://print-host:5215'));
      final adapter = DioAdapter(dio: dio);
      return (DioPrintChain(PrintApi(dio, standardSerializers)), adapter);
    }

    // 500 → PrintServiceUnreachable（status ≥ 500 不看体）。
    var (chain, adapter) = rig();
    adapter.onGet(
      '/api/print/templates',
      (server) => server.reply(500, {'message': 'boom'}),
    );
    await expectLater(
      chain.templates(),
      throwsA(isA<PrintServiceUnreachable>()),
    );

    // 404 错误体 {message} → PrintError message 原样。
    (chain, adapter) = rig();
    adapter.onGet(
      '/api/print/templates',
      (server) => server.reply(404, {'message': '模板未登记'}),
    );
    await expectLater(
      chain.templates(),
      throwsA(isA<PrintError>().having((e) => e.message, 'message', '模板未登记')),
    );

    // 404 错误体解不动（非 {message} 形）→ PrintServiceUnreachable。
    (chain, adapter) = rig();
    adapter.onGet(
      '/api/print/templates',
      (server) => server.reply(404, {'error': 'no-message-key'}),
    );
    await expectLater(
      chain.templates(),
      throwsA(isA<PrintServiceUnreachable>()),
    );

    // render 端点（ResponseType.bytes）500 错误体走字节面 → 同样不可达。
    // 带体路由须 data: Matchers.any（FullHttpRequestMatcher 比对 data，
    // 无 data 注册不匹配有体请求——本测试在案指纹）。
    (chain, adapter) = rig();
    adapter.onPost(
      '/api/print/render',
      (server) => server.reply(500, '{"message":"boom"}'),
      data: Matchers.any,
    );
    await expectLater(
      chain.render('RNTEST', {'a': 'b'}, locale: 'en'),
      throwsA(isA<PrintServiceUnreachable>()),
    );

    // render 成功路径：字节透传（fields 生成序列化 AnyOf string 面走通）。
    // reply 体走 JSON 文本面，ResponseType.bytes 下 utf8 编码落地——字节
    // 断言对 '%PDF-fixture' 的 utf8 编码。
    (chain, adapter) = rig();
    adapter.onPost(
      '/api/print/render',
      (server) => server.reply(200, '%PDF-fixture'),
      data: Matchers.any,
    );
    final bytes = await chain.render('RNTEST', {'a': 'b'}, locale: 'en');
    expect(
      bytes,
      Uint8List.fromList(utf8.encode(jsonEncode('%PDF-fixture'))),
      reason: 'reply 体 JSON 编码面（adapter 指纹）：引号包裹文本落字节',
    );
  });

  test('locale 链 en：localeRead 缝入 render locale，机构栏 jgmc=kOrgInfo[en].orgName（// fn: M03.F09.I03）', () async {
    // fn: M03.F09.I03
    resetCaches();
    final print = _FakePrintChain(schemaKeys: const ['jgmc', 'ypbh']);
    final vm = buildVm(print: print, localeRead: () => 'en');

    await vm.load(_target);

    final s = vm.state.value;
    expect(s, isA<PdfPreviewReady>());
    expect(print.renderedLocale, 'en', reason: 'localeRead 缝值透传进 print render');
    expect(
      print.renderedFields!['jgmc'],
      kOrgInfo['en']!.orgName,
      reason: 'assembleReport 机构栏按 UI locale 取六语译名',
    );
    expect(print.renderedFields!['jgmc'], 'China Building Testing Center');
  });

  test(
    'locale 链 zh-CN：机构栏 jgmc=kOrgInfo[zh-CN].orgName 中文机构名（// fn: M03.F09.I03）',
    () async {
      // fn: M03.F09.I03
      resetCaches();
      final print = _FakePrintChain(schemaKeys: const ['jgmc']);
      final vm = buildVm(print: print, localeRead: () => 'zh-CN');

      await vm.load(_target);

      final s = vm.state.value;
      expect(s, isA<PdfPreviewReady>());
      expect(print.renderedLocale, 'zh-CN');
      expect(print.renderedFields!['jgmc'], kOrgInfo['zh-CN']!.orgName);
      expect(print.renderedFields!['jgmc'], '中国建筑检测中心');
    },
  );

  test('未知 locale：orgInfoFor 抛 StateError，fail-fast 禁兜底，print 零调用（// fn: M03.F09.I03）', () async {
    // fn: M03.F09.I03
    expect(() => orgInfoFor('xx'), throwsStateError);

    resetCaches();
    final print = _FakePrintChain(schemaKeys: const ['jgmc']);
    final vm = buildVm(print: print, localeRead: () => 'xx');

    await vm.load(_target);

    final s = vm.state.value;
    expect(s, isA<PdfPreviewError>());
    expect(
      (s as PdfPreviewError).message,
      contains('未知语种机构信息'),
      reason: 'fail-fast：未知 locale 原样上浮，不兜底回退语种',
    );
    expect(print.calls, isEmpty, reason: '未知 locale 在 print 链之前抛出');
  });

  test(
    'print dio 401 → 会话 refresh 一次重放成功，不触发刷新循环（// fn: M03.F09.I03）',
    () async {
      // fn: M03.F09.I03
      resetCaches();
      final store = InMemoryTokenStore();
      await store.save(
        accessToken: 'jwt-access-1',
        refreshToken: 'jwt-refresh-1',
      );
      final guard = SessionGuard();
      final sessionDio = Dio(BaseOptions(baseUrl: 'http://session-host:5201'));
      final refreshUris = <Uri>[];
      sessionDio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            refreshUris.add(options.uri);
            handler.next(options);
          },
        ),
      );
      final sessionAdapter = DioAdapter(
        dio: sessionDio,
        matcher: const UrlRequestMatcher(matchMethod: true),
      );
      final container = ProviderContainer(
        overrides: [
          dioProvider.overrideWithValue(sessionDio),
          tokenStoreProvider.overrideWithValue(store),
          sessionGuardProvider.overrideWithValue(guard),
          rulesBaseUrlProvider.overrideWithValue('http://rules-host:5214'),
          printBaseUrlProvider.overrideWithValue('http://print-host:5215'),
        ],
      );
      addTearDown(container.dispose);

      // 会话域路由：receipt / samples / records / refresh（refresh 打会话基址，
      // 刷新域=会话基址硬不变式）。
      sessionAdapter.onGet(
        '/api/receipts/r-9',
        (server) => server.reply(
          200,
          receiptJson(id: 'r-9', overrides: {'categoryCode': 'RN-101'}),
        ),
      );
      sessionAdapter.onGet(
        '/api/samples',
        (server) => server.reply(200, samplesListJson([sampleJson(id: 's-1')])),
      );
      sessionAdapter.onGet(
        '/api/test-records',
        (server) => server.reply(200, testRecordsListJson(const [])),
      );
      sessionAdapter.onPost(
        '/api/auth/refresh',
        (server) => server.reply(200, _refreshBody),
      );

      // rules 域路由：report-names / links / 参数字典 / 技术要求。
      final rulesDio = container.read(rulesDioProvider);
      final rulesAdapter = DioAdapter(
        dio: rulesDio,
        matcher: const UrlRequestMatcher(matchMethod: true),
      );
      rulesAdapter.onGet(
        '/api/report-names',
        (server) => server.reply(200, {
          'items': [
            {
              'code': 'RN-101',
              'name': '水泥',
              'fullName': '水泥检测报告',
              'templatePath': '101_水泥检测报告.docx',
              'sortOrder': 1,
              'createdAt': _now,
              'updatedAt': _now,
            },
          ],
          'page': 1,
          'pageSize': 200,
          'total': 1,
        }),
      );
      rulesAdapter.onGet(
        '/api/report-names/links/parameter',
        (server) => server.reply(200, {
          'items': <dynamic>[],
          'page': 1,
          'pageSize': 200,
          'total': 0,
        }),
      );
      rulesAdapter.onGet(
        '/api/inspection/parameters',
        (server) => server.reply(200, {
          'items': [
            {
              'code': 'IP-1',
              'name': '细度',
              'sourceType': 'official',
              'sortOrder': 1,
              'createdAt': _now,
              'updatedAt': _now,
            },
          ],
          'page': 1,
          'pageSize': 200,
          'total': 1,
        }),
      );
      rulesAdapter.onGet(
        '/api/technical-requirements',
        (server) => server.reply(200, <dynamic>[]),
      );

      // print 域路由：旧 token 401 → 换发 → 新 token 200（按 Authorization 头分流，
      // UrlRequestMatcher 只比 path 分不了流——默认 FullHttpRequestMatcher 面同
      // receipt_providers_dio_test 先例）。
      final printDio = container.read(printDioProvider);
      final printAdapter = DioAdapter(dio: printDio);
      printAdapter.onGet(
        '/api/print/templates',
        (server) => server.reply(401, {'message': 'expired'}),
        headers: const {'Authorization': 'Bearer jwt-access-1'},
      );
      printAdapter.onGet(
        '/api/print/templates',
        (server) => server.reply(200, _printManifestJson),
        headers: const {'Authorization': 'Bearer jwt-access-2'},
      );
      printAdapter.onGet(
        '/api/print/templates/RNTEST/schema',
        (server) => server.reply(200, {
          'code': 'RNTEST',
          'fieldKeys': ['ypbh'],
        }),
      );
      printAdapter.onPost(
        '/api/print/render',
        (server) => server.reply(200, '%PDF-fixture'),
        data: Matchers.any,
      );

      // 真会话链（printDio 真挂 AuthInterceptor，providers 组装）+ 真数据缝组装。
      final vm = container.read(pdfPreviewVmProvider);
      var fired = 0;
      guard.onUnauthorized = () => fired++;

      await vm.load(_target);

      final s = vm.state.value;
      expect(s, isA<PdfPreviewReady>(), reason: '401 换发后重放成功整链走通');
      final ready = s as PdfPreviewReady;
      expect(ready.templateCode, 'RNTEST');
      expect(
        ready.pdfBytes,
        Uint8List.fromList(utf8.encode(jsonEncode('%PDF-fixture'))),
      );
      // 恰一次 refresh，无循环（重放防死循环旗标 + 单飞）。
      expect(refreshUris.where((u) => u.path == '/api/auth/refresh').length, 1);
      expect(fired, 0, reason: '换发成功不落 guard');
      expect(await store.readAccessToken(), 'jwt-access-2');
      expect(await store.readRefreshToken(), 'jwt-refresh-2');
    },
  );
}
