import 'dart:typed_data';

/// reportTemplateSeed 移植（报告 PDF 预览 T2，Task 9；react canonical
/// src/features/data-entry/reportTemplateSeed.ts 位级同构，android
/// ReportTemplateSeed.kt 第二参照）：
/// - init 幂等刷新缓存（TS initReportTemplateSeed 注入臂同构；生产取数链由
///   Task 11 在调用侧组装——parameters pageSize 200 全量 + technicalRequirements
///   全量装载，本文件不做截断）；
/// - mockResult/requirementFor/requirementsByGrade/requirementByZoneAndSieve/
///   inferUnit 文案与数值必须与 web 同数据同输出——哈希 32 位无符号环绕、
///   双精度浮点同序运算、JS number→string 插值同形（jsNum）。
/// - 纯函数（stableHash/toFixed/mockResult/inferUnit/jsNum）落顶层可单测
///   （设计稿钉面）；状态装载面收 [ReportTemplateSeed] 类静态成员。

/// 技术要求（react TechReq 同构；仅声明 mock 生成器用到的字段）。
class TechReq {
  const TechReq({
    required this.inspectionParameterCode,
    required this.valueType,
    this.minValue,
    this.maxValue,
    this.comparison,
    this.grade,
    this.sieve,
    this.remark,
  });

  final String inspectionParameterCode;
  final String valueType;
  final double? minValue;
  final double? maxValue;

  /// 比较方向（「≥」/「≤」…）。
  final String? comparison;

  /// 等级（Ⅰ类/Ⅱ类/Ⅲ类…）。砂石类标准按类别给不同限值，报告要分列展示。
  final String? grade;

  /// 筛孔（颗粒级配/筛分试验专用，如 4.75mm/2.36mm），与 grade（=级配区）
  /// 联合唯一定位「区×筛孔」二维限值。
  final String? sieve;
  final String? remark;
}

class TemplateParameter {
  const TemplateParameter(this.code, this.name);

  final String code;
  final String name;
}

class MockResult {
  const MockResult(this.jcz, this.dw, this.jd);

  final String jcz;
  final String dw;
  final String jd;

  @override
  bool operator ==(Object other) =>
      other is MockResult &&
      other.jcz == jcz &&
      other.dw == dw &&
      other.jd == jd;

  @override
  int get hashCode => Object.hash(jcz, dw, jd);

  @override
  String toString() => 'MockResult($jcz, $dw, $jd)';
}

class RequirementFor {
  const RequirementFor(this.jz, [this.req]);

  final String jz;
  final TechReq? req;
}

// —— 模块级缓存（TS let 同位；未 init = 空 = 显式空态）——

List<TemplateParameter> _parameters = const [];
List<TechReq> _techReqs = const [];
Map<String, String> _nameByCode = const {};

/// 稳定哈希（非随机）：`(h*31+charCodeAt)>>>0` 位级（charCodeAt = UTF-16 code
/// unit）。`mock:<key>`/mockResult 共用，保证同 key 同输出。
int stableHash(String s) {
  var h = 0;
  for (final cu in s.codeUnits) {
    // 乘加中间值 < 2^53（h≤0xFFFFFFFF ×31 ≈1.3e11）——VM/JS 双精确；
    // & 取低 32 位即 JS >>>0 的模 2^32 语义。
    h = (h * 31 + cu) & 0xFFFFFFFF;
  }
  // web（JS int32 有符号面）归一为无符号值，VM 恒 ≥0 不受影响。
  final r = h & 0xFFFFFFFF;
  return r >= 0 ? r : r + 0x100000000;
}

