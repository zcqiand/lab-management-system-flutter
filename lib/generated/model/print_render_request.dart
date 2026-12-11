//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lab_management_system_flutter/generated/model/print_render_request_fields_value.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'print_render_request.g.dart';

/// render 请求体（A 案：fields 是不透明 map，键对账归服务端 400 对称差 fail-fast）。
///
/// Properties:
/// * [templateCode] - 模板码（= 模板 PDF 文件名词干，如 \"105\"；未知 → 404 TEMPLATE_NOT_FOUND）
/// * [fields] - 字段键值表：值 = string | number | (string|number)[]（值类型 A 案；boolean/null/object → 400）
@BuiltValue()
abstract class PrintRenderRequest
    implements Built<PrintRenderRequest, PrintRenderRequestBuilder> {
  /// 模板码（= 模板 PDF 文件名词干，如 \"105\"；未知 → 404 TEMPLATE_NOT_FOUND）
  @BuiltValueField(wireName: r'templateCode')
  String get templateCode;

  /// 字段键值表：值 = string | number | (string|number)[]（值类型 A 案；boolean/null/object → 400）
  @BuiltValueField(wireName: r'fields')
  BuiltMap<String, PrintRenderRequestFieldsValue> get fields;

  PrintRenderRequest._();

  factory PrintRenderRequest([void updates(PrintRenderRequestBuilder b)]) =
      _$PrintRenderRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PrintRenderRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PrintRenderRequest> get serializer =>
      _$PrintRenderRequestSerializer();
}

class _$PrintRenderRequestSerializer
    implements PrimitiveSerializer<PrintRenderRequest> {
  @override
  final Iterable<Type> types = const [PrintRenderRequest, _$PrintRenderRequest];

  @override
  final String wireName = r'PrintRenderRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PrintRenderRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'templateCode';
    yield serializers.serialize(
      object.templateCode,
      specifiedType: const FullType(String),
    );
    yield r'fields';
    yield serializers.serialize(
      object.fields,
      specifiedType: const FullType(BuiltMap, [
        FullType(String),
        FullType(PrintRenderRequestFieldsValue),
      ]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PrintRenderRequest object, {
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
    required PrintRenderRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'templateCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.templateCode = valueDes;
          break;
        case r'fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [
              FullType(String),
              FullType(PrintRenderRequestFieldsValue),
            ]),
          ) as BuiltMap<String, PrintRenderRequestFieldsValue>;
          result.fields.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PrintRenderRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PrintRenderRequestBuilder();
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
