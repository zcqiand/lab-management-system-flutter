//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'report_name_interface.g.dart';

/// 报告名称级样品扩展属性界面（schema 驱动动态表单，采集数据落 samples.ext）
///
/// Properties:
/// * [code] - 界面 code（主键）
/// * [name] - 界面名称
/// * [nameI18n] - 界面名称五语孪生（refdata-i18n ①）
/// * [description] - 描述
/// * [descriptionI18n] - 描述五语孪生（refdata-i18n ①）
/// * [version] - 表单结构版本，结构迭代升级用，服务端管理，缺省 1。
/// * [config] - 表单结构定义（Schema）：{ title?, fields[], computed?, params? }。
/// * [createdAt] - 创建时间
/// * [updatedAt] - 更新时间
@BuiltValue()
abstract class ReportNameInterface
    implements Built<ReportNameInterface, ReportNameInterfaceBuilder> {
  /// 界面 code（主键）
  @BuiltValueField(wireName: r'code')
  String get code;

  /// 界面名称
  @BuiltValueField(wireName: r'name')
  String? get name;

  /// 界面名称五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'nameI18n')
  BuiltMap<String, String>? get nameI18n;

  /// 描述
  @BuiltValueField(wireName: r'description')
  String? get description;

  /// 描述五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'descriptionI18n')
  BuiltMap<String, String>? get descriptionI18n;

  /// 表单结构版本，结构迭代升级用，服务端管理，缺省 1。
  @BuiltValueField(wireName: r'version')
  int get version;

  /// 表单结构定义（Schema）：{ title?, fields[], computed?, params? }。
  @BuiltValueField(wireName: r'config')
  BuiltMap<String, JsonObject?>? get config;

  /// 创建时间
  @BuiltValueField(wireName: r'createdAt')
  String get createdAt;

  /// 更新时间
  @BuiltValueField(wireName: r'updatedAt')
  String get updatedAt;

  ReportNameInterface._();

  factory ReportNameInterface([void updates(ReportNameInterfaceBuilder b)]) =
      _$ReportNameInterface;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReportNameInterfaceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReportNameInterface> get serializer =>
      _$ReportNameInterfaceSerializer();
}

class _$ReportNameInterfaceSerializer
    implements PrimitiveSerializer<ReportNameInterface> {
  @override
  final Iterable<Type> types = const [
    ReportNameInterface,
    _$ReportNameInterface,
  ];

  @override
  final String wireName = r'ReportNameInterface';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReportNameInterface object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.nameI18n != null) {
      yield r'nameI18n';
      yield serializers.serialize(
        object.nameI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    if (object.descriptionI18n != null) {
      yield r'descriptionI18n';
      yield serializers.serialize(
        object.descriptionI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    yield r'version';
    yield serializers.serialize(
      object.version,
      specifiedType: const FullType(int),
    );
    if (object.config != null) {
      yield r'config';
      yield serializers.serialize(
        object.config,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType.nullable(JsonObject),
        ]),
      );
    }
    yield r'createdAt';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(String),
    );
    yield r'updatedAt';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReportNameInterface object, {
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
    required ReportNameInterfaceBuilder result,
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'nameI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.nameI18n.replace(valueDes);
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'descriptionI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.descriptionI18n.replace(valueDes);
          break;
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.version = valueDes;
          break;
        case r'config':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType.nullable(JsonObject),
            ]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.config.replace(valueDes);
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.createdAt = valueDes;
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.updatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReportNameInterface deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReportNameInterfaceBuilder();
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