/// JS `String(v)` 同形渲染（`${v}` 插值位级一致的关键）：Dart double.toString
/// 与 JS 同为最短往返数字串，但整数值恒带 `.0`、计数控阈值/形态也不同，
/// 故解析数字位重新按 JS 规则排版：-6 < k < 21（k=数量级指数）走平文，
/// 否则 `d.ddde±k`。fmtNum/pickResultDisplay/sN/record: 取数插值共用。
String jsNum(double v) {
  if (v.isNaN) return 'NaN';
  if (v.isInfinite) return v > 0 ? 'Infinity' : '-Infinity';
  if (v == 0) return '0'; // 含 -0.0（JS String(-0) === '0'）
  final sign = v < 0 ? '-' : '';
  final s = v.abs().toString();
  // Dart toString 形：平文（'35.2'/'0.001'/'100.0'）或计数控（'1e+21'/'1.5e-7'）。
  String digits;
  int p;
  final eIdx = s.indexOf('e');
  if (eIdx >= 0) {
    final mant = s.substring(0, eIdx);
    final expStr = s.substring(eIdx + 1);
    final expNeg = expStr.startsWith('-');
    final exp = int.parse(
      expNeg ? expStr.substring(1) : expStr.replaceFirst('+', ''),
    );
    final dot = mant.indexOf('.');
    if (dot >= 0) {
      digits = mant.substring(0, dot) + mant.substring(dot + 1);
      p = exp + dot;
    } else {
      digits = mant;
      p = exp + mant.length;
    }
  } else {
    final dot = s.indexOf('.');
    if (dot >= 0) {
      digits = s.substring(0, dot) + s.substring(dot + 1);
      p = dot;
    } else {
      digits = s;
      p = s.length;
    }
  }
  // 去前导零（平文小数形 '0.001' → digits '0001'），同步收缩 p。
  final firstNonZero = digits.indexOf(RegExp('[1-9]'));
  if (firstNonZero > 0) {
    digits = digits.substring(firstNonZero);
    p -= firstNonZero;
  }
  // 去尾零（平文整数值尾部 '.0' 排版零，JS 最短串无尾零；保最后一位）。
  while (digits.length > 1 && digits.endsWith('0')) {
    digits = digits.substring(0, digits.length - 1);
  }
  final k = p - 1;
  String text;
  if (k < -6 || k >= 21) {
    final mant = digits.length > 1
        ? '${digits[0]}.${digits.substring(1)}'
        : digits;
    text = '${mant}e${k >= 0 ? '+' : ''}$k';
  } else if (p <= 0) {
    text = '0.${'0' * (-p)}$digits';
  } else if (p >= digits.length) {
    text = '$digits${'0' * (p - digits.length)}';
  } else {
    text = '${digits.substring(0, p)}.${digits.substring(p)}';
  }
  return sign + text;
}

/// JS `value.toFixed(d)` 同形：对 double 的**精确二进制十进制展开**做 HALF_UP
/// （BigDecimal(v).setScale HALF_UP 同语义，android 第二参照）。
/// 注意 Dart `toStringAsFixed` 与 JS 语义不同，禁用。
String toFixed(double v, int digits) {
  if (v.isNaN) return 'NaN';
  if (v.isInfinite) return v > 0 ? 'Infinity' : '-Infinity';
  // 符号按 v < 0 判（-0.0 < 0 false → JS (-0).toFixed 无负号同形）。
  final negative = v < 0;
  final bd = ByteData(8)..setFloat64(0, v.abs(), Endian.big);
  final hi = bd.getUint32(0, Endian.big);
  final lo = bd.getUint32(4, Endian.big);
  final biased = (hi >> 20) & 0x7FF;
  final fracHi = hi & 0xFFFFF;
  // |v| = mantissa × 2^exp2（mantissa 为 53 位整数字，BigInt 精确展开）。
  BigInt mantissa;
  int exp2;
  if (biased == 0) {
    // 次正规数。
    mantissa = (BigInt.from(fracHi) << 32) | BigInt.from(lo);
    exp2 = -1074;
  } else {
    mantissa =
        ((BigInt.from(fracHi) | (BigInt.one << 20)) << 32) | BigInt.from(lo);
    exp2 = biased - 1075;
  }
  final BigInt num;
  final BigInt den; // |v| = num / den
  if (exp2 >= 0) {
    num = mantissa << exp2;
    den = BigInt.one;
  } else {
    num = mantissa;
    den = BigInt.one << (-exp2);
  }
  final scaled = num * BigInt.from(10).pow(digits);
  var q = scaled ~/ den;
  final r = scaled.remainder(den);
  if (r * BigInt.two >= den) q += BigInt.one; // 精确 .5 → HALF_UP 进位
  var s = q.toString();
  final String out;
  if (digits == 0) {
    out = s;
  } else {
    while (s.length <= digits) {
      s = '0$s';
    }
    out =
        '${s.substring(0, s.length - digits)}.${s.substring(s.length - digits)}';
  }
  return negative ? '-$out' : out;
}

/// 关键字 → 单位推断表（按顺序首匹配）。无匹配返回空串。
final List<(RegExp, String)> _unitRules = [
  // 强度/力/应力 → MPa。注意：不含「模数/模量」——细度模数无单位，单独留空。
  (RegExp('强度|力|应力|抗拔|承载'), 'MPa'),
  (RegExp('含[水泥气]|含泥|含粉|含量|率|偏差|损失|饱和|吸附'), '%'),
  (RegExp('凝结时间|时间'), 'min'),
  (RegExp('密度|容重'), 'kg/m³'),
  (RegExp('尺寸|直径|长度|厚度|间距|宽度|粒径'), 'mm'),
  (RegExp('质量|重量'), 'kg'),
  (RegExp('温度'), '℃'),
];

