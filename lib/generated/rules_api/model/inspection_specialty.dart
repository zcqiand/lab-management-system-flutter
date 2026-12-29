//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'inspection_specialty.g.dart';

/// 检测专项（能力字典顶层分类）
///
/// Properties:
/// * [code] - 专项 code（主键）
/// * [officialNo] - 官方编号（资质认定证书附表编号等）
/// * [name] - 专项名称
/// * [nameI18n] - 专项名称五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；基行有 en，可空=未灌译文的行）
/// * [isOfficial] - 是否官方专项
/// * [enabled] - 是否启用
/// * [sortOrder] - 排序号
/// * [createdAt] - 创建时间
/// * [updatedAt] - 更新时间
@BuiltValue()
abstract class InspectionSpecialty
    implements Built<InspectionSpecialty, InspectionSpecialtyBuilder> {
  /// 专项 code（主键）
  @BuiltValueField(wireName: r'code')
  String get code;

  /// 官方编号（资质认定证书附表编号等）
  @BuiltValueField(wireName: r'officialNo')
  String get officialNo;

  /// 专项名称
  @BuiltValueField(wireName: r'name')
  String get name;

  /// 专项名称五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；基行有 en，可空=未灌译文的行）
  @BuiltValueField(wireName: r'nameI18n')
  BuiltMap<String, String>? get nameI18n;

  /// 是否官方专项
  @BuiltValueField(wireName: r'isOfficial')
  bool get isOfficial;

  /// 是否启用
  @BuiltValueField(wireName: r'enabled')
  bool get enabled;

  /// 排序号
  @BuiltValueField(wireName: r'sortOrder')
  int get sortOrder;

  /// 创建时间
  @BuiltValueField(wireName: r'createdAt')
  String get createdAt;

  /// 更新时间
  @BuiltValueField(wireName: r'updatedAt')
  String get updatedAt;

  InspectionSpecialty._();

  factory InspectionSpecialty([void updates(InspectionSpecialtyBuilder b)]) =
      _$InspectionSpecialty;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InspectionSpecialtyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InspectionSpecialty> get serializer =>
      _$InspectionSpecialtySerializer();
}

class _$InspectionSpecialtySerializer
    implements PrimitiveSerializer<InspectionSpecialty> {
  @override
  final Iterable<Type> types = const [
    InspectionSpecialty,
    _$InspectionSpecialty,
  ];

  @override
  final String wireName = r'InspectionSpecialty';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InspectionSpecialty object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'officialNo';
    yield serializers.serialize(
      object.officialNo,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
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
    yield r'isOfficial';
    yield serializers.serialize(
      object.isOfficial,
      specifiedType: const FullType(bool),
    );
    yield r'enabled';
    yield serializers.serialize(
      object.enabled,
      specifiedType: const FullType(bool),
    );
    yield r'sortOrder';
    yield serializers.serialize(
      object.sortOrder,
      specifiedType: const FullType(int),
    );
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
    InspectionSpecialty object, {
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
    required InspectionSpecialtyBuilder result,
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
        case r'officialNo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.officialNo = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
        case r'isOfficial':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isOfficial = valueDes;
          break;
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.enabled = valueDes;
          break;
        case r'sortOrder':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.sortOrder = valueDes;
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
  InspectionSpecialty deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InspectionSpecialtyBuilder();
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
