//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'print_forbidden_error.g.dart';

/// token 有效但缺 tenant_id claim（requireTenant 短路；403 锁形）。
///
/// Properties:
/// * [code]
/// * [message]
@BuiltValue()
abstract class PrintForbiddenError
    implements Built<PrintForbiddenError, PrintForbiddenErrorBuilder> {
  @BuiltValueField(wireName: r'code')
  PrintForbiddenErrorCodeEnum get code;
  // enum codeEnum {  FORBIDDEN,  };

  @BuiltValueField(wireName: r'message')
  String get message;

  PrintForbiddenError._();

  factory PrintForbiddenError([void updates(PrintForbiddenErrorBuilder b)]) =
      _$PrintForbiddenError;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PrintForbiddenErrorBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PrintForbiddenError> get serializer =>
      _$PrintForbiddenErrorSerializer();
}

class _$PrintForbiddenErrorSerializer
    implements PrimitiveSerializer<PrintForbiddenError> {
  @override
  final Iterable<Type> types = const [
    PrintForbiddenError,
    _$PrintForbiddenError,
  ];

  @override
  final String wireName = r'PrintForbiddenError';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PrintForbiddenError object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(PrintForbiddenErrorCodeEnum),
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
    PrintForbiddenError object, {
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
    required PrintForbiddenErrorBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PrintForbiddenErrorCodeEnum),
          ) as PrintForbiddenErrorCodeEnum;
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
  PrintForbiddenError deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PrintForbiddenErrorBuilder();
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

class PrintForbiddenErrorCodeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'FORBIDDEN')
  static const PrintForbiddenErrorCodeEnum FORBIDDEN =
      _$printForbiddenErrorCodeEnum_FORBIDDEN;

  static Serializer<PrintForbiddenErrorCodeEnum> get serializer =>
      _$printForbiddenErrorCodeEnumSerializer;

  const PrintForbiddenErrorCodeEnum._(String name) : super(name);

  static BuiltSet<PrintForbiddenErrorCodeEnum> get values =>
      _$printForbiddenErrorCodeEnumValues;
  static PrintForbiddenErrorCodeEnum valueOf(String name) =>
      _$printForbiddenErrorCodeEnumValueOf(name);
}
