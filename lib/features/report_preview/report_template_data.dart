import 'dart:convert';

import 'package:lab_management_system_flutter/features/receipts/ext_field_def.dart';
import 'package:lab_management_system_flutter/features/report_preview/report_template_seed.dart';
import 'package:lab_management_system_flutter/generated/model/sample.dart';
import 'package:lab_management_system_flutter/generated/model/sample_receipt.dart';
import 'package:lab_management_system_flutter/generated/model/test_record.dart';

/// reportTemplateData 装配/投影移植（报告 PDF 预览 T3，Task 9；react canonical
/// src/features/data-entry/reportTemplateData.ts 位级同构，android
/// ReportTemplate.kt 第二参照；Task 10 grid manifest / Task 11 预览 VM 编排
/// 的直接上游）：
/// - assembleConcreteReport/assembleReport 装配（试件轴 15 行钉死 + 参数轴
///   RN→param items）
/// - resolveTemplateCode basename 全等反查（禁数字前缀推导兜底——ADR-0019）
/// - flattenForDocx grid manifest source 解析（10 种前缀 + walkJsonPath +
///   「—」空值兜底）；数值插值（fmtNum/pickResultDisplay/record: 取数）一律走
///   jsNum 的 JS number→string 同形渲染；`mock:<key>` 走 stableHash + toFixed
///   （toFixed(1) 同形）。
///
/// B1 Phase3 Task 11 同构：可变缓存 + init 装载（未 init = 空 = 显式空态，
/// 模板路径 null → 「暂无报告模板」分支），不吃任何 bundle 快照。

/// 机构信息（M01.F01）——报告模板表头的检测单位信息。shared 契约无 org-info
/// 端点/模型，此类型仅是报告填充层的视图输入（调用方现传 null，机构字段留空）。
class OrgInfo {
  const OrgInfo({
    required this.orgName,
    required this.registeredAddress,
    required this.testingSiteAddress,
    required this.postalCode,
    required this.contactPhone,
    required this.email,
    required this.qualificationCertNo,
    required this.updatedAt,
  });

  final String orgName;
  final String registeredAddress;
  final String testingSiteAddress;
  final String postalCode;
  final String contactPhone;
  final String email;
  final String qualificationCertNo;
  final String updatedAt;
}

/// 检测数据表的一行 = 一个样品（105_混凝土抗压强度检测报告.docx 填充行，
/// 字段名与 TS 逐字同）。
///
/// 模板物理结构：TABLE#0 共 5 个 vMerge 段（r1/r4/r7/r10/r13），每段 3 行高，
/// 每段放 1 个样品；ybbh 等 9 列段内 3 行合并显示，kyqd 列每段 3 个独立 cell
/// （kyqd0/1/2 → 3 个试件强度）；kyqd 为合并列（\n 分行），108 砂浆模板用。
class SpecimenRow {
  const SpecimenRow(
    this.ybbh,
    this.gcbw,
    this.sjdj,
    this.gccm,
    this.cxrq,
    this.jcrq,
    this.lq,
    this.yhtj,
    this.kyqd0,
    this.kyqd1,
    this.kyqd2,
    this.kyqd,
    this.dbz,
  );

  final String ybbh; // 样品编号
  final String gcbw; // 工程部位
  final String sjdj; // 设计等级（混凝土取 model，如 C30）
  final String gccm; // 公称尺寸 长×宽×高（mm）
  final String cxrq; // 成型日期
  final String jcrq; // 检测日期
  final String lq; // 龄期（d）
  final String yhtj; // 养护条件
  final String kyqd0; // 抗压强度（MPa）——试件 1
  final String kyqd1; // 抗压强度（MPa）——试件 2
  final String kyqd2; // 抗压强度（MPa）——试件 3
  final String kyqd; // 抗压强度合并列（\n 分行）
  final String dbz; // 抗压强度代表值（MPa）
}

/// 通用表头字段（= TS ConcreteReportData 去 rows，29 字段名逐字同）。
/// 试件轴/参数轴两份模板共用；grid 模板里经 flattenForDocx strip 尾部
/// padLine 填充。
class CommonReportFields {
  const CommonReportFields({
    required this.jgmc,
    required this.bgmc,
    required this.wtdw,
    required this.bgbh,
    required this.gcmc,
    required this.sgdw,
    required this.sylr,
    required this.jzdw,
    required this.jzr,
    required this.ypms,
    required this.sccj,
    required this.jcyj,
    required this.jcbl,
    required this.zysb,
    required this.jcdz,
    required this.yply,
    required this.jchj,
    required this.pz,
    required this.sh,
    required this.jc,
    required this.qfrq,
    required this.zcdz,
    required this.jcnlcdz,
    required this.yzbm,
    required this.lxdh,
    required this.dzxx,
    required this.zzszsbh,
    required this.jcl,
    required this.bz,
  });

