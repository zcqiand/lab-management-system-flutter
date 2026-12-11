//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'print_unauthorized_error.g.dart';

/// Bearer 缺失/无效/不可解析（resource server entry point；401 锁形）。
///
/// Properties:
/// * [code]
/// * [message]
@BuiltValue()
abstract class PrintUnauthorizedError
    implements Built<PrintUnauthorizedError, PrintUnauthorizedErrorBuilder> {
  @BuiltValueField(wireName: r'code')
  PrintUnauthorizedErrorCodeEnum get code;
  // enum codeEnum {  UNAUTHORIZED,  };

  @BuiltValueField(wireName: r'message')
  String get message;

  PrintUnauthorizedError._();

  factory PrintUnauthorizedError([
    void updates(PrintUnauthorizedErrorBuilder b),
  ]) = _$PrintUnauthorizedError;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PrintUnauthorizedErrorBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PrintUnauthorizedError> get serializer =>
      _$PrintUnauthorizedErrorSerializer();
}

class _$PrintUnauthorizedErrorSerializer
    implements PrimitiveSerializer<PrintUnauthorizedError> {
  @override
  final Iterable<Type> types = const [
    PrintUnauthorizedError,
    _$PrintUnauthorizedError,
  ];

  @override
  final String wireName = r'PrintUnauthorizedError';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PrintUnauthorizedError object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(PrintUnauthorizedErrorCodeEnum),
    );
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PrintUnauthorizedError object, {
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
    required PrintUnauthorizedErrorBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PrintUnauthorizedErrorCodeEnum),
          ) as PrintUnauthorizedErrorCodeEnum;
          result.code = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PrintUnauthorizedError deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PrintUnauthorizedErrorBuilder();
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

class PrintUnauthorizedErrorCodeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'UNAUTHORIZED')
  static const PrintUnauthorizedErrorCodeEnum UNAUTHORIZED =
      _$printUnauthorizedErrorCodeEnum_UNAUTHORIZED;

  static Serializer<PrintUnauthorizedErrorCodeEnum> get serializer =>
      _$printUnauthorizedErrorCodeEnumSerializer;

  const PrintUnauthorizedErrorCodeEnum._(String name) : super(name);

  static BuiltSet<PrintUnauthorizedErrorCodeEnum> get values =>
      _$printUnauthorizedErrorCodeEnumValues;
  static PrintUnauthorizedErrorCodeEnum valueOf(String name) =>
      _$printUnauthorizedErrorCodeEnumValueOf(name);
}
