//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sample.g.dart';

/// 样品（挂在接样单下，数据录入与检测记录的载体）
///
/// Properties:
/// * [id] - 样品 ID
/// * [tenantId] - 租户 ID
/// * [receiptId] - 所属接样单 ID（逻辑 FK → sample_receipts）
/// * [sampleCode] - 样品编号（业务唯一标识，如 YP-2026-0001）
/// * [sampleName] - 样品名称
/// * [sampleNameI18n] - 样品名称五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；可空=未灌译文回落基列）
/// * [model] - 型号（逻辑引用 M04 检测字典型号码表，不强制）
/// * [specification] - 规格（逻辑引用 M04 规格码表）
/// * [specificationI18n] - 规格五语孪生（refdata-i18n ①）
/// * [grade] - 等级（逻辑引用 M04 等级码表）
/// * [brand] - 品牌（逻辑引用 M04 品牌码表）
/// * [manufacturer] - 生产单位
/// * [manufacturerI18n] - 生产单位五语孪生（refdata-i18n ①）
/// * [structuralPart] - 结构部位
/// * [structuralPartI18n] - 结构部位五语孪生（refdata-i18n ①）
/// * [representQuantity] - 代表数量（该样品代表的工程量，如 250 m³）
/// * [representQuantityI18n] - 代表数量五语孪生（refdata-i18n ①）
/// * [sampleQuantity] - 样品数量
/// * [sampleQuantityI18n] - 样品数量五语孪生（refdata-i18n ①）
/// * [batchNumber] - 批号
/// * [supplyUnit] - 供应单位
/// * [supplyUnitI18n] - 供应单位五语孪生（refdata-i18n ①）
/// * [arrivalDate] - 进场日期
/// * [samplingDate] - 取样日期
/// * [ext] - 扩展属性（jsonb；报告名称级界面 ReportNameInterface 采集面落此）
/// * [remark] - 备注
/// * [createdAt] - 创建时间
/// * [updatedAt] - 更新时间
@BuiltValue()
abstract class Sample implements Built<Sample, SampleBuilder> {
  /// 样品 ID
  @BuiltValueField(wireName: r'id')
  String get id;

  /// 租户 ID
  @BuiltValueField(wireName: r'tenantId')
  String get tenantId;

  /// 所属接样单 ID（逻辑 FK → sample_receipts）
  @BuiltValueField(wireName: r'receiptId')
  String get receiptId;

  /// 样品编号（业务唯一标识，如 YP-2026-0001）
  @BuiltValueField(wireName: r'sampleCode')
  String get sampleCode;

  /// 样品名称
  @BuiltValueField(wireName: r'sampleName')
  String? get sampleName;

  /// 样品名称五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；可空=未灌译文回落基列）
  @BuiltValueField(wireName: r'sampleNameI18n')
  BuiltMap<String, String>? get sampleNameI18n;

  /// 型号（逻辑引用 M04 检测字典型号码表，不强制）
  @BuiltValueField(wireName: r'model')
  String? get model;

  /// 规格（逻辑引用 M04 规格码表）
  @BuiltValueField(wireName: r'specification')
  String? get specification;

  /// 规格五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'specificationI18n')
  BuiltMap<String, String>? get specificationI18n;

  /// 等级（逻辑引用 M04 等级码表）
  @BuiltValueField(wireName: r'grade')
  String? get grade;

  /// 品牌（逻辑引用 M04 品牌码表）
  @BuiltValueField(wireName: r'brand')
  String? get brand;

  /// 生产单位
  @BuiltValueField(wireName: r'manufacturer')
  String? get manufacturer;

  /// 生产单位五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'manufacturerI18n')
  BuiltMap<String, String>? get manufacturerI18n;

  /// 结构部位
  @BuiltValueField(wireName: r'structuralPart')
  String? get structuralPart;

  /// 结构部位五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'structuralPartI18n')
  BuiltMap<String, String>? get structuralPartI18n;

  /// 代表数量（该样品代表的工程量，如 250 m³）
  @BuiltValueField(wireName: r'representQuantity')
  String? get representQuantity;

  /// 代表数量五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'representQuantityI18n')
  BuiltMap<String, String>? get representQuantityI18n;

  /// 样品数量
  @BuiltValueField(wireName: r'sampleQuantity')
  String? get sampleQuantity;

  /// 样品数量五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'sampleQuantityI18n')
  BuiltMap<String, String>? get sampleQuantityI18n;

  /// 批号
  @BuiltValueField(wireName: r'batchNumber')
  String? get batchNumber;

  /// 供应单位
  @BuiltValueField(wireName: r'supplyUnit')
  String? get supplyUnit;

  /// 供应单位五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'supplyUnitI18n')
  BuiltMap<String, String>? get supplyUnitI18n;

  /// 进场日期
  @BuiltValueField(wireName: r'arrivalDate')
  String? get arrivalDate;

  /// 取样日期
  @BuiltValueField(wireName: r'samplingDate')
  String? get samplingDate;

  /// 扩展属性（jsonb；报告名称级界面 ReportNameInterface 采集面落此）
  @BuiltValueField(wireName: r'ext')
  BuiltMap<String, String> get ext;

  /// 备注
  @BuiltValueField(wireName: r'remark')
  String? get remark;

  /// 创建时间
  @BuiltValueField(wireName: r'createdAt')
  String get createdAt;

  /// 更新时间
  @BuiltValueField(wireName: r'updatedAt')
  String get updatedAt;

  Sample._();

  factory Sample([void updates(SampleBuilder b)]) = _$Sample;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SampleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Sample> get serializer => _$SampleSerializer();
}