  final String jgmc; // 检验检测机构名称（org.orgName）
  final String bgmc; // 报告名称（RN 对应的 fullName）
  final String wtdw; // 委托单位
  final String bgbh; // 报告编号
  final String gcmc; // 工程名称
  final String sgdw; // 施工单位
  final String sylr; // 收样日期
  final String jzdw; // 见证单位
  final String jzr; // 见证人
  final String ypms; // 样品描述
  final String sccj; // 生产厂家/商标
  final String jcyj; // 检测依据
  final String jcbl; // 检测类别
  final String zysb; // 主要设备
  final String jcdz; // 检测地址
  final String yply; // 样品来源
  final String jchj; // 检测环境
  final String pz; // 批准人
  final String sh; // 审核人
  final String jc; // 检测人
  final String qfrq; // 签发日期
  final String zcdz; // 注册地址
  final String jcnlcdz; // 检测能力场所地址
  final String yzbm; // 邮政编码
  final String lxdh; // 联系电话
  final String dzxx; // 电子信箱
  final String zzszsbh; // 资质证书编号
  final String jcl; // 检测结论
  final String bz; // 备注

  /// 字段名字典（resolveSource `common.<field>` 反查 + flattenForDocx 通用投影
  /// 共用单源）。
  Map<String, String> toMap() => <String, String>{
    'jgmc': jgmc,
    'bgmc': bgmc,
    'wtdw': wtdw,
    'bgbh': bgbh,
    'gcmc': gcmc,
    'sgdw': sgdw,
    'sylr': sylr,
    'jzdw': jzdw,
    'jzr': jzr,
    'ypms': ypms,
    'sccj': sccj,
    'jcyj': jcyj,
    'jcbl': jcbl,
    'zysb': zysb,
    'jcdz': jcdz,
    'yply': yply,
    'jchj': jchj,
    'pz': pz,
    'sh': sh,
    'jc': jc,
    'qfrq': qfrq,
    'zcdz': zcdz,
    'jcnlcdz': jcnlcdz,
    'yzbm': yzbm,
    'lxdh': lxdh,
    'dzxx': dzxx,
    'zzszsbh': zzszsbh,
    'jcl': jcl,
    'bz': bz,
  };
}

/// 105_混凝土抗压强度检测报告.docx 的填充数据 = 通用表头字段 + 检测数据表
/// （固定 15 行）。
class ConcreteReportData {
  const ConcreteReportData(this.common, this.rows);

  final CommonReportFields common;
  final List<SpecimenRow> rows;
}

/// 参数轴结果表一行。
class ParameterItem {
  const ParameterItem({
    required this.xh,
    required this.mc,
    required this.jz,
    required this.jzByGrade,
    required this.jcz,
    required this.dw,
    required this.jd,
    required this.jcyj,
    this.strengths,
  });

  final String xh; // 序号
  final String mc; // 项目名称
  final String jz; // 检测值/技术指标（要求）——单列模板用
  final List<String> jzByGrade; // 技术要求分类列（Ⅰ类/Ⅱ类/Ⅲ类），{pN_jz1..3} 用
  final String jcz; // 检测值
  final String dw; // 单位
  final String jd; // 判定
  final String jcyj; // 检测依据/标准（per-row，为空表示无 per-param 检测标准）

  /// 每个试件的单个强度值（强度类参数），来自 TestRecord.result JSON。
  /// 成员保留可空（JSON null 元素占位保索引，与 TS `strengths as number[]`
  /// 含 null 位级同形）。
  final List<double?>? strengths;
}

/// print 仓 GET /api/print/templates 清单行（前端只消费 fileName/code）。
class PrintTemplateItem {
  const PrintTemplateItem(this.code, this.fileName);

  final String code;
  final String fileName;
}

/// assembleReport 产物：通用表头 + （参数轴 items ｜ 试件轴 rows）二选一。
class AssembledReport {
  const AssembledReport({
    required this.common,
    this.items = const [],
    this.rows = const [],
  });

  final CommonReportFields common;
  final List<ParameterItem> items;
  final List<SpecimenRow> rows;
}

class TemplateAssembleInput {
  const TemplateAssembleInput({
    required this.receipt,
    required this.samples,
    required this.records,
    this.org,
  });

  final SampleReceipt receipt;
  final List<Sample> samples;
  final List<TestRecord> records;
  final OrgInfo? org;
}

/// RN 原始行（init 注入臂用）。extFields=类别级扩展属性补录字段定义：live 契约
/// 已退役 ext_fields（2026-12-01 用户裁定）时恒空数组，补录门显式空态。
class ReportNameRow {
  const ReportNameRow(
    this.code, {
    this.fullName,
    this.templatePath,
    this.extFields = const [],
  });

  final String code;
  final String? fullName;
  final String? templatePath;
  final List<ExtFieldDef> extFields;
}

class RnParamLink {
  const RnParamLink(this.reportNameCode, this.inspectionParameterCode);

  final String reportNameCode;
  final String inspectionParameterCode;
}

/// grid manifest 单格映射（react canonical 各 .inject.json cells[] 项同构）：
/// (table,row,col) 三元组定位格子，tag 对齐字段锚，source 是取值路径（如
/// `sample.sampleCode`），可空。装载/解析单源（assets 29 份注册表）由 Task 10
/// 落地，本类只是数据形状。
class GridManifestCell {
  const GridManifestCell(
    this.table,
    this.row,
    this.col,
    this.tag, [
    this.source,
  ]);

  final int table;
  final int row;
  final int col;
  final String tag;
  final String? source;
}

