//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lab_management_system_flutter/generated/rules_api/model/inspection_parameter_source_type.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'update_inspection_parameter_request.g.dart';

/// 更新检测参数请求（仅传字段更新；code 主键不可改）
///
/// Properties:
/// * [name]
/// * [unit]
/// * [sourceType]
/// * [sortOrder]
@BuiltValue()
abstract class UpdateInspectionParameterRequest
    implements
        Built<
          UpdateInspectionParameterRequest,
          UpdateInspectionParameterRequestBuilder
        > {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'unit')
  String? get unit;

  @BuiltValueField(wireName: r'sourceType')
  InspectionParameterSourceType? get sourceType;
  // enum sourceTypeEnum {  official,  custom,  };

  @BuiltValueField(wireName: r'sortOrder')
  int? get sortOrder;

  UpdateInspectionParameterRequest._();

  factory UpdateInspectionParameterRequest([
    void updates(UpdateInspectionParameterRequestBuilder b),
  ]) = _$UpdateInspectionParameterRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UpdateInspectionParameterRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UpdateInspectionParameterRequest> get serializer =>
      _$UpdateInspectionParameterRequestSerializer();
}

class _$UpdateInspectionParameterRequestSerializer
    implements PrimitiveSerializer<UpdateInspectionParameterRequest> {
  @override
  final Iterable<Type> types = const [
    UpdateInspectionParameterRequest,
    _$UpdateInspectionParameterRequest,
  ];

  @override
  final String wireName = r'UpdateInspectionParameterRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UpdateInspectionParameterRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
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
    if (object.sourceType != null) {
      yield r'sourceType';
      yield serializers.serialize(
        object.sourceType,
        specifiedType: const FullType(InspectionParameterSourceType),
      );
    }
    if (object.sortOrder != null) {
      yield r'sortOrder';
      yield serializers.serialize(
        object.sortOrder,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    UpdateInspectionParameterRequest object, {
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
    required UpdateInspectionParameterRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'unit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.unit = valueDes;
          break;
        case r'sourceType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(
              InspectionParameterSourceType,
            ),
          ) as InspectionParameterSourceType?;
          if (valueDes == null) continue;
          result.sourceType = valueDes;
          break;
        case r'sortOrder':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.sortOrder = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UpdateInspectionParameterRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UpdateInspectionParameterRequestBuilder();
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
