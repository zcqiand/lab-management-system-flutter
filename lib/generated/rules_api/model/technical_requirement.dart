//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lab_management_system_flutter/generated/rules_api/model/requirement_judgment_mode.dart';
import 'package:lab_management_system_flutter/generated/rules_api/model/requirement_comparison.dart';
import 'package:lab_management_system_flutter/generated/rules_api/model/requirement_verification_status.dart';
import 'package:lab_management_system_flutter/generated/rules_api/model/requirement_value_type.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'technical_requirement.g.dart';

/// 技术要求（检测对象×参数×判定标准三元组的限值定义，复合主键）
///
/// Properties:
/// * [inspectionObjectCode] - 检测对象 code（复合主键之一）
/// * [inspectionParameterCode] - 检测参数 code（复合主键之一）
/// * [judgmentStandardCode] - 判定依据标准 code（复合主键之一）
/// * [conditions] - 适用条件（条件表达式，命中才适用本要求）
/// * [valueType] - 值类型
/// * [minValue] - 限值下界（numeric/range 用；小数精度见 DB 列定义）
/// * [maxValue] - 限值上界（numeric/range 用）
/// * [targetValue] - 目标值（string 型要求的目标文案）
/// * [expression] - 求值表达式（formula 型）
/// * [unit] - 计量单位
/// * [unitI18n] - 计量单位五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；可空=未灌译文回落基列）
/// * [comparison] - 判定比较符
/// * [judgmentMode] - 判定模式
/// * [verificationStatus] - 核验状态
/// * [clause] - 标准原文条款号（溯源）
/// * [clauseI18n] - 条款号五语孪生（refdata-i18n ①）
/// * [sourcePage] - 标准原文出处页码（溯源）
/// * [sourceHash] - 来源语料哈希（导入版本比对）
/// * [brand] - 适用品牌（逻辑引用 M04 品牌码表；空=不限）
/// * [model] - 适用型号（逻辑引用 M04 型号码表；空=不限）
/// * [grade] - 适用等级（逻辑引用 M04 等级码表；空=不限）
/// * [spec] - 适用规格（逻辑引用 M04 规格码表；空=不限）
/// * [sieve] - 筛孔/筛径等附加维度（如砂筛析）
/// * [remark] - 备注
/// * [remarkI18n] - 备注五语孪生（refdata-i18n ①）
/// * [sortOrder] - 排序号
/// * [createdAt] - 创建时间
/// * [updatedAt] - 更新时间
@BuiltValue()
abstract class TechnicalRequirement
    implements Built<TechnicalRequirement, TechnicalRequirementBuilder> {
  /// 检测对象 code（复合主键之一）
  @BuiltValueField(wireName: r'inspectionObjectCode')
  String get inspectionObjectCode;

  /// 检测参数 code（复合主键之一）
  @BuiltValueField(wireName: r'inspectionParameterCode')
  String get inspectionParameterCode;

  /// 判定依据标准 code（复合主键之一）
  @BuiltValueField(wireName: r'judgmentStandardCode')
  String get judgmentStandardCode;

  /// 适用条件（条件表达式，命中才适用本要求）
  @BuiltValueField(wireName: r'conditions')
  String? get conditions;

  /// 值类型
  @BuiltValueField(wireName: r'valueType')
  RequirementValueType get valueType;
  // enum valueTypeEnum {  numeric,  string,  range,  formula,  manual,  };

  /// 限值下界（numeric/range 用；小数精度见 DB 列定义）
  @BuiltValueField(wireName: r'minValue')
  num? get minValue;

  /// 限值上界（numeric/range 用）
  @BuiltValueField(wireName: r'maxValue')
  num? get maxValue;

  /// 目标值（string 型要求的目标文案）
  @BuiltValueField(wireName: r'targetValue')
  String? get targetValue;

  /// 求值表达式（formula 型）
  @BuiltValueField(wireName: r'expression')
  String? get expression;

  /// 计量单位
  @BuiltValueField(wireName: r'unit')
  String? get unit;

  /// 计量单位五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；可空=未灌译文回落基列）
  @BuiltValueField(wireName: r'unitI18n')
  BuiltMap<String, String>? get unitI18n;

  /// 判定比较符
  @BuiltValueField(wireName: r'comparison')
  RequirementComparison get comparison;
  // enum comparisonEnum {  ≥,  ≤,  =,  range,  eq,  };

  /// 判定模式
  @BuiltValueField(wireName: r'judgmentMode')
  RequirementJudgmentMode get judgmentMode;
  // enum judgmentModeEnum {  automatic,  manual,  };

  /// 核验状态
  @BuiltValueField(wireName: r'verificationStatus')
  RequirementVerificationStatus get verificationStatus;
  // enum verificationStatusEnum {  draft,  reviewed,  verified,  rejected,  };

  /// 标准原文条款号（溯源）
  @BuiltValueField(wireName: r'clause')
  String? get clause;

  /// 条款号五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'clauseI18n')
  BuiltMap<String, String>? get clauseI18n;

  /// 标准原文出处页码（溯源）
  @BuiltValueField(wireName: r'sourcePage')
  int? get sourcePage;

  /// 来源语料哈希（导入版本比对）
  @BuiltValueField(wireName: r'sourceHash')
  String? get sourceHash;

  /// 适用品牌（逻辑引用 M04 品牌码表；空=不限）
  @BuiltValueField(wireName: r'brand')
  String? get brand;

  /// 适用型号（逻辑引用 M04 型号码表；空=不限）
  @BuiltValueField(wireName: r'model')
  String? get model;

  /// 适用等级（逻辑引用 M04 等级码表；空=不限）
  @BuiltValueField(wireName: r'grade')
  String? get grade;

  /// 适用规格（逻辑引用 M04 规格码表；空=不限）
  @BuiltValueField(wireName: r'spec')
  String? get spec;

  /// 筛孔/筛径等附加维度（如砂筛析）
  @BuiltValueField(wireName: r'sieve')
  String? get sieve;

  /// 备注
  @BuiltValueField(wireName: r'remark')
  String? get remark;

  /// 备注五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'remarkI18n')
  BuiltMap<String, String>? get remarkI18n;

  /// 排序号
  @BuiltValueField(wireName: r'sortOrder')
  int get sortOrder;

  /// 创建时间
  @BuiltValueField(wireName: r'createdAt')
  String get createdAt;

  /// 更新时间
  @BuiltValueField(wireName: r'updatedAt')
  String get updatedAt;

  TechnicalRequirement._();

  factory TechnicalRequirement([void updates(TechnicalRequirementBuilder b)]) =
      _$TechnicalRequirement;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TechnicalRequirementBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TechnicalRequirement> get serializer =>
      _$TechnicalRequirementSerializer();
}

