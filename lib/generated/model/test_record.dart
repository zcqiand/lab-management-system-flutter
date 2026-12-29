//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'test_record.g.dart';

/// 检测记录（样品 × 检测参数一条实测记录，动态表单采集原值落 ext）
///
/// Properties:
/// * [id] - 记录 ID
/// * [tenantId] - 租户 ID
/// * [sampleId] - 所属样品 ID（逻辑 FK → samples）
/// * [parameterCode] - 检测参数 code（逻辑引用 M06，不强制）
/// * [standardCode] - 检测依据标准 code（逻辑引用 M06，不强制）
/// * [ext] - 动态表单采集数据（key-value 原值 + 计算产物快照），缺省 {}。
/// * [requirement] - 技术要求快照（录入时点的要求文案，报告/列表直读）
/// * [requirementI18n] - 技术要求快照五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；可空=未灌译文回落基列）
/// * [result] - 实测结果快照
/// * [verdict] - 判定结论快照（自动/人工判定产物）
/// * [createdAt] - 创建时间
/// * [updatedAt] - 更新时间
@BuiltValue()
abstract class TestRecord implements Built<TestRecord, TestRecordBuilder> {
  /// 记录 ID
  @BuiltValueField(wireName: r'id')
  String get id;

  /// 租户 ID
  @BuiltValueField(wireName: r'tenantId')
  String get tenantId;

  /// 所属样品 ID（逻辑 FK → samples）
  @BuiltValueField(wireName: r'sampleId')
  String get sampleId;

  /// 检测参数 code（逻辑引用 M06，不强制）
  @BuiltValueField(wireName: r'parameterCode')
  String get parameterCode;

  /// 检测依据标准 code（逻辑引用 M06，不强制）
  @BuiltValueField(wireName: r'standardCode')
  String? get standardCode;

  /// 动态表单采集数据（key-value 原值 + 计算产物快照），缺省 {}。
  @BuiltValueField(wireName: r'ext')
  BuiltMap<String, JsonObject?> get ext;

  /// 技术要求快照（录入时点的要求文案，报告/列表直读）
  @BuiltValueField(wireName: r'requirement')
  String get requirement;

  /// 技术要求快照五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；可空=未灌译文回落基列）
  @BuiltValueField(wireName: r'requirementI18n')
  BuiltMap<String, String>? get requirementI18n;

  /// 实测结果快照
  @BuiltValueField(wireName: r'result')
  String get result;

  /// 判定结论快照（自动/人工判定产物）
  @BuiltValueField(wireName: r'verdict')
  String? get verdict;

  /// 创建时间
  @BuiltValueField(wireName: r'createdAt')
  String get createdAt;

  /// 更新时间
  @BuiltValueField(wireName: r'updatedAt')
  String get updatedAt;

  TestRecord._();

  factory TestRecord([void updates(TestRecordBuilder b)]) = _$TestRecord;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TestRecordBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TestRecord> get serializer => _$TestRecordSerializer();
}

class _$TestRecordSerializer implements PrimitiveSerializer<TestRecord> {
  @override
  final Iterable<Type> types = const [TestRecord, _$TestRecord];

  @override
  final String wireName = r'TestRecord';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TestRecord object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'tenantId';
    yield serializers.serialize(
      object.tenantId,
      specifiedType: const FullType(String),
    );
    yield r'sampleId';
    yield serializers.serialize(
      object.sampleId,
      specifiedType: const FullType(String),
    );
    yield r'parameterCode';
    yield serializers.serialize(
      object.parameterCode,
      specifiedType: const FullType(String),
    );
    if (object.standardCode != null) {
      yield r'standardCode';
      yield serializers.serialize(
        object.standardCode,
        specifiedType: const FullType(String),
      );
    }
    yield r'ext';
    yield serializers.serialize(
      object.ext,
      specifiedType: const FullType(BuiltMap, [
        FullType(String),
        FullType.nullable(JsonObject),
      ]),
    );
    yield r'requirement';
    yield serializers.serialize(
      object.requirement,
      specifiedType: const FullType(String),
    );
    if (object.requirementI18n != null) {
      yield r'requirementI18n';
      yield serializers.serialize(
        object.requirementI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    yield r'result';
    yield serializers.serialize(
      object.result,
      specifiedType: const FullType(String),
    );
    if (object.verdict != null) {
      yield r'verdict';
      yield serializers.serialize(
        object.verdict,
        specifiedType: const FullType(String),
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
    TestRecord object, {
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
    required TestRecordBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'tenantId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tenantId = valueDes;
          break;
        case r'sampleId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sampleId = valueDes;
          break;
        case r'parameterCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.parameterCode = valueDes;
          break;
        case r'standardCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.standardCode = valueDes;
          break;
        case r'ext':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [
              FullType(String),
              FullType.nullable(JsonObject),
            ]),
          ) as BuiltMap<String, JsonObject?>;
          result.ext.replace(valueDes);
          break;
        case r'requirement':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.requirement = valueDes;
          break;
        case r'requirementI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.requirementI18n.replace(valueDes);
          break;
        case r'result':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.result = valueDes;
          break;
        case r'verdict':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.verdict = valueDes;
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
  TestRecord deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TestRecordBuilder();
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
