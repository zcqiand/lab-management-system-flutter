import 'dart:convert';

import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:one_of/any_of.dart';

import 'package:lab_management_system_flutter/generated/rules_api/lab_rules_generated.dart'
    hide standardSerializers;
import 'package:lab_management_system_flutter/core/i18n/locale_controller.dart';
import 'package:lab_management_system_flutter/features/receipts/receipt_providers.dart';
import 'package:lab_management_system_flutter/features/report_preview/org_info.dart';
import 'package:lab_management_system_flutter/features/report_preview/report_template_data.dart';
import 'package:lab_management_system_flutter/features/report_preview/report_template_seed.dart';
import 'package:lab_management_system_flutter/features/report_preview/template_registry.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart'
    hide AuthState;

/// 报告 PDF 预览 VM（报告 PDF 预览链 Task 11；android `ReportPdfPreviewViewModel`
/// 位级同构，react canonical ReportPreviewModal.renderPreview 链同源，Task 12
/// syncfusion 渲染屏消费）。
///
/// load 编排（顺序钉死）：并发 receiptLoad/reportNamesLoad/linksLoad/seedLoad →
/// ReportTemplateSeed.init + initReportTemplateData → samplesLoad → 逐样品
/// recordsLoad → templatePathFor 门（null/空串，含 T3 deferred minor 的空串行）
/// → grid manifest 登记门 → assembleReport → flattenForDocx（applyComposedSampleName
/// 后的样品，ypmc 与 web 同源）→ renderReportPdfWithCode 三步链 → Ready(bytes)。
/// 任何缝抛错 → Error(message 原样上浮，无 message 兜「加载预览失败」)，fail-fast
/// 不渲染（D6.1）；PrintError / PrintServiceUnreachable message 原样上浮。
///
/// 错误三文案逐字钉死：`模板未登记` / `当前报告类别（<code>）暂无报告模板` /
/// `打印服务不可达`。

/// print 语义错误（4xx 错误体 {code,message} 的 message 原样上浮，react
/// assertPrintOk 同构）。
class PrintError implements Exception {
  PrintError(this.message);

  final String message;

  @override
  String toString() => message;
}

/// print 不可达（5xx / 错误体不可解析 / 传输层异常；文案=react
/// PRINT_SERVICE_UNREACHABLE 逐字）。
class PrintServiceUnreachable implements Exception {
  PrintServiceUnreachable([this.cause]);

  final Object? cause;

  String get message => printServiceUnreachableText;

  @override
  String toString() => message;
}

/// 不可达文案（brief 钉面；PrintServiceUnreachable 与 VM 兜底共用单源）。
const String printServiceUnreachableText = '打印服务不可达';

/// print 三步链 client 面（android PrintApi 接口同构）：templates → schema →
/// render。生成 client（PrintApi+Dio）经 [DioPrintChain] 适配，测试注入 fake。
abstract interface class PrintChain {
  /// print 仓 GET /api/print/templates 清单行（前端只消费 code/fileName）。
  Future<List<PrintTemplateItem>> templates();

  /// 模板字段键面（GET /api/print/templates/{code}/schema 的 fieldKeys）。
  Future<List<String>> schema(String templateCode);

  /// 成品 PDF 字节（POST /api/print/render，fields 全集覆盖；locale 随
  /// Accept-Language 头上浮，print 侧按头选模板语种——2026-12-31 六语化批）。
  Future<Uint8List> render(
    String templateCode,
    Map<String, String> fields, {
    required String locale,
  });
}

/// 5xx 起算线（react assertPrintOk `res.status >= 500` 同构）。
const int _serverErrorFloor = 500;

/// 生成 PrintApi（Dio 面）适配 [PrintChain]：错误映射照 react assertPrintOk /
/// android PrintWire.assertPrintOk 位级同构——!ok → 解 {message}；status≥500 或
/// 解不动 → PrintServiceUnreachable；否则 PrintError(message)。传输层异常归一
/// PrintServiceUnreachable（seam 边界同款）。401（会话过期）归会话 refresh 链
/// ——print dio 的 AuthInterceptor refresh 回调绑会话 dio（providers 面
/// Task 1 落地），print 自身语义错误仍走 PrintError 上浮。
class DioPrintChain implements PrintChain {
  DioPrintChain(this._api);