class _$TechnicalRequirementSerializer
    implements PrimitiveSerializer<TechnicalRequirement> {
  @override
  final Iterable<Type> types = const [
    TechnicalRequirement,
    _$TechnicalRequirement,
  ];

  @override
  final String wireName = r'TechnicalRequirement';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TechnicalRequirement object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'inspectionObjectCode';
    yield serializers.serialize(
      object.inspectionObjectCode,
      specifiedType: const FullType(String),
    );
    yield r'inspectionParameterCode';
    yield serializers.serialize(
      object.inspectionParameterCode,
      specifiedType: const FullType(String),
    );
    yield r'judgmentStandardCode';
    yield serializers.serialize(
      object.judgmentStandardCode,
      specifiedType: const FullType(String),
    );
    if (object.conditions != null) {
      yield r'conditions';
      yield serializers.serialize(
        object.conditions,
        specifiedType: const FullType(String),
      );
    }
    yield r'valueType';
    yield serializers.serialize(
      object.valueType,
      specifiedType: const FullType(RequirementValueType),
    );
    if (object.minValue != null) {
      yield r'minValue';
      yield serializers.serialize(
        object.minValue,
        specifiedType: const FullType(num),
      );
    }
    if (object.maxValue != null) {
      yield r'maxValue';
      yield serializers.serialize(
        object.maxValue,
        specifiedType: const FullType(num),
      );
    }
    if (object.targetValue != null) {
      yield r'targetValue';
      yield serializers.serialize(
        object.targetValue,
        specifiedType: const FullType(String),
      );
    }
    if (object.expression != null) {
      yield r'expression';
      yield serializers.serialize(
        object.expression,
        specifiedType: const FullType(String),
      );
    }
    if (object.unit != null) {
      yield r'unit';
      yield serializers.serialize(
        object.unit,
        specifiedType: const FullType(String),
      );
    }
    if (object.unitI18n != null) {
      yield r'unitI18n';
      yield serializers.serialize(
        object.unitI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    yield r'comparison';
    yield serializers.serialize(
      object.comparison,
      specifiedType: const FullType(RequirementComparison),
    );
    yield r'judgmentMode';
    yield serializers.serialize(
      object.judgmentMode,
      specifiedType: const FullType(RequirementJudgmentMode),
    );
    yield r'verificationStatus';
    yield serializers.serialize(
      object.verificationStatus,
      specifiedType: const FullType(RequirementVerificationStatus),
    );
    if (object.clause != null) {
      yield r'clause';
      yield serializers.serialize(
        object.clause,
        specifiedType: const FullType(String),
      );
    }
    if (object.clauseI18n != null) {
      yield r'clauseI18n';
      yield serializers.serialize(
        object.clauseI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.sourcePage != null) {
      yield r'sourcePage';
      yield serializers.serialize(
        object.sourcePage,
        specifiedType: const FullType(int),
      );
    }
    if (object.sourceHash != null) {
      yield r'sourceHash';
      yield serializers.serialize(
        object.sourceHash,
        specifiedType: const FullType(String),
      );
    }
    if (object.brand != null) {
      yield r'brand';
      yield serializers.serialize(
        object.brand,
        specifiedType: const FullType(String),
      );
    }
    if (object.model != null) {
      yield r'model';
      yield serializers.serialize(
        object.model,
        specifiedType: const FullType(String),
      );
    }
    if (object.grade != null) {
      yield r'grade';
      yield serializers.serialize(
        object.grade,
        specifiedType: const FullType(String),
      );
    }
    if (object.spec != null) {
      yield r'spec';
      yield serializers.serialize(
        object.spec,
        specifiedType: const FullType(String),
      );
    }
    if (object.sieve != null) {
      yield r'sieve';
      yield serializers.serialize(
        object.sieve,
        specifiedType: const FullType(String),
      );
    }
    if (object.remark != null) {
      yield r'remark';
      yield serializers.serialize(
        object.remark,
        specifiedType: const FullType(String),
      );
    }
    if (object.remarkI18n != null) {
      yield r'remarkI18n';
      yield serializers.serialize(
        object.remarkI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    yield r'sortOrder';
    yield serializers.serialize(
      object.sortOrder,
      specifiedType: const FullType(int),
    );
    yield r'createdAt';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(String),
    );
    yield r'updatedAt';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TechnicalRequirement object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(
      serializers,
      object,
      specifiedType: specifiedType,
    ).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TechnicalRequirementBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'inspectionObjectCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.inspectionObjectCode = valueDes;
          break;
        case r'inspectionParameterCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.inspectionParameterCode = valueDes;
          break;
        case r'judgmentStandardCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.judgmentStandardCode = valueDes;
          break;
        case r'conditions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.conditions = valueDes;
          break;
        case r'valueType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RequirementValueType),
          ) as RequirementValueType;
          result.valueType = valueDes;
          break;
        case r'minValue':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.minValue = valueDes;
          break;
        case r'maxValue':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.maxValue = valueDes;
          break;
        case r'targetValue':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.targetValue = valueDes;
          break;
        case r'expression':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.expression = valueDes;
          break;
        case r'unit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.unit = valueDes;
          break;
        case r'unitI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.unitI18n.replace(valueDes);
          break;
        case r'comparison':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RequirementComparison),
          ) as RequirementComparison;
          result.comparison = valueDes;
          break;
        case r'judgmentMode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RequirementJudgmentMode),
          ) as RequirementJudgmentMode;
          result.judgmentMode = valueDes;
          break;
        case r'verificationStatus':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RequirementVerificationStatus),
          ) as RequirementVerificationStatus;
          result.verificationStatus = valueDes;
          break;
        case r'clause':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.clause = valueDes;
          break;
        case r'clauseI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.clauseI18n.replace(valueDes);
          break;
        case r'sourcePage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.sourcePage = valueDes;
          break;
        case r'sourceHash':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sourceHash = valueDes;
          break;
        case r'brand':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.brand = valueDes;
          break;
        case r'model':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.model = valueDes;
          break;
        case r'grade':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.grade = valueDes;
          break;
        case r'spec':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.spec = valueDes;
          break;
        case r'sieve':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sieve = valueDes;
          break;
        case r'remark':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.remark = valueDes;
          break;
        case r'remarkI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.remarkI18n.replace(valueDes);
          break;
        case r'sortOrder':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.sortOrder = valueDes;
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.createdAt = valueDes;
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.updatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TechnicalRequirement deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TechnicalRequirementBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}