/// grid manifest 顶层（react canonical 同构）：mode/reportNameCode/comment
/// 描述位 + cells 格子集。
class GridManifest {
  const GridManifest({
    this.mode,
    this.reportNameCode,
    this.comment,
    this.cells = const [],
  });

  final String? mode;
  final String? reportNameCode;
  final String? comment;
  final List<GridManifestCell> cells;
}

// —— 模块级缓存（TS let 同位）——

Map<String, String> _reportFullName = {};
List<RnParamLink> _rnParams = const [];
Map<String, String> _templatePathByCode = {};
List<ReportNameRow> _reportNamesRaw = const [];

/// 装载报告名称 / RN→参数关联 / 模板路径缓存（幂等，可重复调用刷新）。
/// Seed.init 由调用方先行（TS initReportTemplateData 注入臂同构，本函数装的是
/// Seed.init 之外的 REPORT_FULL_NAME/RN_PARAMS/TEMPLATE_PATH_BY_CODE/
/// REPORT_NAMES_RAW）。生产取数链（SDK async 取数）由 Task 11 调用侧组装。
void initReportTemplateData({
  required List<ReportNameRow> reportNames,
  required List<RnParamLink> links,
}) {
  _reportFullName = {
    for (final r in reportNames)
      if (r.fullName != null) r.code: r.fullName!,
  };
  _rnParams = List.unmodifiable(links);
  _templatePathByCode = {
    for (final r in reportNames)
      if (r.templatePath != null) r.code: r.templatePath!,
  };
  _reportNamesRaw = List.unmodifiable(reportNames);
}

/// RN → 类别级扩展属性补录字段定义（react extFieldsFor 同构）。无 → 空数组。
/// live 装载恒空（契约已退役 ext_fields）；生成契约 ExtFieldDef.type 非空，
/// react 的 `type ?? 'text'` 兜底面不成立（android 第二参照同裁）。
List<ExtFieldDef> extFieldsFor(String categoryCode) {
  for (final r in _reportNamesRaw) {
    if (r.code == categoryCode) return r.extFields;
  }
  return const [];
}

/// RN → data/templates 模板文件名（预览模板路径用）。无 → null。
String? templatePathFor(String categoryCode) =>
    _templatePathByCode[categoryCode];

/// 表格固定行数：与预印表单一致，套打对齐用。
const int concreteTableRowCount = 15;

// —— 表头对齐：9pt 宋体下整行约 49 个汉字宽（与下方表格对齐）。
// 显示宽度按 CJK/全角=2、ASCII=1 计；不足时补全角空格，使两字段行的第二标签
// 列对齐、整行填满表格宽度。
const int _lineDisplayWidth = 98; // 整行（与表格同宽）
const int _labelDisplayWidth = 10; // 「委托单位：」5 汉字
const int _firstValueWidth = 38; // 两字段行第一个值的列宽
const int _secondValueWidth =
    _lineDisplayWidth - _labelDisplayWidth * 2 - _firstValueWidth; // = 40
const int _singleValueWidth =
    _lineDisplayWidth - _labelDisplayWidth; // 单字段行（工程名称）= 88

/// CJK/全角=2、ASCII=1 的显示宽度（TS for..of 按码点遍历同构 → runes）。
int displayWidth(String s) {
  var w = 0;
  for (final cp in s.runes) {
    w +=
        (cp >= 0x3000 && cp <= 0x9FFF) ||
            (cp >= 0xFF00 && cp <= 0xFFEF) ||
            (cp >= 0x2000 && cp <= 0x206F)
        ? 2
        : 1;
  }
  return w;
}

/// 用全角空格把 s 补到 target 显示宽度（不足才补，超出原样返回）。
String padLine(String s, int target) {
  final need = target - displayWidth(s);
  if (need <= 0) return s;
  return s + '　' * (need ~/ 2) + (need % 2 == 1 ? ' ' : '');
}

/// JS String.prototype.trim / /\s/ 的空白集（含 NBSP/FEFF，Dart trim 的
/// White_Space 集不认 FEFF）。
bool _isJsSpace(int cp) =>
    cp == 0x0009 ||
    (cp >= 0x000A && cp <= 0x000D) ||
    cp == 0x0020 ||
    cp == 0x00A0 ||
    cp == 0x1680 ||
    (cp >= 0x2000 && cp <= 0x200A) ||
    cp == 0x2028 ||
    cp == 0x2029 ||
    cp == 0x202F ||
    cp == 0x205F ||
    cp == 0x3000 ||
    cp == 0xFEFF;

/// TS `raw.replace(/[\s　]+$/u, '')` 同形：strip 尾部 padLine 填充。
String stripTrailing(String s) {
  var end = s.length;
  while (end > 0 && _isJsSpace(s.codeUnitAt(end - 1))) {
    end--;
  }
  return s.substring(0, end);
}

/// IP-0055 = 抗压强度检测参数（混凝土）。
const String _concreceStrengthParam = 'IP-0055';

/// 走试件轴的报告编号（沿用 105 的 10 列试件表）。
const Set<String> _specimenAxisRn = {'RN-105-1', 'RN-108-2'};