  final PrintApi _api;

  @override
  Future<List<PrintTemplateItem>> templates() => _guard(() async {
    final res = await _api.printListPrintTemplates();
    final data = res.data;
    if (data == null) return const <PrintTemplateItem>[];
    return [for (final t in data) PrintTemplateItem(t.code, t.fileName)];
  });

  @override
  Future<List<String>> schema(String templateCode) => _guard(() async {
    final res = await _api.printGetPrintTemplateSchema(code: templateCode);
    return res.data?.fieldKeys.toList() ?? const <String>[];
  });

  @override
  Future<Uint8List> render(
    String templateCode,
    Map<String, String> fields, {
    required String locale,
  }) => _guard(() async {
    final request = PrintRenderRequest(
      (b) => b
        ..templateCode = templateCode
        ..fields = MapBuilder<String, PrintRenderRequestFieldsValue>({
          for (final e in fields.entries)
            e.key: PrintRenderRequestFieldsValue(
              (vb) => vb.anyOf =
                  AnyOf3<
                    String,
                    double,
                    BuiltList<PrintRenderRequestFieldsValueAnyOfInner>
                  >(values: {0: e.value}),
            ),
        }),
    );
    final res = await _api.printRenderPrint(
      printRenderRequest: request,
      // Accept-Language 随 render 步上浮（templates/schema 两步不带），
      // print 侧按头选模板语种。
      headers: {'Accept-Language': locale},
    );
    return res.data ?? Uint8List(0);
  });

  /// 传输层异常归一 PrintServiceUnreachable；print 语义错误原样穿透（seam
  /// 边界同款）。
  Future<T> _guard<T>(Future<T> Function() block) async {
    try {
      return await block();
    } on PrintError {
      rethrow;
    } on PrintServiceUnreachable {
      rethrow;
    } on DioException catch (e) {
      throw _mapDioException(e);
    } catch (e) {
      throw PrintServiceUnreachable(e);
    }
  }
}

/// print 响应非 2xx 归一（react assertPrintOk 位级同构）：5xx 或错误体不可解析
/// =不可达；4xx message 原样上浮。
Object _mapDioException(DioException e) {
  final res = e.response;
  if (res == null) return PrintServiceUnreachable(e);
  final status = res.statusCode ?? 0;
  if (status >= _serverErrorFloor) return PrintServiceUnreachable();
  final message = _parseErrorMessage(res.data);
  if (message == null) return PrintServiceUnreachable();
  return PrintError(message);
}

/// 错误体 {message} 解析：Map 直取；String / 字节（ResponseType.bytes 错误体）
/// 先解码再 jsonDecode；解不动 → null（上层归不可达）。
String? _parseErrorMessage(Object? data) {
  if (data == null) return null;
  if (data is Map) {
    final m = data['message'];
    return m is String ? m : null;
  }
  String text;
  if (data is String) {
    text = data;
  } else if (data is Uint8List) {
    text = utf8.decode(data, allowMalformed: true);
  } else if (data is List<int>) {
    text = utf8.decode(data, allowMalformed: true);
  } else {
    return null;
  }
  try {
    final o = jsonDecode(text);
    if (o is Map) {
      final m = o['message'];
      return m is String ? m : null;
    }
  } catch (_) {
    // 非 JSON 体 → 解不动
  }
  return null;
}

/// render 载荷三步链（android PrintApi.renderReportPdfWithCode 位级同构，react
/// ReportPreviewModal.renderPdfViaPrintService 同源）：① manifest 反查
/// templateCode（`$basename.docx` 全 stem basename 全等反查，miss →
/// PrintError('模板未登记')，禁数字前缀推导兜底——ADR-0019）；② schema 取
/// fieldKeys；③ fields = schema 键全集覆盖（flat 缺键落空串——flattenForDocx 的
/// 「—」兜底只在 flat 有键时生效）→ render 成品 PDF 字节。
Future<(String, Uint8List)> renderReportPdfWithCode(
  PrintChain printApi,
  String basename,
  Map<String, String> flat, {
  required String locale,
}) async {
  final manifest = await printApi.templates();
  final templateCode =
      resolveTemplateCode('$basename.docx', manifest) ??
      (throw PrintError('模板未登记'));
  final fieldKeys = await printApi.schema(templateCode);
  final fields = <String, String>{for (final k in fieldKeys) k: flat[k] ?? ''};
  final bytes = await printApi.render(templateCode, fields, locale: locale);
  return (templateCode, bytes);
}

