//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'calc_error.g.dart';

/// CalcError
///
/// Properties:
/// * [code]
/// * [position] - 语法错位置（FORMULA_PARSE_ERROR 专用）
/// * [message]
/// * [group] - 试件组序（逐组错误专用）
@BuiltValue()
abstract class CalcError implements Built<CalcError, CalcErrorBuilder> {
  @BuiltValueField(wireName: r'code')
  CalcErrorCodeEnum get code;
  // enum codeEnum {  FORMULA_PARSE_ERROR,  CONTEXT_KEY_MISSING,  DIVIDE_BY_ZERO,  NEGATIVE_RESULT,  };

  /// 语法错位置（FORMULA_PARSE_ERROR 专用）
  @BuiltValueField(wireName: r'position')
  int? get position;

  @BuiltValueField(wireName: r'message')
  String get message;

  /// 试件组序（逐组错误专用）
  @BuiltValueField(wireName: r'group')
  int? get group;

  CalcError._();

  factory CalcError([void updates(CalcErrorBuilder b)]) = _$CalcError;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CalcErrorBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CalcError> get serializer => _$CalcErrorSerializer();
}

class _$CalcErrorSerializer implements PrimitiveSerializer<CalcError> {
  @override
  final Iterable<Type> types = const [CalcError, _$CalcError];

  @override
  final String wireName = r'CalcError';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CalcError object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(CalcErrorCodeEnum),
    );
    if (object.position != null) {
      yield r'position';
      yield serializers.serialize(
        object.position,
        specifiedType: const FullType(int),
      );
    }
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(String),
    );
    if (object.group != null) {
      yield r'group';
      yield serializers.serialize(
        object.group,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CalcError object, {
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
    required CalcErrorBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CalcErrorCodeEnum),
          ) as CalcErrorCodeEnum;
          result.code = valueDes;
          break;
        case r'position':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.position = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        case r'group':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.group = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CalcError deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CalcErrorBuilder();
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

class CalcErrorCodeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'FORMULA_PARSE_ERROR')
  static const CalcErrorCodeEnum FORMULA_PARSE_ERROR =
      _$calcErrorCodeEnum_FORMULA_PARSE_ERROR;
  @BuiltValueEnumConst(wireName: r'CONTEXT_KEY_MISSING')
  static const CalcErrorCodeEnum CONTEXT_KEY_MISSING =
      _$calcErrorCodeEnum_CONTEXT_KEY_MISSING;
  @BuiltValueEnumConst(wireName: r'DIVIDE_BY_ZERO')
  static const CalcErrorCodeEnum DIVIDE_BY_ZERO =
      _$calcErrorCodeEnum_DIVIDE_BY_ZERO;
  @BuiltValueEnumConst(wireName: r'NEGATIVE_RESULT')
  static const CalcErrorCodeEnum NEGATIVE_RESULT =
      _$calcErrorCodeEnum_NEGATIVE_RESULT;

  static Serializer<CalcErrorCodeEnum> get serializer =>
      _$calcErrorCodeEnumSerializer;

  const CalcErrorCodeEnum._(String name) : super(name);

  static BuiltSet<CalcErrorCodeEnum> get values => _$calcErrorCodeEnumValues;
  static CalcErrorCodeEnum valueOf(String name) =>
      _$calcErrorCodeEnumValueOf(name);
}