/// 报告编号 → 结果表轴："specimen"（试件轴）| "parameter"（参数轴）。
String reportAxis(String reportNameCode) =>
    _specimenAxisRn.contains(reportNameCode) ? 'specimen' : 'parameter';

/// fileName（任意扩展名）→ print 模板 code：basename 全等反查
/// （禁数字前缀推导兜底——ADR-0019）。
String? resolveTemplateCode(String fileName, List<PrintTemplateItem> manifest) {
  final stem = fileName.replaceFirst(RegExp(r'\.[^.]+$'), '');
  for (final t in manifest) {
    if (t.fileName.replaceFirst(RegExp(r'\.[^.]+$'), '') == stem) return t.code;
  }
  return null;
}

const _emptyRow = SpecimenRow(
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
);

List<SpecimenRow> _padRows(List<SpecimenRow> rows) {
  final out = rows.length > concreteTableRowCount
      ? rows.sublist(0, concreteTableRowCount)
      : List<SpecimenRow>.of(rows);
  while (out.length < concreteTableRowCount) {
    out.add(_emptyRow);
  }
  return out;
}

/// JS `String(Math.round(n*100)/100)` 同形（null/NaN → 空串）。
/// Math.round(x) = floor(x + 0.5)（JS 规则，负数半值向 +∞ 取整）。
String fmtNum(double? n) {
  if (n == null || n.isNaN) return '';
  return jsNum((n * 100 + 0.5).floorToDouble() / 100.0);
}

// —— IP-0055 test record.result 解析（ConcreteCompressCard.emit 的 JSON 形状）——

class _ConcreteCompressJson {
  const _ConcreteCompressJson(this.loads, this.strengths, this.representative);

  final List<double> loads;
  final List<double?> strengths;
  final double? representative;
}

/// 数字原语 → double（非数字 → null）；TS typeof number 检查同形。
double? _numOrNull(Object? v) => v is num ? v.toDouble() : null;

/// TS `typeof v === 'number' ? v : Number(v) || 0` 同形（null→0、数字串→数值、
/// 其他→NaN||0=0）。
double _numCoerce(Object? v) {
  if (v is num) return v.toDouble();
  if (v is String) return double.tryParse(v.trim()) ?? 0.0;
  if (v is bool) return v ? 1.0 : 0.0;
  return 0.0;
}

/// `List<double?>` 元素映射（JSON null 占位保索引）。
List<double?> _strengthsOf(List<dynamic> raw) => raw
    .map((v) => v == null ? null : (v is num ? v.toDouble() : null))
    .toList();

_ConcreteCompressJson? _parseConcreteCompressJson(String? raw) {
  if (raw == null) return null;
  final trimmed = raw.trim();
  if (!trimmed.startsWith('{')) return null;
  try {
    final obj = jsonDecode(trimmed);
    if (obj is! Map) return null;
    final loads = obj['loads'];
    final strengths = obj['strengths'];
    if (loads is! List || strengths is! List) return null;
    return _ConcreteCompressJson(
      loads.map(_numCoerce).toList(),
      _strengthsOf(strengths),
      _numOrNull(obj['representative']),
    );
  } catch (_) {
    return null;
  }
}