/// 预览目标（android previewTarget 行 SampleReceipt 的 id+categoryCode 同位）。
class PdfPreviewTarget {
  const PdfPreviewTarget({required this.receiptId, required this.categoryCode});

  final String receiptId;
  final String categoryCode;
}

/// 三态（android PdfState 同构）：装载中 / 失败（message 原样上浮）/ 就绪
/// （成品 PDF 字节 + print manifest 反查的模板 code）。
sealed class PdfPreviewState {
  const PdfPreviewState();
}

class PdfPreviewLoading extends PdfPreviewState {
  const PdfPreviewLoading();
}

class PdfPreviewError extends PdfPreviewState {
  const PdfPreviewError(this.message);

  final String message;
}

class PdfPreviewReady extends PdfPreviewState {
  const PdfPreviewReady({required this.pdfBytes, required this.templateCode});

  final Uint8List pdfBytes;
  final String templateCode;
}

/// 预览编排八缝组（构造面收敛单对象：VM 只接 [PdfPreviewSeams]，缝成员名
/// 与 android VM 构造参数同位）。
class PdfPreviewSeams {
  const PdfPreviewSeams({
    required this.receiptLoad,
    required this.samplesLoad,
    required this.recordsLoad,
    required this.reportNamesLoad,
    required this.linksLoad,
    required this.seedLoad,
    required this.printApi,
    required this.manifestsLoad,
    required this.localeRead,
  });

  final Future<SampleReceipt> Function(String receiptId) receiptLoad;
  final Future<List<Sample>> Function(String receiptId) samplesLoad;
  final Future<List<TestRecord>> Function(String sampleId) recordsLoad;
  final Future<List<ReportNameRow>> Function() reportNamesLoad;
  final Future<List<RnParamLink>> Function() linksLoad;
  final Future<(List<TemplateParameter>, List<TechReq>)> Function() seedLoad;
  final PrintChain Function() printApi;
  final Future<Map<String, GridManifest>> Function() manifestsLoad;

  /// UI locale 读数（六语枚举串；六语化批新缝——机构栏译名 + render
  /// Accept-Language 头共用单源）。
  final String Function() localeRead;
}

/// 报告 PDF 预览 VM（android ReportPdfPreviewViewModel 位级同构；Task 12 渲染屏
/// 消费 state/samples 两 notifier——samples 供 ext 补录门取首样品覆盖面）。
class PdfPreviewVm {
  PdfPreviewVm(PdfPreviewSeams seams) : _seams = seams;

  final PdfPreviewSeams _seams;

  /// 三态 notifier（android MutableStateFlow 同位）。
  final ValueNotifier<PdfPreviewState> state = ValueNotifier<PdfPreviewState>(
    const PdfPreviewLoading(),
  );

  /// 当前单据样品（Task 12 ext 补录门消费：needsForm 判定取首样品 ext 覆盖面）。
  final ValueNotifier<List<Sample>> samples = ValueNotifier<List<Sample>>(
    const [],
  );

