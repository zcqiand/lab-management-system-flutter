//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'print_template_not_found_error.g.dart';

/// 未知模板码（render/schema 共用；404 锁形）。
///
/// Properties:
/// * [code]
/// * [message]
@BuiltValue()
abstract class PrintTemplateNotFoundError
    implements
        Built<PrintTemplateNotFoundError, PrintTemplateNotFoundErrorBuilder> {
  @BuiltValueField(wireName: r'code')
  PrintTemplateNotFoundErrorCodeEnum get code;
  // enum codeEnum {  TEMPLATE_NOT_FOUND,  };

  @BuiltValueField(wireName: r'message')
  String get message;

  PrintTemplateNotFoundError._();

  factory PrintTemplateNotFoundError([
    void updates(PrintTemplateNotFoundErrorBuilder b),
  ]) = _$PrintTemplateNotFoundError;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PrintTemplateNotFoundErrorBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PrintTemplateNotFoundError> get serializer =>
      _$PrintTemplateNotFoundErrorSerializer();
}

class _$PrintTemplateNotFoundErrorSerializer
    implements PrimitiveSerializer<PrintTemplateNotFoundError> {
  @override
  final Iterable<Type> types = const [
    PrintTemplateNotFoundError,
    _$PrintTemplateNotFoundError,
  ];

  @override
  final String wireName = r'PrintTemplateNotFoundError';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PrintTemplateNotFoundError object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(PrintTemplateNotFoundErrorCodeEnum),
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
    PrintTemplateNotFoundError object, {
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
    required PrintTemplateNotFoundErrorBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PrintTemplateNotFoundErrorCodeEnum),
          ) as PrintTemplateNotFoundErrorCodeEnum;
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
  PrintTemplateNotFoundError deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PrintTemplateNotFoundErrorBuilder();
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

class PrintTemplateNotFoundErrorCodeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'TEMPLATE_NOT_FOUND')
  static const PrintTemplateNotFoundErrorCodeEnum TEMPLATE_NOT_FOUND =
      _$printTemplateNotFoundErrorCodeEnum_TEMPLATE_NOT_FOUND;

  static Serializer<PrintTemplateNotFoundErrorCodeEnum> get serializer =>
      _$printTemplateNotFoundErrorCodeEnumSerializer;

  const PrintTemplateNotFoundErrorCodeEnum._(String name) : super(name);

  static BuiltSet<PrintTemplateNotFoundErrorCodeEnum> get values =>
      _$printTemplateNotFoundErrorCodeEnumValues;
  static PrintTemplateNotFoundErrorCodeEnum valueOf(String name) =>
      _$printTemplateNotFoundErrorCodeEnumValueOf(name);
}