/// 把接样单/样品/检测记录/机构信息拼成模板填充数据（1 样品 → 1 行 → 占 1 个
/// vMerge 段）。5 段 → 最多 5 个样品；padRows 补齐到 15 行（兼容原设计）。
ConcreteReportData assembleConcreteReport(TemplateAssembleInput input) {
  final receipt = input.receipt;
  final samples = input.samples;
  final records = input.records;
  final org = input.org;

  final rows = samples.map((s) {
    TestRecord? rec;
    for (final r in records) {
      if (r.sampleId == s.id && r.parameterCode == _concreceStrengthParam) {
        rec = r;
        break;
      }
    }
    final parsed = _parseConcreteCompressJson(rec?.result);
    // 3 个试件强度各填 1 个独立字段（docx 段内 3 个独立 cell 各 1 值，套打对齐）
    final ks = parsed?.strengths ?? const <double?>[];
    final fallback = rec?.result ?? '';
    final model = s.model;
    final grade = s.grade;
    return SpecimenRow(
      s.sampleCode,
      s.structuralPart ?? '',
      // 混凝土设计等级即强度等级（如 C30），落在 model；接头/砂石的等级在 grade。
      (model != null && model.isNotEmpty) ? model : (grade ?? ''),
      s.specification ?? '',
      s.arrivalDate ?? '',
      receipt.testEndDate ?? '',
      s.ext['age'] ?? '',
      s.ext['curingCondition'] ?? '',
      ks.isNotEmpty ? fmtNum(ks[0]) : fallback,
      ks.length > 1 ? fmtNum(ks[1]) : fallback,
      ks.length > 2 ? fmtNum(ks[2]) : fallback,
      // 合并列：有解析结果就把各试件强度按行拼进同一 cell，否则回退原始结果串
      ks.isNotEmpty ? ks.map(fmtNum).join('\n') : fallback,
      // dbz 单值：代表值（3 个强度均值）；老 result 字符串或空 → 回退原样
      parsed != null ? fmtNum(parsed.representative) : fallback,
    );
  }).toList();

  final firstSample = samples.isEmpty ? null : samples.first;
  final remark = firstSample?.remark;
  final sampleName = firstSample?.sampleName;
  return ConcreteReportData(
    CommonReportFields(
      jgmc: org?.orgName ?? '',
      bgmc: _reportFullName[receipt.categoryCode] ?? '',
      // 两字段行：第一值补到 FIRST_VALUE_WIDTH（使第二标签列对齐），
      // 第二值补到 SECOND_VALUE_WIDTH（填满表格行宽）。
      wtdw: padLine(receipt.clientUnit ?? '', _firstValueWidth),
      bgbh: padLine(receipt.reportCode ?? '', _secondValueWidth),
      gcmc: padLine(receipt.projectName ?? '', _singleValueWidth),
      sgdw: padLine(receipt.constructionUnit ?? '', _firstValueWidth),
      sylr: padLine(receipt.commissionDate, _secondValueWidth),
      jzdw: padLine(receipt.witnessUnit ?? '', _firstValueWidth),
      jzr: padLine(receipt.witness ?? '', _secondValueWidth),
      ypms: padLine(
        (remark != null && remark.isNotEmpty) ? remark : (sampleName ?? ''),
        _firstValueWidth,
      ),
      sccj: padLine(firstSample?.manufacturer ?? '', _secondValueWidth),
      jcyj: padLine(receipt.testingBasis?.join('、') ?? '', _firstValueWidth),
      jcbl: padLine(receipt.testCategory, _secondValueWidth),
      zysb: padLine(receipt.mainEquipment ?? '', _firstValueWidth),
      jcdz: padLine(org?.testingSiteAddress ?? '', _secondValueWidth),
      yply: padLine(receipt.sampleSource, _firstValueWidth),
      jchj: padLine(receipt.testEnvironment ?? '', _secondValueWidth),
      pz: '',
      sh: '',
      jc: receipt.testOperator ?? '',
      qfrq: receipt.reportDate ?? '',
      zcdz: org?.registeredAddress ?? '',
      jcnlcdz: org?.testingSiteAddress ?? '',
      yzbm: org?.postalCode ?? '',
      lxdh: org?.contactPhone ?? '',
      dzxx: org?.email ?? '',
      zzszsbh: org?.qualificationCertNo ?? '',
      jcl: receipt.conclusion ?? '',
      bz: receipt.remark ?? '',
    ),
    _padRows(rows),
  );
}

/// 报告结果单元格展示值：计算型卡片（{loads,strengths,mean|representative}
/// JSON）展示其代表值；普通纯文本原样返回；空/未录入返回 null 交由 mock 回退。
String? pickResultDisplay(String? raw) {
  if (raw == null || raw.isEmpty) return null;
  if (raw.trimLeft().startsWith('{')) {
    try {
      final o = jsonDecode(raw);
      if (o is Map) {
        // TS `o.mean ?? o.representative` 的 nullish 语义：null/缺位算缺失。
        final v = o['mean'] ?? o['representative'];
        final n = _numOrNull(v);
        if (n != null) return jsNum(n);
      }
    } catch (_) {
      // 非法 JSON → 原样返回
    }
  }
  return raw;
}

/// 从强度类 TestRecord.result 解析单个强度值数组；非强度结果返回 null。
List<double?>? parseStrengthsFromResult(String? raw) {
  if (raw == null || !raw.trimLeft().startsWith('{')) return null;
  try {
    final o = jsonDecode(raw);
    if (o is! Map) return null;
    final s = o['strengths'];
    if (s is! List) return null;
    return _strengthsOf(s);
  } catch (_) {
    return null;
  }
}

/// 通用报告组装：按报告编号轴分发。试件轴（RN-105-1/RN-108-2）返回 15 行
/// rows；参数轴按 RN→参数 关联组装 items，无 TestRecord 时用 mockResult 回退。
AssembledReport assembleReport(TemplateAssembleInput input) {
  final common = assembleConcreteReport(input).common;
  final receipt = input.receipt;

  if (reportAxis(receipt.categoryCode) == 'specimen') {
    return AssembledReport(
      common: common,
      rows: assembleConcreteReport(input).rows,
    );
  }

  // 参数轴：按 RN→参数 关联组装 items
  final paramCodes = <String>[
    for (final l in _rnParams)
      if (l.reportNameCode == receipt.categoryCode) l.inspectionParameterCode,
  ];

  final items = <ParameterItem>[];
  for (var i = 0; i < paramCodes.length; i++) {
    final pc = paramCodes[i];
    TestRecord? rec;
    for (final r in input.records) {
      if (r.parameterCode == pc) {
        rec = r;
        break;
      }
    }
    final m = mockResult(pc);
    final req = ReportTemplateSeed.requirementFor(pc);
    items.add(
      ParameterItem(
        xh: '${i + 1}',
        mc: ReportTemplateSeed.parameterName(pc) ?? pc,
        jz: rec?.requirement ?? req.jz,
        jzByGrade: ReportTemplateSeed.requirementsByGrade(pc),
        jcz: pickResultDisplay(rec?.result) ?? m.jcz,
        dw: m.dw,
        jd: rec?.verdict ?? m.jd,
        // per-row 检测依据 = 该参数记录选定的检测标准；无则留空（—）。
        // 不再用技术要求文案兜底——那是「技术要求」列，不是「检测依据」。
        jcyj: rec?.standardCode ?? '',
        // 强度类参数：解析 result JSON 里的单个强度值数组（{qd*_0..N} 单格填充）。
        strengths: parseStrengthsFromResult(rec?.result),
      ),
    );
  }

  return AssembledReport(common: common, items: items);
}

