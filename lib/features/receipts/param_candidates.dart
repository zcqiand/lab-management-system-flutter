import 'package:lab_management_system_flutter/core/i18n/pick_i18n.dart';
import 'package:lab_management_system_flutter/generated/rules_api/lab_rules_generated.dart'
    hide standardSerializers;

/// 接样单依据/参数候选过滤纯函数引擎（Task 7，android `core/ReceiptCandidates.kt`
/// 镜像；不碰 API）。全部保 `all` 原序（过滤不重排——chip 组顺序稳定）。
/// 消费面：依据分区 chip 组（page）与 selectedParamCodes 并集装载（VM）。

/// 依据候选（判定依据 role=JUDGMENT / 检测依据 role=TESTING 共用一份过滤语义）：
/// linkedCodes=报告名称该角色关联的 standard code 集。**纯过滤，与 web 正典
/// `allStandards.filter(s => set.has(s.code))` 同构**——空集（未选报告名称 /
/// success-but-empty / 拉取失败三路同形）→ 空候选 + 屏层提示
/// 「（该报告名称未关联标准）」。2026-12-12 裁定：「退化全量」仅属样品四码表
/// object links，依据面不适用。
List<InspectionStandard> candidatesForRole(
  List<InspectionStandard> all,
  Set<String> linkedCodes,
) => <InspectionStandard>[
  for (final s in all)
    if (linkedCodes.contains(s.code)) s,
];

/// 选中标准并集：每组=一条选中标准的 standardParameterLinks 参数 code 集，
/// 跨组去重并成集（多条标准勾到同一参数时只出现一次）。
Set<String> unionParamCodes(List<Set<String>> linkGroups) => <String>{
  for (final group in linkGroups) ...group,
};

/// 检测参数候选三级塌缩优先级（android parameterCandidates 同构；Review Focus
/// 钉面「优先级错置」）：**selectedUnion 非空→按其过滤；否则 reportLinked
/// 非空→按其过滤；否则全部**（选中标准并集 > 报告名称关联参数 > 全部参数）。
List<InspectionParameter> parameterCandidates(
  List<InspectionParameter> all,
  Set<String> selectedUnion,
  Set<String> reportLinked,
) {
  if (selectedUnion.isNotEmpty) {
    return <InspectionParameter>[
      for (final p in all)
        if (selectedUnion.contains(p.code)) p,
    ];
  }
  if (reportLinked.isNotEmpty) {
    return <InspectionParameter>[
      for (final p in all)
        if (reportLinked.contains(p.code)) p,
    ];
  }
  return List<InspectionParameter>.of(all);
}

/// 检测参数 chip 文案（android BasisSectionContent 同构）：unit 非空→
/// `name（unit）`（全角括号）；unit null→裸 name。
/// refdata-i18n Task 13：name/unit 五语孪生取值（react 检测能力列表 name+unit 双接同款）。
String parameterLabel(InspectionParameter p, String locale) => p.unit == null
    ? pickI18n(p.name, p.nameI18n?.toMap(), locale)
    : '${pickI18n(p.name, p.nameI18n?.toMap(), locale)}（${pickI18n(p.unit!, p.unitI18n?.toMap(), locale)}）';
