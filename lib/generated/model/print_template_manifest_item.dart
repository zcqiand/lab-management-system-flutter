//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'print_template_manifest_item.g.dart';

/// 模板清单单条（manifest 四字段；version ≥1）。
///
/// Properties:
/// * [code] - 模板码（渲染面唯一键）
/// * [fileName] - 模板 PDF 文件名（RN templatePath 反查键）
/// * [name] - 模板显示名
/// * [version] - 模板版本（manifest 声明，≥1）
@BuiltValue()
abstract class PrintTemplateManifestItem
    implements
        Built<PrintTemplateManifestItem, PrintTemplateManifestItemBuilder> {
  /// 模板码（渲染面唯一键）
  @BuiltValueField(wireName: r'code')
  String get code;

  /// 模板 PDF 文件名（RN templatePath 反查键）
  @BuiltValueField(wireName: r'fileName')
  String get fileName;

  /// 模板显示名
  @BuiltValueField(wireName: r'name')
  String get name;

  /// 模板版本（manifest 声明，≥1）
  @BuiltValueField(wireName: r'version')
  int get version;

  PrintTemplateManifestItem._();

  factory PrintTemplateManifestItem([
    void updates(PrintTemplateManifestItemBuilder b),
  ]) = _$PrintTemplateManifestItem;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PrintTemplateManifestItemBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PrintTemplateManifestItem> get serializer =>
      _$PrintTemplateManifestItemSerializer();
}

class _$PrintTemplateManifestItemSerializer
    implements PrimitiveSerializer<PrintTemplateManifestItem> {
  @override
  final Iterable<Type> types = const [
    PrintTemplateManifestItem,
    _$PrintTemplateManifestItem,
  ];

  @override
  final String wireName = r'PrintTemplateManifestItem';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PrintTemplateManifestItem object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'fileName';
    yield serializers.serialize(
      object.fileName,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'version';
    yield serializers.serialize(
      object.version,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PrintTemplateManifestItem object, {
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
    required PrintTemplateManifestItemBuilder result,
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
        case r'fileName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.fileName = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.version = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PrintTemplateManifestItem deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PrintTemplateManifestItemBuilder();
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