// —— grid manifest 扁平化（Strategy A）——
//
// 30 份报告模板都是「整页布局大表」：结果表行是各类别固定的检测项，与 RN→参数
// 关联数据无法自动对齐 → grid-mode：每份模板配 data/templates/<basename>.
// inject.json sidecar，声明每个待填单元格 (table,row,col,tag) 的值来源 source。
//
// source 短语（冒号分隔）：
//   common.<field>  取 29 个通用表头字段之一
//   param:<code>:<field> / param:<code>:<grade>:<sieve>  参数取数/mock 回退/二维限值
//   sample.<field> / sample:<n>:<field>  首样品/按序号取样品字段
//   ext:<key>       首样品 ext[key]（类别级扩展属性）
//   row:<n>:<field> 试件轴按行号取 structured.rows[n]
//   record:<code>:<jsonPath> / srecord:<n>:<code>:<jsonPath>  记录 JSON 路径取数
//   static:<text>   字面量
//   mock:<key>      确定性 mock 数值

/// `mock:<key>` → 确定性百分比样数值（1.0–50.0 之间一位小数，形似合理即可）。
String mockValue(String key) => toFixed((stableHash(key) % 490) / 10 + 1, 1);

String _mockField(String code, String field) {
  final m = mockResult(code);
  switch (field) {
    case 'jcz':
      return m.jcz;
    case 'dw':
      return m.dw;
    case 'jd':
      return m.jd;
    case 'jz':
      return ReportTemplateSeed.requirementFor(code).jz;
    // 检测依据非技术要求：mock 无 per-param 检测标准 → 留空（—）。
    case 'jcyj':
      return '';
    case 'mc':
      return ReportTemplateSeed.parameterName(code) ?? code;
    default:
      return '';
  }
}

/// 样品字段名反查（TS 动态属性读取同形；契约外字段/缺失 → 空串）。
String _sampleField(Sample? s, String field) {
  if (s == null) return '';
  switch (field) {
    case 'id':
      return s.id;
    case 'tenantId':
      return s.tenantId;
    case 'receiptId':
      return s.receiptId;
    case 'sampleCode':
      return s.sampleCode;
    case 'createdAt':
      return s.createdAt;
    case 'updatedAt':
      return s.updatedAt;
    case 'sampleName':
      return s.sampleName ?? '';
    case 'model':
      return s.model ?? '';
    case 'specification':
      return s.specification ?? '';
    case 'grade':
      return s.grade ?? '';
    case 'brand':
      return s.brand ?? '';
    case 'manufacturer':
      return s.manufacturer ?? '';
    case 'structuralPart':
      return s.structuralPart ?? '';
    case 'representQuantity':
      return s.representQuantity ?? '';
    case 'sampleQuantity':
      return s.sampleQuantity ?? '';
    case 'batchNumber':
      return s.batchNumber ?? '';
    case 'supplyUnit':
      return s.supplyUnit ?? '';
    case 'arrivalDate':
      return s.arrivalDate ?? '';
    case 'samplingDate':
      return s.samplingDate ?? '';
    case 'remark':
      return s.remark ?? '';
    default:
      return '';
  }
}

/// 试件轴行字段名反查。
String _rowField(SpecimenRow? r, String field) {
  if (r == null) return '';
  switch (field) {
    case 'ybbh':
      return r.ybbh;
    case 'gcbw':
      return r.gcbw;
    case 'sjdj':
      return r.sjdj;
    case 'gccm':
      return r.gccm;
    case 'cxrq':
      return r.cxrq;
    case 'jcrq':
      return r.jcrq;
    case 'lq':
      return r.lq;
    case 'yhtj':
      return r.yhtj;
    case 'kyqd0':
      return r.kyqd0;
    case 'kyqd1':
      return r.kyqd1;
    case 'kyqd2':
      return r.kyqd2;
    case 'kyqd':
      return r.kyqd;
    case 'dbz':
      return r.dbz;
    default:
      return '';
  }
}

/// 参数轴行字段名反查（TS 动态属性读取同形）。
String _itemField(ParameterItem it, String field) {
  switch (field) {
    case 'xh':
      return it.xh;
    case 'mc':
      return it.mc;
    case 'jz':
      return it.jz;
    case 'jcz':
      return it.jcz;
    case 'dw':
      return it.dw;
    case 'jd':
      return it.jd;
    case 'jcyj':
      return it.jcyj;
    default:
      return '';
  }
}

