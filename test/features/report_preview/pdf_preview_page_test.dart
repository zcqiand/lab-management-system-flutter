import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import 'package:lab_management_system_flutter/core/api/session_guard.dart';
import 'package:lab_management_system_flutter/core/auth/providers.dart';
import 'package:lab_management_system_flutter/features/receipts/report_phase_queue_page.dart';
import 'package:lab_management_system_flutter/features/report_preview/pdf_preview_page.dart';
import 'package:lab_management_system_flutter/features/report_preview/pdf_preview_vm.dart';
import 'package:lab_management_system_flutter/features/report_preview/report_template_data.dart';
import 'package:lab_management_system_flutter/features/report_preview/report_template_seed.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart'
    hide AuthState;

import '../../fakes/in_memory_token_store.dart';
import '../../support/receipt_fixtures.dart';

/// fake print 三步链（pdf_preview_vm_test 同构，只保留本文件需要的面）。
class _FakePrintChain implements PrintChain {
  _FakePrintChain({this.manifest, this.templatesError});

  final List<PrintTemplateItem>? manifest;
  final Object? templatesError;

  final List<String> calls = <String>[];

  @override
  Future<List<PrintTemplateItem>> templates() async {
    calls.add('templates');
    final e = templatesError;
    if (e != null) throw e;
    return manifest ?? const [PrintTemplateItem('RNTEST', '101_水泥检测报告.pdf')];
  }

  @override
  Future<List<String>> schema(String templateCode) async {
    calls.add('schema');
    return const ['ypbh'];
  }

  @override
  Future<Uint8List> render(
    String templateCode,
    Map<String, String> fields, {
    required String locale,
  }) async {
    calls.add('render');
    return Uint8List.fromList(const [0x25, 0x50, 0x44, 0x46]);
  }
}

const _defaultManifests = <String, GridManifest>{
  '101_水泥检测报告': GridManifest(mode: 'grid'),
};

const _baseNames = [
  ReportNameRow('RN-101', fullName: '水泥检测报告', templatePath: '101_水泥检测报告.docx'),
];

const _target = PdfPreviewTarget(receiptId: 'r-9', categoryCode: 'RN-101');

