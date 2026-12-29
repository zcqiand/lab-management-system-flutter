//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lab_management_system_flutter/generated/rules_api/model/inspection_parameter_source_type.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'inspection_parameter.g.dart';

/// 检测参数（最小检测粒度，计算方法/技术要求/检测记录的挂靠点）
///
/// Properties:
/// * [code] - 参数 code（主键）
/// * [name] - 参数名称
/// * [nameI18n] - 参数名称五语孪生（refdata-i18n ①）
/// * [unit] - 计量单位
/// * [unitI18n] - 计量单位五语孪生（refdata-i18n ①）
/// * [sourceType] - 来源类型（官方/自建）
/// * [sortOrder] - 排序号
/// * [createdAt] - 创建时间
/// * [updatedAt] - 更新时间
@BuiltValue()
abstract class InspectionParameter
    implements Built<InspectionParameter, InspectionParameterBuilder> {
  /// 参数 code（主键）
  @BuiltValueField(wireName: r'code')
  String get code;

  /// 参数名称
  @BuiltValueField(wireName: r'name')
  String get name;

  /// 参数名称五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'nameI18n')
  BuiltMap<String, String>? get nameI18n;

  /// 计量单位
  @BuiltValueField(wireName: r'unit')
  String? get unit;

  /// 计量单位五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'unitI18n')
  BuiltMap<String, String>? get unitI18n;

  /// 来源类型（官方/自建）
  @BuiltValueField(wireName: r'sourceType')
  InspectionParameterSourceType get sourceType;
  // enum sourceTypeEnum {  official,  custom,  };

  /// 排序号
  @BuiltValueField(wireName: r'sortOrder')
  int get sortOrder;

  /// 创建时间
  @BuiltValueField(wireName: r'createdAt')
  String get createdAt;

  /// 更新时间
  @BuiltValueField(wireName: r'updatedAt')
  String get updatedAt;

  InspectionParameter._();

  factory InspectionParameter([void updates(InspectionParameterBuilder b)]) =
      _$InspectionParameter;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InspectionParameterBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InspectionParameter> get serializer =>
      _$InspectionParameterSerializer();
}

class _$InspectionParameterSerializer
    implements PrimitiveSerializer<InspectionParameter> {
  @override
  final Iterable<Type> types = const [
    InspectionParameter,
    _$InspectionParameter,
  ];

  @override
  final String wireName = r'InspectionParameter';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InspectionParameter object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.nameI18n != null) {
      yield r'nameI18n';
      yield serializers.serialize(
        object.nameI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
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
    yield r'sourceType';
    yield serializers.serialize(
      object.sourceType,
      specifiedType: const FullType(InspectionParameterSourceType),
    );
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
    InspectionParameter object, {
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
    required InspectionParameterBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'nameI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.nameI18n.replace(valueDes);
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
        case r'sourceType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(InspectionParameterSourceType),
          ) as InspectionParameterSourceType;
          result.sourceType = valueDes;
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
  InspectionParameter deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InspectionParameterBuilder();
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
