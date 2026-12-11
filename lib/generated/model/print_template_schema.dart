//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'print_template_schema.g.dart';

/// 模板字段键面（schema 端点响应；fieldKeys 启动期从 PDF AcroForm text 域派生，升序）。
///
/// Properties:
/// * [code]
/// * [fieldKeys]
@BuiltValue()
abstract class PrintTemplateSchema
    implements Built<PrintTemplateSchema, PrintTemplateSchemaBuilder> {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'fieldKeys')
  BuiltList<String> get fieldKeys;

  PrintTemplateSchema._();

  factory PrintTemplateSchema([void updates(PrintTemplateSchemaBuilder b)]) =
      _$PrintTemplateSchema;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PrintTemplateSchemaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PrintTemplateSchema> get serializer =>
      _$PrintTemplateSchemaSerializer();
}

class _$PrintTemplateSchemaSerializer
    implements PrimitiveSerializer<PrintTemplateSchema> {
  @override
  final Iterable<Type> types = const [
    PrintTemplateSchema,
    _$PrintTemplateSchema,
  ];

  @override
  final String wireName = r'PrintTemplateSchema';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PrintTemplateSchema object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'fieldKeys';
    yield serializers.serialize(
      object.fieldKeys,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PrintTemplateSchema object, {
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
    required PrintTemplateSchemaBuilder result,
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
        case r'fieldKeys':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.fieldKeys.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PrintTemplateSchema deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PrintTemplateSchemaBuilder();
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