  Future<void> load(PdfPreviewTarget target) async {
    state.value = const PdfPreviewLoading();
    samples.value = const [];
    try {
      // UI locale 读数（六语化批：机构栏译名 + render Accept-Language 头共
      // 用单源；未知 locale fail-fast 抛 StateError，禁兜底——ADR-0019 同族）。
      final locale = _seams.localeRead();
      // 并发四取（android coroutineScope+async 同构：四 future 先起，任一失败
      // 整体抛出 fail-fast）。
      final fReceipt = _seams.receiptLoad(target.receiptId);
      final fNames = _seams.reportNamesLoad();
      final fLinks = _seams.linksLoad();
      final fSeed = _seams.seedLoad();
      final receipt = await fReceipt;
      final reportNames = await fNames;
      final links = await fLinks;
      final (parameters, techReqs) = await fSeed;

      ReportTemplateSeed.init(parameters: parameters, techReqs: techReqs);
      initReportTemplateData(reportNames: reportNames, links: links);

      final fetched = await _seams.samplesLoad(target.receiptId);
      samples.value = fetched;
      final records = <TestRecord>[];
      for (final s in fetched) {
        records.addAll(await _seams.recordsLoad(s.id));
      }

      final categoryCode = receipt.categoryCode;
      // null/空串都进「暂无报告模板」分支（T3 deferred minor：过滤晚到的行
      // templatePath 可能为空串；android isNullOrBlank 同构）。
      final templatePath = templatePathFor(categoryCode);
      if (templatePath == null || templatePath.isEmpty) {
        state.value = PdfPreviewError('当前报告类别（$categoryCode）暂无报告模板');
        return;
      }
      // basename 去 .docx 后缀（react registeredBasename 同构）；manifest 登记
      // 面外 = 未登记。
      final basename = templatePath.endsWith('.docx')
          ? templatePath.substring(0, templatePath.length - '.docx'.length)
          : templatePath;
      final manifests = await _seams.manifestsLoad();
      if (manifests[basename] == null) {
        state.value = const PdfPreviewError('模板未登记');
        return;
      }

      final displaySamples = applyComposedSampleName(fetched);
      final structured = assembleReport(
        TemplateAssembleInput(
          receipt: receipt,
          samples: displaySamples,
          records: records,
          org: orgInfoFor(locale),
        ),
      );
      final flat = flattenForDocx(
        categoryCode,
        basename,
        structured,
        displaySamples,
        records,
        manifests,
      );
      final (templateCode, bytes) = await renderReportPdfWithCode(
        _seams.printApi(),
        basename,
        flat,
        locale: locale,
      );
      state.value = PdfPreviewReady(
        pdfBytes: bytes,
        templateCode: templateCode,
      );
    } catch (e) {
      samples.value = const [];
      state.value = PdfPreviewError(_errorMessage(e));
    }
  }

  /// 缝异常 message 原样上浮（android `e.message ?: "加载预览失败"` 同构）：
  /// print 两错误类直取 message；Exception('...') 的文案在 toString 里带
  /// `Exception: ` 前缀，剥壳取文；其余形态兜「加载预览失败」。
  String _errorMessage(Object e) => switch (e) {
    PrintError(:final message) => message,
    PrintServiceUnreachable() => printServiceUnreachableText,
    _ => _stripExceptionPrefix(e.toString()),
  };

  String _stripExceptionPrefix(String s) {
    const prefix = 'Exception: ';
    final text = s.startsWith(prefix) ? s.substring(prefix.length) : s;
    return text.isEmpty ? '加载预览失败' : text;
  }
}

/// 预览用样品名合成（react ReportPreviewModal.applyComposedSampleName 位级同构，
/// android 同名 fn 镜像）：把首样品的 sampleName 合成成 `${model} ${grade}
/// ${brand}`——ext 补录值（sampleModel/sampleGrade/sampleBrand，历史数据迁移期）
/// 优先，再回退内建字段；空段滤除后 " " 连接，三段全空原样返回。不改 DB，只改
/// 本次预览用的内存列表（ypmc 与 web 同源）。
List<Sample> applyComposedSampleName(List<Sample> samples) {
  if (samples.isEmpty) return samples;
  final s0 = samples.first;
  final model = s0.ext['sampleModel'] ?? s0.model ?? '';
  final grade = s0.ext['sampleGrade'] ?? s0.grade ?? '';
  final brand = s0.ext['sampleBrand'] ?? s0.brand ?? '';
  final composed = [
    model,
    grade,
    brand,
  ].where((p) => p.trim().isNotEmpty).join(' ');
  if (composed.isEmpty) return samples;
  final copy = s0.rebuild((b) => b..sampleName = composed);
  return [copy, ...samples.sublist(1)];
}

// —— 生成模型 → 模板层投影（android ReportPdfPreviewWire 缝组同构）——

/// InspectionReportName → ReportNameRow（extFields 恒空：生成契约已退役
/// ext_fields，2026-12-01 用户裁定，补录门显式空态——ReportNameRow KDoc 在案）。
ReportNameRow toReportNameRow(InspectionReportName r) =>
    ReportNameRow(r.code, fullName: r.fullName, templatePath: r.templatePath);