class _$SampleSerializer implements PrimitiveSerializer<Sample> {
  @override
  final Iterable<Type> types = const [Sample, _$Sample];

  @override
  final String wireName = r'Sample';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Sample object, {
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
    yield r'receiptId';
    yield serializers.serialize(
      object.receiptId,
      specifiedType: const FullType(String),
    );
    yield r'sampleCode';
    yield serializers.serialize(
      object.sampleCode,
      specifiedType: const FullType(String),
    );
    if (object.sampleName != null) {
      yield r'sampleName';
      yield serializers.serialize(
        object.sampleName,
        specifiedType: const FullType(String),
      );
    }
    if (object.sampleNameI18n != null) {
      yield r'sampleNameI18n';
      yield serializers.serialize(
        object.sampleNameI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.model != null) {
      yield r'model';
      yield serializers.serialize(
        object.model,
        specifiedType: const FullType(String),
      );
    }
    if (object.specification != null) {
      yield r'specification';
      yield serializers.serialize(
        object.specification,
        specifiedType: const FullType(String),
      );
    }
    if (object.specificationI18n != null) {
      yield r'specificationI18n';
      yield serializers.serialize(
        object.specificationI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.grade != null) {
      yield r'grade';
      yield serializers.serialize(
        object.grade,
        specifiedType: const FullType(String),
      );
    }
    if (object.brand != null) {
      yield r'brand';
      yield serializers.serialize(
        object.brand,
        specifiedType: const FullType(String),
      );
    }
    if (object.manufacturer != null) {
      yield r'manufacturer';
      yield serializers.serialize(
        object.manufacturer,
        specifiedType: const FullType(String),
      );
    }
    if (object.manufacturerI18n != null) {
      yield r'manufacturerI18n';
      yield serializers.serialize(
        object.manufacturerI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.structuralPart != null) {
      yield r'structuralPart';
      yield serializers.serialize(
        object.structuralPart,
        specifiedType: const FullType(String),
      );
    }
    if (object.structuralPartI18n != null) {
      yield r'structuralPartI18n';
      yield serializers.serialize(
        object.structuralPartI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.representQuantity != null) {
      yield r'representQuantity';
      yield serializers.serialize(
        object.representQuantity,
        specifiedType: const FullType(String),
      );
    }
    if (object.representQuantityI18n != null) {
      yield r'representQuantityI18n';
      yield serializers.serialize(
        object.representQuantityI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.sampleQuantity != null) {
      yield r'sampleQuantity';
      yield serializers.serialize(
        object.sampleQuantity,
        specifiedType: const FullType(String),
      );
    }
    if (object.sampleQuantityI18n != null) {
      yield r'sampleQuantityI18n';
      yield serializers.serialize(
        object.sampleQuantityI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.batchNumber != null) {
      yield r'batchNumber';
      yield serializers.serialize(
        object.batchNumber,
        specifiedType: const FullType(String),
      );
    }
    if (object.supplyUnit != null) {
      yield r'supplyUnit';
      yield serializers.serialize(
        object.supplyUnit,
        specifiedType: const FullType(String),
      );
    }
    if (object.supplyUnitI18n != null) {
      yield r'supplyUnitI18n';
      yield serializers.serialize(
        object.supplyUnitI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.arrivalDate != null) {
      yield r'arrivalDate';
      yield serializers.serialize(
        object.arrivalDate,
        specifiedType: const FullType(String),
      );
    }
    if (object.samplingDate != null) {
      yield r'samplingDate';
      yield serializers.serialize(
        object.samplingDate,
        specifiedType: const FullType(String),
      );
    }
    yield r'ext';
    yield serializers.serialize(
      object.ext,
      specifiedType: const FullType(BuiltMap, [
        FullType(String),
        FullType(String),
      ]),
    );
    if (object.remark != null) {
      yield r'remark';
      yield serializers.serialize(
        object.remark,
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
    Sample object, {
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
    required SampleBuilder result,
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
        case r'receiptId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.receiptId = valueDes;
          break;
        case r'sampleCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sampleCode = valueDes;
          break;
        case r'sampleName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sampleName = valueDes;
          break;
        case r'sampleNameI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.sampleNameI18n.replace(valueDes);
          break;
        case r'model':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.model = valueDes;
          break;
        case r'specification':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.specification = valueDes;
          break;
        case r'specificationI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.specificationI18n.replace(valueDes);
          break;
        case r'grade':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.grade = valueDes;
          break;
        case r'brand':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.brand = valueDes;
          break;
        case r'manufacturer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.manufacturer = valueDes;
          break;
        case r'manufacturerI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.manufacturerI18n.replace(valueDes);
          break;
        case r'structuralPart':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.structuralPart = valueDes;
          break;
        case r'structuralPartI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.structuralPartI18n.replace(valueDes);
          break;
        case r'representQuantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.representQuantity = valueDes;
          break;
        case r'representQuantityI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.representQuantityI18n.replace(valueDes);
          break;
        case r'sampleQuantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sampleQuantity = valueDes;
          break;
        case r'sampleQuantityI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.sampleQuantityI18n.replace(valueDes);
          break;
        case r'batchNumber':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.batchNumber = valueDes;
          break;
        case r'supplyUnit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.supplyUnit = valueDes;
          break;
        case r'supplyUnitI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.supplyUnitI18n.replace(valueDes);
          break;
        case r'arrivalDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.arrivalDate = valueDes;
          break;
        case r'samplingDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.samplingDate = valueDes;
          break;
        case r'ext':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>;
          result.ext.replace(valueDes);
          break;
        case r'remark':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.remark = valueDes;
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
  Sample deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SampleBuilder();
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