/// JS String(v) 渲染 JSON 路径取数结果：数组=元素 "," 连接递归渲染
/// （JS Array.prototype.toString，JSON null 元素→空段同形）；
/// 对象 → "[object Object]" 同形；null/undefined → null（上层落空串）。
String? _jsStringValue(Object? v) {
  if (v == null) return null;
  if (v is String) return v;
  if (v is num) return jsNum(v.toDouble());
  if (v is bool) return v ? 'true' : 'false';
  if (v is List) {
    return v.map((e) => _jsStringValue(e) ?? '').join(',');
  }
  return '[object Object]';
}

/// 简易 JSON 路径解析：a / a.b / a[0] / a.b[2].c；不支持引号键。
/// 越界/类型错返回 null（TS undefined 同形）。
Object? _walkJsonPath(Object? obj, String path) {
  if (path.isEmpty) return obj;
  // 切分：先按 [N] 拆段，再按 . 拆段；段序保持。
  final segments = <Object>[]; // String（属性）| int（下标）
  final re = RegExp(r'([^\.\[\]]+)|\[(\d+)\]');
  for (final m in re.allMatches(path)) {
    final g1 = m.group(1);
    if (g1 != null) {
      segments.add(g1);
    } else {
      segments.add(int.parse(m.group(2)!));
    }
  }
  Object? cur = obj;
  for (final seg in segments) {
    if (cur == null) return null;
    if (seg is int) {
      if (cur is! List) return null;
      cur = (seg >= 0 && seg < cur.length) ? cur[seg] : null;
    } else {
      if (cur is! Map) return null;
      cur = cur[seg];
    }
  }
  return cur;
}

final _jzFieldRe = RegExp(r'^jz(\d+)$');
final _sFieldRe = RegExp(r'^s(\d+)$');

/// 单个 source 短语 → 值（公开供测试；生产面走 flattenForDocx）。
/// 空值返回空串，由 flattenForDocx 统一兜底「—」。
String resolveSource(
  String src,
  CommonReportFields common,
  Map<String, ParameterItem> itemByCode,
  List<Sample> samples,
  List<SpecimenRow> rows,
  List<TestRecord> records,
) {
  if (src.startsWith('common.')) {
    // 29 个通用表头字段是 105 段落布局专用、被 padLine 填充；grid 模板把它们
    // 进表格 cell / 101 式段落，填充会撑爆变形 → strip 尾部填充恢复原始值。
    return stripTrailing(common.toMap()[src.substring(7)] ?? '');
  }
  if (src.startsWith('param:')) {
    final parts = src.split(
      ':',
    ); // ['param', code, field] 或 ['param', code, grade, sieve]
    final code = parts.length > 1 ? parts[1] : '';
    // param:<code>:<grade>:<sieve> —— 二维限值（颗粒级配 GB/T 14684-2022 表 3），
    // 优先于 jzN/sN/jcyj 等一维字段检测（parts.length === 4 才进）。
    if (parts.length >= 4) {
      return ReportTemplateSeed.requirementByZoneAndSieve(
            code,
            parts[2],
            parts[3],
          ) ??
          '';
    }
    final field = parts.length > 2 ? parts[2] : '';
    final it = itemByCode[code];
    // field = jzN → 技术要求第 N 个分类列（jz1=Ⅰ类…）；field = sN → 单个强度值。
    final jzMatch = _jzFieldRe.firstMatch(field);
    if (jzMatch != null) {
      final idx = int.parse(jzMatch.group(1)!) - 1;
      if (it != null) {
        return (idx >= 0 && idx < it.jzByGrade.length) ? it.jzByGrade[idx] : '';
      }
      final grades = ReportTemplateSeed.requirementsByGrade(code);
      return (idx >= 0 && idx < grades.length) ? grades[idx] : '';
    }
    final sMatch = _sFieldRe.firstMatch(field);
    if (sMatch != null) {
      final idx = int.parse(sMatch.group(1)!);
      final strengths = it?.strengths;
      final v = (strengths != null && idx >= 0 && idx < strengths.length)
          ? strengths[idx]
          : null;
      return v == null ? '' : jsNum(v);
    }
    if (it != null) return _itemField(it, field);
    return _mockField(code, field);
  }
  if (src.startsWith('sample.')) {
    return _sampleField(
      samples.isEmpty ? null : samples.first,
      src.substring(7),
    );
  }
  // sample:<n>:<field> —— 第 n 个样品的字段（n 从 0 起）。`sample.<field>` 只能
  // 取首个样品；抗渗一类「一份报告 = 多个样品块」的模板（s1_/s2_/s3_ 三段）必须
  // 能按样品序号定位，否则 2、3 段永远渲染首样品。
  if (src.startsWith('sample:')) {
    final parts = src.split(':'); // ['sample', index, field]
    final idx = parts.length > 1 ? int.tryParse(parts[1]) ?? -1 : -1;
    final s = (idx >= 0 && idx < samples.length) ? samples[idx] : null;
    return _sampleField(s, parts.length > 2 ? parts[2] : '');
  }
  // ext:<key> —— 类别级扩展属性（Sample.ext[key]，样品维护录入面）。
  if (src.startsWith('ext:')) {
    final s = samples.isEmpty ? null : samples.first;
    return s?.ext[src.substring(4)] ?? '';
  }
  // row:<n>:<field> —— 试件轴 grid 模板按行号取 structured.rows[n]。
  if (src.startsWith('row:')) {
    final parts = src.split(':'); // ['row', index, field]
    final idx = parts.length > 1 ? int.tryParse(parts[1]) ?? -1 : -1;
    final r = (idx >= 0 && idx < rows.length) ? rows[idx] : null;
    return _rowField(r, parts.length > 2 ? parts[2] : '');
  }
  // record:<code>:<jsonPath> —— 从 TestRecord.result JSON 解析任意字段；
  // 路径语法 a.b.c[0].d（点号属性 + 方括号下标）。
  if (src.startsWith('record:')) {
    final parts = src.split(':');
    final code = parts.length > 1 ? parts[1] : '';
    final path = parts.length > 2 ? parts.sublist(2).join(':') : '';
    TestRecord? rec;
    for (final r in records) {
      if (r.parameterCode == code) {
        rec = r;
        break;
      }
    }
    if (rec == null || rec.result.isEmpty) return '';
    try {
      return _jsStringValue(_walkJsonPath(jsonDecode(rec.result), path)) ?? '';
    } catch (_) {
      return '';
    }
  }
  // srecord:<n>:<code>:<jsonPath> —— 按样品序号取该样品的记录 JSON（跨样品分块
  // 模板）：`record:` 只命中首条记录，抗渗（RN-105-2）等多样品分块需逐样品取数。
  if (src.startsWith('srecord:')) {
    final parts = src.split(':');
    final idx = parts.length > 1 ? int.tryParse(parts[1]) ?? -1 : -1;
    final code = parts.length > 2 ? parts[2] : '';
    final path = parts.length > 3 ? parts.sublist(3).join(':') : '';
    final s = (idx >= 0 && idx < samples.length) ? samples[idx] : null;
    if (s == null) return '';
    TestRecord? rec;
    for (final r in records) {
      if (r.sampleId == s.id && r.parameterCode == code) {
        rec = r;
        break;
      }
    }
    if (rec == null || rec.result.isEmpty) return '';
    try {
      return _jsStringValue(_walkJsonPath(jsonDecode(rec.result), path)) ?? '';
    } catch (_) {
      return '';
    }
  }
  if (src.startsWith('static:')) return src.substring(7);
  if (src.startsWith('mock:')) return mockValue(src.substring(5));
  return '';
}