/// 报告 PDF 渲染屏 widget 测试（预览链 Task 12，M03.F09.I03）：三态分离断言
/// ——Loading 文案 / Error 三文案红字上屏 + 屏层零请求兜底 / Ready 挂载契约
/// （注入 viewer 假面钉 bytes 透传；syncfusion 平台面在 widget test 环境不可
/// 渲染，成功渲染真面留给 live 冒烟 T15——default 构造面实例级断言兜住生产
/// 接线）；队列行预览入口路由 + 关闭回路。skip 零挂 ID。
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// 单例缓存复位（未 init = 空 = 显式空态）。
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

  /// 组 VM：各缝 fake 注入（测试不走生产 providers，屏层无请求面）。
  PdfPreviewVm buildVm({
    required PrintChain print,
    List<ReportNameRow> names = _baseNames,
    List<RnParamLink> links = const [],
    List<Sample> samples = const [],
    Future<SampleReceipt> Function(String receiptId)? receiptLoad,
    Map<String, GridManifest> manifests = _defaultManifests,
  }) {
    return PdfPreviewVm(
      PdfPreviewSeams(
        receiptLoad: receiptLoad ?? (_) async => receiptOf(),
        samplesLoad: (_) async => samples,
        recordsLoad: (_) async => const <TestRecord>[],
        reportNamesLoad: () async => names,
        linksLoad: () async => links,
        seedLoad: () async =>
            (const [TemplateParameter('IP-1', '细度')], const <TechReq>[]),
        printApi: () => print,
        manifestsLoad: () async => manifests,
        localeRead: () => 'zh-CN',
      ),
    );
  }

  Future<void> pumpPage(
    WidgetTester tester,
    PdfPreviewVm vm, {
    Widget Function(Uint8List pdfBytes)? viewerBuilder,
  }) async {
    await tester.pumpWidget(
      // scope 同样换 key：ProviderScope 元素复用时 riverpod 保留旧容器已建
      // 的 provider 值（override 闭包换了也不重建）——旧 vm 会串场。
      ProviderScope(
        key: UniqueKey(),
        overrides: [pdfPreviewVmProvider.overrideWith((ref) => vm)],
        child: MaterialApp(
          home: PdfPreviewPage(
            // 同型页连续 pump 时 Flutter 复用 Element（didUpdateWidget 不重跑
            // initState）——每拍换 key 强制新 State，load 微任务随拍起动。
            key: UniqueKey(),
            target: _target,
            onClose: () {},
            viewerBuilder: viewerBuilder ?? defaultPdfViewerBuilder,
          ),
        ),
      ),
    );
  }

  testWidgets('Loading 态：「生成预览中…」上屏 + 顶行「报告预览」/「关闭」（// fn: M03.F09.I03）', (
    tester,
  ) async {
    // fn: M03.F09.I03
    final receiptGate = Completer<SampleReceipt>();
    final vm = buildVm(
      print: _FakePrintChain(),
      receiptLoad: (_) => receiptGate.future,
    );
    await pumpPage(tester, vm);
    await tester.pump();
    expect(find.text('生成预览中…'), findsOneWidget);
    expect(find.text('报告预览'), findsOneWidget);
    expect(find.text('关闭'), findsOneWidget);
  });

  testWidgets('Error 态三文案红字上屏，屏层零请求兜底（文案逐字钉）（// fn: M03.F09.I03）', (
    tester,
  ) async {
    // fn: M03.F09.I03
    // ①「当前报告类别（RN-101）暂无报告模板」（templatePathFor 门，print 零调用）
    resetCaches();
    final print1 = _FakePrintChain();
    final vm1 = buildVm(print: print1, names: const []);
    await pumpPage(tester, vm1);
    await tester.pump();
    await tester.pump();
    final text1 = tester.widget<Text>(find.text('预览失败：当前报告类别（RN-101）暂无报告模板'));
    expect(text1.style?.color, isNotNull, reason: '错误态红字上屏');
    expect(print1.calls, isEmpty, reason: '屏层不得再发请求兜底（VM 先拦）');
    await tester.pump();
    expect(print1.calls, isEmpty, reason: '静置后仍零请求');

    // ②「模板未登记」（grid manifest miss，print 链停在 templates 一步）
    resetCaches();
    final print2 = _FakePrintChain(
      manifest: const [PrintTemplateItem('OTHER', '别的模板.pdf')],
    );
    final vm2 = buildVm(print: print2);
    await pumpPage(tester, vm2);
    await tester.pump();
    await tester.pump();
    expect(find.text('预览失败：模板未登记'), findsOneWidget);
    expect(print2.calls, ['templates'], reason: 'render/schema 不补发');
    final text2 = tester.widget<Text>(find.text('预览失败：模板未登记'));
    final context2 = tester.element(find.text('预览失败：模板未登记'));
    expect(
      text2.style?.color,
      Theme.of(context2).colorScheme.error,
      reason: '错误态红字=theme error 色（android 同构）',
    );

    // ③「打印服务不可达」（print 链传输层抛不可达，文案原样上浮）
    resetCaches();
    final print3 = _FakePrintChain(templatesError: PrintServiceUnreachable());
    final vm3 = buildVm(print: print3);
    await pumpPage(tester, vm3);
    await tester.pump();
    await tester.pump();
    expect(find.text('预览失败：打印服务不可达'), findsOneWidget);
  });

  testWidgets('Ready 态挂载契约：bytes 透传注入渲染面并挂载（// fn: M03.F09.I03）', (
    tester,
  ) async {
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
    Uint8List? mountedBytes;
    await pumpPage(
      tester,
      vm,
      viewerBuilder: (bytes) {
        mountedBytes = bytes;
        return Text('PDF-VIEWER-MOUNTED:${bytes.length}');
      },
    );
    await tester.pump();
    await tester.pump();
    expect(mountedBytes, isNotNull, reason: 'Ready bytes 透传渲染面');
    expect(mountedBytes, Uint8List.fromList(const [0x25, 0x50, 0x44, 0x46]));
    expect(find.text('PDF-VIEWER-MOUNTED:4'), findsOneWidget);
    expect(find.text('生成预览中…'), findsNothing);
    expect(print.calls, ['templates', 'schema', 'render']);
  });

  test('生产渲染面接线：default 构造面=syncfusion 内存 bytes 加载（SfPdfViewer.memory）', () {
    // fn: M03.F09.I03
    // 实例级断言（不 pump——syncfusion 平台面 widget test 环境不可渲染，
    // 成功渲染真面留给 live 冒烟 T15）。
    final w = defaultPdfViewerBuilder(Uint8List.fromList(const [1, 2, 3]));
    expect(w, isA<SfPdfViewer>());
  });

  testWidgets('队列行「预览」入口 → 全屏 overlay 路由；「关闭」回路回队列（// fn: M03.F09.I03）', (
    tester,
  ) async {
    // fn: M03.F09.I03
    // 装载挂起（Loading 恒持）——路由面只钉 overlay 形状与关闭回路。
    final receiptGate = Completer<SampleReceipt>();
    final previewVm = buildVm(
      print: _FakePrintChain(),
      receiptLoad: (_) => receiptGate.future,
    );
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5201'));
    final adapter = DioAdapter(dio: dio, matcher: const UrlRequestMatcher());
    adapter.onGet('/api/receipts', (server) {
      server.reply(
        200,
        receiptListJson([receiptJson(id: 'r-1', flowStatus: 'review')]),
      );
    });
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dioProvider.overrideWithValue(dio),
          tokenStoreProvider.overrideWithValue(InMemoryTokenStore()),
          sessionGuardProvider.overrideWithValue(SessionGuard()),
          pdfPreviewVmProvider.overrideWith((ref) => previewVm),
        ],
        child: const MaterialApp(
          home: ReportPhaseQueuePage(phase: FlowStatus.review),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('报告审核'), findsOneWidget);

    await tester.tap(find.text('预览'));
    await tester.pump();
    await tester.pump();
    expect(
      find.byType(PdfPreviewPage),
      findsOneWidget,
      reason: '全屏 overlay 早退路由',
    );
    expect(find.text('报告预览'), findsOneWidget);
    expect(find.text('生成预览中…'), findsOneWidget);

    await tester.tap(find.text('关闭'));
    await tester.pumpAndSettle();
  });
}