/// 关键字 → 数值区间推断表（用于无真技术要求时的 mock 值）。
final List<(RegExp, double, double)> _rangeRules = [
  (RegExp('屈服|抗拉|抗拔'), 400.0, 550.0), // 钢筋类 MPa
  (RegExp('抗压强度'), 25.0, 50.0), // 混凝土/水泥 MPa
  (RegExp('抗折|抗拉强度'), 4.0, 8.0),
  (RegExp('凝结时间'), 90.0, 300.0),
  (RegExp('含泥|含粉|石粉|泥块'), 0.2, 2.8),
  (RegExp('亚甲蓝'), 0.4, 1.3), // MB 值，GB/T 14684 以 1.4 为界
  (RegExp('针片状|贝壳|云母|轻物质|有机物|硫化物|硫酸盐'), 0.3, 6.0),
  (RegExp('压碎'), 8.0, 22.0),
  (RegExp('坚固性|质量损失'), 2.0, 8.0),
  (RegExp('空隙率'), 38.0, 44.0),
  (RegExp('吸水率'), 0.5, 3.0),
  (RegExp('含水|含气'), 0.2, 4.0),
  (RegExp('细度模数'), 2.3, 3.0),
  (RegExp('密度|容重'), 2300.0, 2500.0),
];

const (double, double) _defaultRange = (1.0, 100.0);

/// 百分比类参数在「无技术要求 + 无关键字命中」时的兜底区间。
/// canonical 注记：原来一律落 1..100 出现「泥块含量 61.4%」这类物理上不可能的
/// 演示值，收窄到 0.5..8 至少量级可信；只是演示数据兜底，不是判定依据，
/// 真限值应补进技术要求，mockResult 会优先用它。
const (double, double) _percentFallbackRange = (0.5, 8.0);

/// 未知 code（参数名查不到）的固定 fallback。
const MockResult _unknownResult = MockResult('—', '', '合格');

/// 报告里「技术要求」分类列的顺序（GB/T 14684 / GB/T 14685 等砂石标准通用）。
const List<String> requirementGrades = ['Ⅰ类', 'Ⅱ类', 'Ⅲ类'];

String inferUnit(String name) {
  for (final (re, unit) in _unitRules) {
    if (re.hasMatch(name)) return unit;
  }
  return '';
}

/// 取该参数的真技术要求文案（「≥ 32.5」形），无则 jz 兜底「符合相应标准要求」。
TechReq? _findFirst(bool Function(TechReq) test) {
  for (final t in _techReqs) {
    if (test(t)) return t;
  }
  return null;
}

/// 取该参数的真技术要求文案（「≥ 32.5」形），无则 jz 兜底「符合相应标准要求」。
RequirementFor requirementForImpl(String parameterCode) {
  final req = _findFirst((t) => t.inspectionParameterCode == parameterCode);
  if (req != null &&
      req.comparison != null &&
      req.comparison!.isNotEmpty &&
      (req.minValue != null || req.maxValue != null)) {
    final v = req.minValue ?? req.maxValue ?? 0.0;
    return RequirementFor('${req.comparison} ${jsNum(v)}', req);
  }
  return const RequirementFor('符合相应标准要求');
}

/// 把一条技术要求渲染成「≤ 3.0」这类文案；无可比较值 → null。
String? _formatReq(TechReq? req) {
  if (req == null || req.comparison == null || req.comparison!.isEmpty) {
    return null;
  }
  final v = req.minValue ?? req.maxValue;
  if (v == null) return null;
  return '${req.comparison} ${jsNum(v)}';
}

/// 按等级取技术要求文案，供「技术要求」Ⅰ类/Ⅱ类/Ⅲ类 三列使用。
/// 某等级查不到 → 空串（模板兜底成「—」），不拿别的等级顶替。
List<String> requirementsByGradeImpl(String parameterCode) => requirementGrades
    .map(
      (g) => _formatReq(
        _findFirst(
          (t) => t.inspectionParameterCode == parameterCode && t.grade == g,
        ),
      ),
    )
    .map((s) => s ?? '')
    .toList();

/// 按「级配区 × 筛孔」唯一定位技术要求（GB/T 14684-2022 表 3 二维限值表专用）。
/// 返回 minValue~maxValue 渲染串（如 '0~10'）；无匹配 → null（模板兜底 '—'）。
String? requirementByZoneAndSieveImpl(
  String parameterCode,
  String grade,
  String sieve,
) {
  final req = _findFirst(
    (t) =>
        t.inspectionParameterCode == parameterCode &&
        t.grade == grade &&
        t.sieve == sieve,
  );
  final min = req?.minValue;
  final max = req?.maxValue;
  if (min != null && max != null) return '${jsNum(min)}~${jsNum(max)}';
  return null;
}