/// 把 assembleReport 的结构化数据扁平化成 {tag: value}（docx 填充面）。
///
/// - grid 模板（manifests 有 basename）：按 source 解析每 cell tag，合并 29 个
///   通用表头字段（strip 尾部填充）+ 样品摘要 {ypbh/ypmc/gcbw/gccm}；空值一律「—」。
/// - loop/specimen 模板（无 manifest）：TS 返回结构化对象本身（含 items/rows）；
///   Dart 契约面是 `Map<String,String>`，此处返回 strip 前的 29 字段平文表
///   （padded），items/rows 由调用方直接读 structured——位级同形（padLine 值
///   原样保留，android 第二参照同裁）。
Map<String, String> flattenForDocx(
  String categoryCode,
  String templateBasename,
  AssembledReport structured,
  List<Sample> samples,
  List<TestRecord> records,
  Map<String, GridManifest> manifests,
) {
  final manifest = manifests[templateBasename];
  if (manifest == null) return structured.common.toMap();

  final common = structured.common;
  final items = structured.items;
  final rowsArr = structured.rows;

  // code → item：assembleReport 按 RN_PARAMS 顺序构建 items，这里同序对齐。
  final paramCodes = <String>[
    for (final l in _rnParams)
      if (l.reportNameCode == categoryCode) l.inspectionParameterCode,
  ];
  final itemByCode = <String, ParameterItem>{};
  for (var i = 0; i < paramCodes.length; i++) {
    if (i < items.length) itemByCode[paramCodes[i]] = items[i];
  }

  // 通用表头字段：grid 模板进 101 式段落/表格，padLine 填充会撑变形 → strip。
  final flat = <String, String>{};
  common.toMap().forEach((k, v) {
    flat[k] = stripTrailing(v);
  });
  // 样品摘要（表头里样品编号/名称/工程部位/规格等单元格引用）。
  final s0 = samples.isEmpty ? null : samples.first;
  flat['ypbh'] = s0?.sampleCode ?? '';
  flat['ypmc'] = s0?.sampleName ?? '';
  flat['gcbw'] = s0?.structuralPart ?? '';
  flat['gccm'] = s0?.specification ?? '';

  final allCells = manifest.cells;
  for (final cell in allCells) {
    // 空 source 也写入空串，确保模板不报未定义 tag。
    flat[cell.tag] = cell.source != null
        ? resolveSource(
            cell.source!,
            common,
            itemByCode,
            samples,
            rowsArr,
            records,
          )
        : '';
  }
  // 报告预览约定：任何占位符内容为空 → 一律打印「—」（适用所有 tag）。
  for (final k in flat.keys.toList()) {
    final v = flat[k]!;
    var allSpace = v.isEmpty;
    if (!allSpace) {
      allSpace = true;
      for (final cu in v.codeUnits) {
        if (!_isJsSpace(cu)) {
          allSpace = false;
          break;
        }
      }
    }
    if (allSpace) flat[k] = '—';
  }
  return flat;
}