/// ReportNameParameterLink → RnParamLink。
RnParamLink toRnParamLink(ReportNameParameterLink l) =>
    RnParamLink(l.reportNameCode, l.inspectionParameterCode);

/// InspectionParameter → TemplateParameter。
TemplateParameter toTemplateParameter(InspectionParameter p) =>
    TemplateParameter(p.code, p.name);

/// 判定比较符枚举 → wire 文案（≥/≤/=；EnumClass `.name` 是 Dart 标识符非
/// wireName——android `.value` 同位的显式映射，mockResult 按 '≥'/'≤' 分支消费）。
/// 未知枚举常量 fail-fast（禁静默兜底——suite 硬规则 §1）。
String comparisonText(RequirementComparison c) => switch (c) {
  RequirementComparison.gte => '≥',
  RequirementComparison.lte => '≤',
  RequirementComparison.equal => '=',
  RequirementComparison.range => 'range',
  RequirementComparison.eq => 'eq',
  _ => throw StateError('未知判定比较符枚举：$c'),
};

/// 生成模型 TechnicalRequirement → 模板层 TechReq 投影（mockResult/requirement
/// 渲染消费面单源；限值 num→double 数值同域，valueType wire 名=标识符直取
/// `.name`，comparison 走 [comparisonText] 显式映射）。
TechReq toTechReq(TechnicalRequirement r) => TechReq(
  inspectionParameterCode: r.inspectionParameterCode,
  valueType: r.valueType.name,
  minValue: r.minValue?.toDouble(),
  maxValue: r.maxValue?.toDouble(),
  comparison: comparisonText(r.comparison),
  grade: r.grade,
  sieve: r.sieve,
  remark: r.remark,
);

/// 生产装配（android ReportPdfPreviewScreen 组装同位）：数据缝走 Task 1
/// providers（receipt/samples/records=会话域，report-names/links/seed=rules 域），
/// print 缝 = 生成 PrintApi 经 [DioPrintChain]，manifest 装载 = Task 10 assets
/// 注册表。Task 12 渲染屏 read 本 provider 后 vm.load(target)。
final pdfPreviewVmProvider = Provider<PdfPreviewVm>((ref) {
  return PdfPreviewVm(
    PdfPreviewSeams(
      // await 括链后缀 .data! 是 format 抖动构造（in-place 两形态振荡）——
      // 拆局部变量落稳定形。
      receiptLoad: (id) async {
        final res = await ref
            .read(receiptsApiProvider)
            .receiptsGetReceipt(id: id);
        return res.data!;
      },
      samplesLoad: (id) async =>
          (await ref
                  .read(samplesApiProvider)
                  .samplesListSamples(page: 1, pageSize: 200, receiptId: id))
              .data
              ?.items
              .toList() ??
          const <Sample>[],
      recordsLoad: (sampleId) async =>
          (await ref
                  .read(testRecordsApiProvider)
                  .testRecordsListTestRecords(
                    page: 1,
                    pageSize: 200,
                    sampleId: sampleId,
                  ))
              .data
              ?.items
              .toList() ??
          const <TestRecord>[],
      reportNamesLoad: () async =>
          (await ref
                  .read(reportNamesApiProvider)
                  .reportNamesListReportNames(page: 1, pageSize: 200))
              .data
              ?.items
              .map(toReportNameRow)
              .toList() ??
          const <ReportNameRow>[],
      linksLoad: () async =>
          (await ref
                  .read(reportNamesApiProvider)
                  .reportNamesListReportNameParameterLinks())
              .data
              ?.items
              .map(toRnParamLink)
              .toList() ??
          const <RnParamLink>[],
      seedLoad: () async {
        final params = await ref
            .read(inspectionDictionaryApiProvider)
            .inspectionDictionaryListParameters(page: 1, pageSize: 200);
        final reqs = await ref
            .read(technicalRequirementsApiProvider)
            .technicalRequirementsListTechnicalRequirements();
        return (
          params.data?.items.map(toTemplateParameter).toList() ??
              const <TemplateParameter>[],
          reqs.data?.map(toTechReq).toList() ?? const <TechReq>[],
        );
      },
      printApi: () => DioPrintChain(ref.read(printApiProvider)),
      manifestsLoad: loadGridManifestsFromAssets,
      localeRead: () => ref.read(localeProvider),
    ),
  );
});