(double, double) _inferRange(String name) {
  for (final (re, min, max) in _rangeRules) {
    if (re.hasMatch(name)) return (min, max);
  }
  // 单位是 % 却没命中任何关键字 → 用百分比兜底，别落到 1..100。
  if (inferUnit(name) == '%') return _percentFallbackRange;
  return _defaultRange;
}

int _decimals(double min, double max) {
  final span = max - min;
  if (span < 10) return 2;
  if (span < 100) return 1;
  return 0;
}

/// 按 parameterCode 生成确定性 mock 结果（canonical mockResult 位级同构；
/// TS 的 requirement 形参弃——其本就 void 不影响数值）。
///
/// - 未知 code（参数表查不到）→ 固定 fallback `('—', '', '合格')`
/// - 有真技术要求：≥ min → [min, min(推断上沿, min+50))；
///   ≤ max → [max-窗口, max]，窗口=min(50, max/2)
/// - 无真技术要求：按参数名关键字推断区间，哈希均匀取值
MockResult mockResult(String parameterCode) {
  final name = _nameByCode[parameterCode];
  if (name == null) return _unknownResult;

  final req = requirementForImpl(parameterCode).req;
  final dw = inferUnit(name);
  final frac = (stableHash(parameterCode) % 1000) / 1000.0;

  double value;
  double rangeMin;
  double rangeMax;
  if (req?.minValue != null && req!.comparison == '≥') {
    // [min, upper)：upper 取推断区间上沿（如抗压强度 50）或 min+50 的较小者，
    // 保证 mock 既合规又不超出该参数的常识范围。
    final inferred = _inferRange(name);
    rangeMin = req.minValue!;
    rangeMax = inferred.$2 < req.minValue! + 50.0
        ? inferred.$2
        : req.minValue! + 50.0;
    if (rangeMax <= rangeMin) rangeMax = rangeMin + 1.0;
    value = rangeMin + frac * (rangeMax - rangeMin);
  } else if (req?.maxValue != null && req!.comparison == '≤') {
    // [max-窗口, max]：窗口=min(50, max/2)，避免越过上限。
    rangeMax = req.maxValue!;
    final window = 50.0 < req.maxValue! / 2 ? 50.0 : req.maxValue! / 2;
    value = rangeMax - frac * window;
    rangeMin = rangeMax - window;
  } else {
    final r = _inferRange(name);
    rangeMin = r.$1;
    rangeMax = r.$2;
    value = r.$1 + frac * (r.$2 - r.$1);
  }

  final d = _decimals(rangeMin, rangeMax);
  return MockResult(toFixed(value, d), dw, '合格');
}

/// 状态装载面（react initReportTemplateSeed / android ReportTemplateSeed
/// 同位收口）：幂等可重复调用刷新。
class ReportTemplateSeed {
  ReportTemplateSeed._();

  /// 装载参数字典 + 技术要求缓存（幂等，可重复调用刷新）。
  /// 生产路径 parameters pageSize 200 全量 + technicalRequirements 全量装载
  /// （截断禁——brief 钉面），由 Task 11 调用侧组装 SDK 取数。
  static void init({
    required List<TemplateParameter> parameters,
    required List<TechReq> techReqs,
  }) {
    _parameters = List.unmodifiable(parameters);
    _techReqs = List.unmodifiable(techReqs);
    _nameByCode = {for (final p in parameters) p.code: p.name};
  }

  /// 已装载的参数字典（reportTemplateData 组装 PARAM_NAME 复用）。
  static List<TemplateParameter> parametersList() => _parameters;

  /// 参数 code → 参数名（PARAM_NAME IP→name 反查共用单源）。
  static String? parameterName(String code) => _nameByCode[code];

  /// 技术要求文案（「≥ 32.5」形；无真要求 → 「符合相应标准要求」）。
  static RequirementFor requirementFor(String parameterCode) =>
      requirementForImpl(parameterCode);

  /// 技术要求分类列（Ⅰ类/Ⅱ类/Ⅲ类）文案三列。
  static List<String> requirementsByGrade(String parameterCode) =>
      requirementsByGradeImpl(parameterCode);

  /// 「级配区 × 筛孔」二维限值（GB/T 14684-2022 表 3 专用）。
  static String? requirementByZoneAndSieve(
    String parameterCode,
    String grade,
    String sieve,
  ) => requirementByZoneAndSieveImpl(parameterCode, grade, sieve);
}
