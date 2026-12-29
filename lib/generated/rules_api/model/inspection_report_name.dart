//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'inspection_report_name.g.dart';

/// 报告名称（检测报告模板的字典条目，接样单 categoryCode 引用）
///
/// Properties:
/// * [code] - 报告名称 code（主键）
/// * [name] - 报告名称简称
/// * [nameI18n] - 报告名称简称五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；可空=未灌译文回落基列）
/// * [fullName] - 报告全称
/// * [fullNameI18n] - 报告全称五语孪生（refdata-i18n ①）
/// * [templatePath] - 报告模板路径
/// * [summaryName] - 汇总表用名称
/// * [summaryNameI18n] - 汇总表用名称五语孪生（refdata-i18n ①）
/// * [description] - 描述
/// * [descriptionI18n] - 描述五语孪生（refdata-i18n ①）
/// * [sortOrder] - 排序号
/// * [createdAt] - 创建时间
/// * [updatedAt] - 更新时间
@BuiltValue()
abstract class InspectionReportName
    implements Built<InspectionReportName, InspectionReportNameBuilder> {
  /// 报告名称 code（主键）
  @BuiltValueField(wireName: r'code')
  String get code;

  /// 报告名称简称
  @BuiltValueField(wireName: r'name')
  String get name;

  /// 报告名称简称五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；可空=未灌译文回落基列）
  @BuiltValueField(wireName: r'nameI18n')
  BuiltMap<String, String>? get nameI18n;

  /// 报告全称
  @BuiltValueField(wireName: r'fullName')
  String? get fullName;

  /// 报告全称五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'fullNameI18n')
  BuiltMap<String, String>? get fullNameI18n;

  /// 报告模板路径
  @BuiltValueField(wireName: r'templatePath')
  String? get templatePath;

  /// 汇总表用名称
  @BuiltValueField(wireName: r'summaryName')
  String? get summaryName;

  /// 汇总表用名称五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'summaryNameI18n')
  BuiltMap<String, String>? get summaryNameI18n;

  /// 描述
  @BuiltValueField(wireName: r'description')
  String? get description;

  /// 描述五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'descriptionI18n')
  BuiltMap<String, String>? get descriptionI18n;

  /// 排序号
  @BuiltValueField(wireName: r'sortOrder')
  int get sortOrder;

  /// 创建时间
  @BuiltValueField(wireName: r'createdAt')
  String get createdAt;

  /// 更新时间
  @BuiltValueField(wireName: r'updatedAt')
  String get updatedAt;

  InspectionReportName._();

  factory InspectionReportName([void updates(InspectionReportNameBuilder b)]) =
      _$InspectionReportName;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InspectionReportNameBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InspectionReportName> get serializer =>
      _$InspectionReportNameSerializer();
}

class _$InspectionReportNameSerializer
    implements PrimitiveSerializer<InspectionReportName> {
  @override
  final Iterable<Type> types = const [
    InspectionReportName,
    _$InspectionReportName,
  ];

  @override
  final String wireName = r'InspectionReportName';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InspectionReportName object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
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
    if (object.fullName != null) {
      yield r'fullName';
      yield serializers.serialize(
        object.fullName,
        specifiedType: const FullType(String),
      );
    }
    if (object.fullNameI18n != null) {
      yield r'fullNameI18n';
      yield serializers.serialize(
        object.fullNameI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.templatePath != null) {
      yield r'templatePath';
      yield serializers.serialize(
        object.templatePath,
        specifiedType: const FullType(String),
      );
    }
    if (object.summaryName != null) {
      yield r'summaryName';
      yield serializers.serialize(
        object.summaryName,
        specifiedType: const FullType(String),
      );
    }
    if (object.summaryNameI18n != null) {
      yield r'summaryNameI18n';
      yield serializers.serialize(
        object.summaryNameI18n,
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
    InspectionReportName object, {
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
    required InspectionReportNameBuilder result,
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
        case r'fullName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.fullName = valueDes;
          break;
        case r'fullNameI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.fullNameI18n.replace(valueDes);
          break;
        case r'templatePath':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.templatePath = valueDes;
          break;
        case r'summaryName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.summaryName = valueDes;
          break;
        case r'summaryNameI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.summaryNameI18n.replace(valueDes);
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
  InspectionReportName deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InspectionReportNameBuilder();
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
