//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lab_management_system_flutter/generated/rules_api/model/calculation_algorithm_type.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'calculation_method.g.dart';

/// 检测对象 × 检测参数的计算方法（复合主键 inspectionObjectCode + inspectionParameterCode）
///
/// Properties:
/// * [inspectionObjectCode] - 检测对象 code（复合主键之一）
/// * [inspectionParameterCode] - 检测参数 code（复合主键之一）
/// * [testingStandardCode] - 检测依据标准 code（选行键之一，可空）
/// * [algorithmType] - 算法类型
/// * [formula] - 公式表达式（algorithmType=formula 时使用）
/// * [conditions] - 适用条件（判定该计算方法是否命中的守卫表达式）
/// * [roundingRule] - 修约规则（展示/判定前的数值修约口径）
/// * [roundingRuleI18n] - 修约规则五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；可空=未灌译文回落基列）
/// * [remark] - 备注
/// * [remarkI18n] - 备注五语孪生（refdata-i18n ①）
/// * [sortOrder] - 排序号
/// * [createdAt] - 创建时间
/// * [updatedAt] - 更新时间
@BuiltValue()
abstract class CalculationMethod
    implements Built<CalculationMethod, CalculationMethodBuilder> {
  /// 检测对象 code（复合主键之一）
  @BuiltValueField(wireName: r'inspectionObjectCode')
  String get inspectionObjectCode;

  /// 检测参数 code（复合主键之一）
  @BuiltValueField(wireName: r'inspectionParameterCode')
  String get inspectionParameterCode;

  /// 检测依据标准 code（选行键之一，可空）
  @BuiltValueField(wireName: r'testingStandardCode')
  String? get testingStandardCode;

  /// 算法类型
  @BuiltValueField(wireName: r'algorithmType')
  CalculationAlgorithmType get algorithmType;
  // enum algorithmTypeEnum {  simple_avg,  compressive_strength,  flexural_strength,  steel_tensile,  formula,  manual,  auto_calc_ratio,  };

  /// 公式表达式（algorithmType=formula 时使用）
  @BuiltValueField(wireName: r'formula')
  String? get formula;

  /// 适用条件（判定该计算方法是否命中的守卫表达式）
  @BuiltValueField(wireName: r'conditions')
  String? get conditions;

  /// 修约规则（展示/判定前的数值修约口径）
  @BuiltValueField(wireName: r'roundingRule')
  String? get roundingRule;

  /// 修约规则五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；可空=未灌译文回落基列）
  @BuiltValueField(wireName: r'roundingRuleI18n')
  BuiltMap<String, String>? get roundingRuleI18n;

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

  CalculationMethod._();

  factory CalculationMethod([void updates(CalculationMethodBuilder b)]) =
      _$CalculationMethod;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CalculationMethodBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CalculationMethod> get serializer =>
      _$CalculationMethodSerializer();
}

class _$CalculationMethodSerializer
    implements PrimitiveSerializer<CalculationMethod> {
  @override
  final Iterable<Type> types = const [CalculationMethod, _$CalculationMethod];

  @override
  final String wireName = r'CalculationMethod';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CalculationMethod object, {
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
    if (object.testingStandardCode != null) {
      yield r'testingStandardCode';
      yield serializers.serialize(
        object.testingStandardCode,
        specifiedType: const FullType(String),
      );
    }
    yield r'algorithmType';
    yield serializers.serialize(
      object.algorithmType,
      specifiedType: const FullType(CalculationAlgorithmType),
    );
    if (object.formula != null) {
      yield r'formula';
      yield serializers.serialize(
        object.formula,
        specifiedType: const FullType(String),
      );
    }
    if (object.conditions != null) {
      yield r'conditions';
      yield serializers.serialize(
        object.conditions,
        specifiedType: const FullType(String),
      );
    }
    if (object.roundingRule != null) {
      yield r'roundingRule';
      yield serializers.serialize(
        object.roundingRule,
        specifiedType: const FullType(String),
      );
    }
    if (object.roundingRuleI18n != null) {
      yield r'roundingRuleI18n';
      yield serializers.serialize(
        object.roundingRuleI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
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
    CalculationMethod object, {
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
    required CalculationMethodBuilder result,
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
        case r'testingStandardCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.testingStandardCode = valueDes;
          break;
        case r'algorithmType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CalculationAlgorithmType),
          ) as CalculationAlgorithmType;
          result.algorithmType = valueDes;
          break;
        case r'formula':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.formula = valueDes;
          break;
        case r'conditions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.conditions = valueDes;
          break;
        case r'roundingRule':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.roundingRule = valueDes;
          break;
        case r'roundingRuleI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.roundingRuleI18n.replace(valueDes);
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
  CalculationMethod deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CalculationMethodBuilder();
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
