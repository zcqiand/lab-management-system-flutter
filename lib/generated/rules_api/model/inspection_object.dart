//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'inspection_object.g.dart';

/// 检测项目（挂在专项下，来源标准原文的项目条目）
///
/// Properties:
/// * [code] - 项目 code（主键）
/// * [inspectionSpecialtyCode] - 所属检测专项 code（逻辑 FK → inspection_specialties）
/// * [sourceProjectNo] - 来源项目编号（标准原文条目号）
/// * [sourceProjectName] - 来源项目名称（标准原文条目名）
/// * [sourceProjectNameI18n] - 来源项目名称五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；可空=未灌译文回落基列）
/// * [name] - 项目名称
/// * [nameI18n] - 项目名称五语孪生（refdata-i18n ①）
/// * [isOptionalForQualification] - 是否资质可选项目
/// * [isOfficial] - 是否官方项目
/// * [enabled] - 是否启用
/// * [sortOrder] - 排序号
/// * [createdAt] - 创建时间
/// * [updatedAt] - 更新时间
@BuiltValue()
abstract class InspectionObject
    implements Built<InspectionObject, InspectionObjectBuilder> {
  /// 项目 code（主键）
  @BuiltValueField(wireName: r'code')
  String get code;

  /// 所属检测专项 code（逻辑 FK → inspection_specialties）
  @BuiltValueField(wireName: r'inspectionSpecialtyCode')
  String get inspectionSpecialtyCode;

  /// 来源项目编号（标准原文条目号）
  @BuiltValueField(wireName: r'sourceProjectNo')
  String get sourceProjectNo;

  /// 来源项目名称（标准原文条目名）
  @BuiltValueField(wireName: r'sourceProjectName')
  String get sourceProjectName;

  /// 来源项目名称五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；可空=未灌译文回落基列）
  @BuiltValueField(wireName: r'sourceProjectNameI18n')
  BuiltMap<String, String>? get sourceProjectNameI18n;

  /// 项目名称
  @BuiltValueField(wireName: r'name')
  String get name;

  /// 项目名称五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'nameI18n')
  BuiltMap<String, String>? get nameI18n;

  /// 是否资质可选项目
  @BuiltValueField(wireName: r'isOptionalForQualification')
  bool get isOptionalForQualification;

  /// 是否官方项目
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

  InspectionObject._();

  factory InspectionObject([void updates(InspectionObjectBuilder b)]) =
      _$InspectionObject;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InspectionObjectBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InspectionObject> get serializer =>
      _$InspectionObjectSerializer();
}

class _$InspectionObjectSerializer
    implements PrimitiveSerializer<InspectionObject> {
  @override
  final Iterable<Type> types = const [InspectionObject, _$InspectionObject];

  @override
  final String wireName = r'InspectionObject';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InspectionObject object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'inspectionSpecialtyCode';
    yield serializers.serialize(
      object.inspectionSpecialtyCode,
      specifiedType: const FullType(String),
    );
    yield r'sourceProjectNo';
    yield serializers.serialize(
      object.sourceProjectNo,
      specifiedType: const FullType(String),
    );
    yield r'sourceProjectName';
    yield serializers.serialize(
      object.sourceProjectName,
      specifiedType: const FullType(String),
    );
    if (object.sourceProjectNameI18n != null) {
      yield r'sourceProjectNameI18n';
      yield serializers.serialize(
        object.sourceProjectNameI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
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
    yield r'isOptionalForQualification';
    yield serializers.serialize(
      object.isOptionalForQualification,
      specifiedType: const FullType(bool),
    );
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
    InspectionObject object, {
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
    required InspectionObjectBuilder result,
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
        case r'inspectionSpecialtyCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.inspectionSpecialtyCode = valueDes;
          break;
        case r'sourceProjectNo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceProjectNo = valueDes;
          break;
        case r'sourceProjectName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceProjectName = valueDes;
          break;
        case r'sourceProjectNameI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.sourceProjectNameI18n.replace(valueDes);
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
        case r'isOptionalForQualification':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isOptionalForQualification = valueDes;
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
  InspectionObject deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InspectionObjectBuilder();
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
