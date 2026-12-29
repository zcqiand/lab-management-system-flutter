//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lab_management_system_flutter/generated/rules_api/model/inspection_standard_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'inspection_standard.g.dart';

/// 检测标准（试验方法/判定依据的标准条目，语料导入与手工维护双入口）
///
/// Properties:
/// * [code] - 标准 code（主键）
/// * [name] - 标准名称（含编号，如 GB/T 50081-2019）
/// * [nameI18n] - 标准名称五语孪生（refdata-i18n ①）
/// * [version] - 版本号
/// * [status] - 标准状态
/// * [sourceDocumentId] - 来源语料文档 ID（语料导入溯源；手工建为空）
/// * [sourceHash] - 来源语料哈希（导入版本比对）
/// * [sortOrder] - 排序号
/// * [createdAt] - 创建时间
/// * [updatedAt] - 更新时间
@BuiltValue()
abstract class InspectionStandard
    implements Built<InspectionStandard, InspectionStandardBuilder> {
  /// 标准 code（主键）
  @BuiltValueField(wireName: r'code')
  String get code;

  /// 标准名称（含编号，如 GB/T 50081-2019）
  @BuiltValueField(wireName: r'name')
  String get name;

  /// 标准名称五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'nameI18n')
  BuiltMap<String, String>? get nameI18n;

  /// 版本号
  @BuiltValueField(wireName: r'version')
  String? get version;

  /// 标准状态
  @BuiltValueField(wireName: r'status')
  InspectionStandardStatus get status;
  // enum statusEnum {  active,  superseded,  draft,  };

  /// 来源语料文档 ID（语料导入溯源；手工建为空）
  @BuiltValueField(wireName: r'sourceDocumentId')
  String? get sourceDocumentId;

  /// 来源语料哈希（导入版本比对）
  @BuiltValueField(wireName: r'sourceHash')
  String? get sourceHash;

  /// 排序号
  @BuiltValueField(wireName: r'sortOrder')
  int get sortOrder;

  /// 创建时间
  @BuiltValueField(wireName: r'createdAt')
  String get createdAt;

  /// 更新时间
  @BuiltValueField(wireName: r'updatedAt')
  String get updatedAt;

  InspectionStandard._();

  factory InspectionStandard([void updates(InspectionStandardBuilder b)]) =
      _$InspectionStandard;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InspectionStandardBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InspectionStandard> get serializer =>
      _$InspectionStandardSerializer();
}

class _$InspectionStandardSerializer
    implements PrimitiveSerializer<InspectionStandard> {
  @override
  final Iterable<Type> types = const [InspectionStandard, _$InspectionStandard];

  @override
  final String wireName = r'InspectionStandard';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InspectionStandard object, {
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
    if (object.version != null) {
      yield r'version';
      yield serializers.serialize(
        object.version,
        specifiedType: const FullType(String),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(InspectionStandardStatus),
    );
    if (object.sourceDocumentId != null) {
      yield r'sourceDocumentId';
      yield serializers.serialize(
        object.sourceDocumentId,
        specifiedType: const FullType(String),
      );
    }
    if (object.sourceHash != null) {
      yield r'sourceHash';
      yield serializers.serialize(
        object.sourceHash,
        specifiedType: const FullType(String),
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
    InspectionStandard object, {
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
    required InspectionStandardBuilder result,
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
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.version = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(InspectionStandardStatus),
          ) as InspectionStandardStatus;
          result.status = valueDes;
          break;
        case r'sourceDocumentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sourceDocumentId = valueDes;
          break;
        case r'sourceHash':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sourceHash = valueDes;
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
  InspectionStandard deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InspectionStandardBuilder();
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
