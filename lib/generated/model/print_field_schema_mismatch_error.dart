//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'print_field_schema_mismatch_error.g.dart';

/// 字段键对账失败（缺键/多键对称差；400 锁形，附缺失键清单）。
///
/// Properties:
/// * [code]
/// * [message]
/// * [missingKeys] - 缺失键全量清单（fail-fast 先于渲染给全量对账）
@BuiltValue()
abstract class PrintFieldSchemaMismatchError
    implements
        Built<
          PrintFieldSchemaMismatchError,
          PrintFieldSchemaMismatchErrorBuilder
        > {
  @BuiltValueField(wireName: r'code')
  PrintFieldSchemaMismatchErrorCodeEnum get code;
  // enum codeEnum {  FIELD_SCHEMA_MISMATCH,  };

  @BuiltValueField(wireName: r'message')
  String get message;

  /// 缺失键全量清单（fail-fast 先于渲染给全量对账）
  @BuiltValueField(wireName: r'missingKeys')
  BuiltList<String> get missingKeys;

  PrintFieldSchemaMismatchError._();

  factory PrintFieldSchemaMismatchError([
    void updates(PrintFieldSchemaMismatchErrorBuilder b),
  ]) = _$PrintFieldSchemaMismatchError;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PrintFieldSchemaMismatchErrorBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PrintFieldSchemaMismatchError> get serializer =>
      _$PrintFieldSchemaMismatchErrorSerializer();
}

class _$PrintFieldSchemaMismatchErrorSerializer
    implements PrimitiveSerializer<PrintFieldSchemaMismatchError> {
  @override
  final Iterable<Type> types = const [
    PrintFieldSchemaMismatchError,
    _$PrintFieldSchemaMismatchError,
  ];

  @override
  final String wireName = r'PrintFieldSchemaMismatchError';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PrintFieldSchemaMismatchError object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(PrintFieldSchemaMismatchErrorCodeEnum),
    );
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(String),
    );
    yield r'missingKeys';
    yield serializers.serialize(
      object.missingKeys,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PrintFieldSchemaMismatchError object, {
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
    required PrintFieldSchemaMismatchErrorBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(
              PrintFieldSchemaMismatchErrorCodeEnum,
            ),
          ) as PrintFieldSchemaMismatchErrorCodeEnum;
          result.code = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        case r'missingKeys':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.missingKeys.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PrintFieldSchemaMismatchError deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PrintFieldSchemaMismatchErrorBuilder();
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

class PrintFieldSchemaMismatchErrorCodeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'FIELD_SCHEMA_MISMATCH')
  static const PrintFieldSchemaMismatchErrorCodeEnum FIELD_SCHEMA_MISMATCH =
      _$printFieldSchemaMismatchErrorCodeEnum_FIELD_SCHEMA_MISMATCH;

  static Serializer<PrintFieldSchemaMismatchErrorCodeEnum> get serializer =>
      _$printFieldSchemaMismatchErrorCodeEnumSerializer;

  const PrintFieldSchemaMismatchErrorCodeEnum._(String name) : super(name);

  static BuiltSet<PrintFieldSchemaMismatchErrorCodeEnum> get values =>
      _$printFieldSchemaMismatchErrorCodeEnumValues;
  static PrintFieldSchemaMismatchErrorCodeEnum valueOf(String name) =>
      _$printFieldSchemaMismatchErrorCodeEnumValueOf(name);
}
