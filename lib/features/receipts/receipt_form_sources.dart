import 'package:lab_management_system_flutter/generated/rules_api/lab_rules_generated.dart'
    hide standardSerializers;

/// 三源字典分页常量（spec 2026-12-12「三源字典启动加载」，android
/// core/ReceiptFormSources.kt 镜像）。parameters=1000 钉死：>500 条，拉小了
/// 高位编码参数 IP-0548.. 被分页截断勾不到（实付坑）。
const int sourcePageSizeReportNames = 200;
const int sourcePageSizeStandards = 200;
const int sourcePageSizeParameters = 1000;

/// 接样单表单三源字典快照。failed=三源任一失败（非 2xx 或网络异常）→
/// 合并错误条，表单仍可用（不停加载态，web 同构）。
class ReceiptFormSources {
  const ReceiptFormSources({
    required this.reportNames,
    required this.standards,
    required this.parameters,
    required this.failed,
  });

  final List<InspectionReportName> reportNames;
  final List<InspectionStandard> standards;
  final List<InspectionParameter> parameters;
  final bool failed;
}

/// 三源字典启动装载：report-names / standards / parameters 各拉一页
///（page=1，常量 pageSize），query 只走生成 API 参数（禁绕生成面拼 query）。
/// 三个 future 全数发出再逐个 await 汇合——三请求在途重叠（web Promise.all
/// 同构，android async/awaitAll 镜像）。每源独立容错：单源失败 → 该源空列表 +
/// failed=true，其余两源照常（dart 生成 client 非 2xx 走 DioException 抛出——
/// kotlin 版 resp.success 分支在此不适用，catch 形状同效）。
Future<ReceiptFormSources> loadReceiptFormSources(
  ReportNamesApi reportNamesApi,
  InspectionDictionaryApi dictionaryApi,
) async {
  // 三个 _loadSource 同步全数调用（future 已在途），之后才逐个 await 汇合——
  // 顺序写法写成「await 后再发起下一个」即退化为串行墙，被并行测试钉红
  //（falsification 已验：串行探针下 maxInFlight=1 → 并行测试红）。
  final namesFuture = _loadSource(() async {
    final resp = await reportNamesApi.reportNamesListReportNames(
      page: 1,
      pageSize: sourcePageSizeReportNames,
    );
    return resp.data?.items.toList() ?? List<InspectionReportName>.empty();
  });
  final standardsFuture = _loadSource(() async {
    final resp = await dictionaryApi.inspectionDictionaryListStandards(
      page: 1,
      pageSize: sourcePageSizeStandards,
    );
    return resp.data?.items.toList() ?? List<InspectionStandard>.empty();
  });
  final parametersFuture = _loadSource(() async {
    final resp = await dictionaryApi.inspectionDictionaryListParameters(
      page: 1,
      pageSize: sourcePageSizeParameters,
    );
    return resp.data?.items.toList() ?? List<InspectionParameter>.empty();
  });
  final (names, namesOk) = await namesFuture;
  final (standards, standardsOk) = await standardsFuture;
  final (parameters, parametersOk) = await parametersFuture;

  return ReceiptFormSources(
    reportNames: names,
    standards: standards,
    parameters: parameters,
    failed: !(namesOk && standardsOk && parametersOk),
  );
}

/// 单源容错装载：块抛任何异常（网络不可达/解码/非 2xx DioException）→
/// 空列表 + false，不外抛（容错不抛：任一源失败不得阻断其余两源）。
Future<(List<T>, bool)> _loadSource<T>(Future<List<T>> Function() fetch) async {
  try {
    final items = await fetch();
    return (items, true);
  } catch (_) {
    return (List<T>.empty(), false);
  }
}
