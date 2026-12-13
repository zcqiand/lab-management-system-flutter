//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'param_interface_link.g.dart';

/// 参数↔界面关联行（可选挂报告名称与检测依据）
///
/// Properties:
/// * [inspectionParameterCode] - 检测参数 code
/// * [paramInterfaceCode] - 参数界面 code
/// * [reportNameCode] - 关联报告名称 code（可空）
/// * [inspectionStandardCode] - 绑定的检测依据 code，可空=不限依据。
@BuiltValue()
abstract class ParamInterfaceLink
    implements Built<ParamInterfaceLink, ParamInterfaceLinkBuilder> {
  /// 检测参数 code
  @BuiltValueField(wireName: r'inspectionParameterCode')
  String get inspectionParameterCode;

  /// 参数界面 code
  @BuiltValueField(wireName: r'paramInterfaceCode')
  String get paramInterfaceCode;

  /// 关联报告名称 code（可空）
  @BuiltValueField(wireName: r'reportNameCode')
  String? get reportNameCode;

  /// 绑定的检测依据 code，可空=不限依据。
  @BuiltValueField(wireName: r'inspectionStandardCode')
  String? get inspectionStandardCode;

  ParamInterfaceLink._();

  factory ParamInterfaceLink([void updates(ParamInterfaceLinkBuilder b)]) =
      _$ParamInterfaceLink;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ParamInterfaceLinkBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ParamInterfaceLink> get serializer =>
      _$ParamInterfaceLinkSerializer();
}

class _$ParamInterfaceLinkSerializer
    implements PrimitiveSerializer<ParamInterfaceLink> {
  @override
  final Iterable<Type> types = const [ParamInterfaceLink, _$ParamInterfaceLink];

  @override
  final String wireName = r'ParamInterfaceLink';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ParamInterfaceLink object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'inspectionParameterCode';
    yield serializers.serialize(
      object.inspectionParameterCode,
      specifiedType: const FullType(String),
    );
    yield r'paramInterfaceCode';
    yield serializers.serialize(
      object.paramInterfaceCode,
      specifiedType: const FullType(String),
    );
    if (object.reportNameCode != null) {
      yield r'reportNameCode';
      yield serializers.serialize(
        object.reportNameCode,
        specifiedType: const FullType(String),
      );
    }
    if (object.inspectionStandardCode != null) {
      yield r'inspectionStandardCode';
      yield serializers.serialize(
        object.inspectionStandardCode,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ParamInterfaceLink object, {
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
    required ParamInterfaceLinkBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'inspectionParameterCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.inspectionParameterCode = valueDes;
          break;
        case r'paramInterfaceCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.paramInterfaceCode = valueDes;
          break;
        case r'reportNameCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reportNameCode = valueDes;
          break;
        case r'inspectionStandardCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.inspectionStandardCode = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ParamInterfaceLink deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ParamInterfaceLinkBuilder();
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
