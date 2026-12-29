//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lab_management_system_flutter/generated/model/contract_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contract.g.dart';

/// 检测委托合同（M02 委托登记主实体）
///
/// Properties:
/// * [id] - 合同 ID
/// * [tenantId] - 租户 ID
/// * [contractCode] - 合同编号
/// * [clientUnit] - 委托单位
/// * [clientUnitI18n] - 委托单位五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；可空=未灌译文回落基列）
/// * [projectName] - 工程名称
/// * [projectNameI18n] - 工程名称五语孪生（refdata-i18n ①）
/// * [projectLocation] - 工程地点
/// * [projectLocationI18n] - 工程地点五语孪生（refdata-i18n ①）
/// * [constructionUnit] - 施工单位
/// * [constructionUnitI18n] - 施工单位五语孪生（refdata-i18n ①）
/// * [inspectionSpecialtyCode] - 检测专项 code（逻辑引用 M06 检测专项，不强制）
/// * [buildingUnit] - 建设单位
/// * [buildingUnitI18n] - 建设单位五语孪生（refdata-i18n ①）
/// * [supervisorUnit] - 监理单位
/// * [supervisorUnitI18n] - 监理单位五语孪生（refdata-i18n ①）
/// * [inspectionPerson] - 送样人员
/// * [inspectionPersonI18n] - 送样人员五语孪生（refdata-i18n ①）
/// * [inspectionPhone] - 送样人员电话
/// * [witnessUnit] - 见证单位
/// * [witnessUnitI18n] - 见证单位五语孪生（refdata-i18n ①）
/// * [witness] - 见证人
/// * [witnessI18n] - 见证人五语孪生（refdata-i18n ①）
/// * [witnessPhone] - 见证人电话
/// * [contactPerson] - 联系人
/// * [contactPersonI18n] - 联系人五语孪生（refdata-i18n ①）
/// * [contactPhone] - 联系电话
/// * [entrustedDate] - 签订日期
/// * [status] - 合同状态
/// * [createdAt] - 创建时间
/// * [updatedAt] - 更新时间
@BuiltValue()
abstract class Contract implements Built<Contract, ContractBuilder> {
  /// 合同 ID
  @BuiltValueField(wireName: r'id')
  String get id;

  /// 租户 ID
  @BuiltValueField(wireName: r'tenantId')
  String get tenantId;

  /// 合同编号
  @BuiltValueField(wireName: r'contractCode')
  String get contractCode;

  /// 委托单位
  @BuiltValueField(wireName: r'clientUnit')
  String get clientUnit;

  /// 委托单位五语孪生（refdata-i18n ①数据孪生：键=locale（en/zh-TW/ja/de/es），值=译文；可空=未灌译文回落基列）
  @BuiltValueField(wireName: r'clientUnitI18n')
  BuiltMap<String, String>? get clientUnitI18n;

  /// 工程名称
  @BuiltValueField(wireName: r'projectName')
  String get projectName;

  /// 工程名称五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'projectNameI18n')
  BuiltMap<String, String>? get projectNameI18n;

  /// 工程地点
  @BuiltValueField(wireName: r'projectLocation')
  String? get projectLocation;

  /// 工程地点五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'projectLocationI18n')
  BuiltMap<String, String>? get projectLocationI18n;

  /// 施工单位
  @BuiltValueField(wireName: r'constructionUnit')
  String get constructionUnit;

  /// 施工单位五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'constructionUnitI18n')
  BuiltMap<String, String>? get constructionUnitI18n;

  /// 检测专项 code（逻辑引用 M06 检测专项，不强制）
  @BuiltValueField(wireName: r'inspectionSpecialtyCode')
  String? get inspectionSpecialtyCode;

  /// 建设单位
  @BuiltValueField(wireName: r'buildingUnit')
  String? get buildingUnit;

  /// 建设单位五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'buildingUnitI18n')
  BuiltMap<String, String>? get buildingUnitI18n;

  /// 监理单位
  @BuiltValueField(wireName: r'supervisorUnit')
  String? get supervisorUnit;

  /// 监理单位五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'supervisorUnitI18n')
  BuiltMap<String, String>? get supervisorUnitI18n;

  /// 送样人员
  @BuiltValueField(wireName: r'inspectionPerson')
  String? get inspectionPerson;

  /// 送样人员五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'inspectionPersonI18n')
  BuiltMap<String, String>? get inspectionPersonI18n;

  /// 送样人员电话
  @BuiltValueField(wireName: r'inspectionPhone')
  String? get inspectionPhone;

  /// 见证单位
  @BuiltValueField(wireName: r'witnessUnit')
  String get witnessUnit;

  /// 见证单位五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'witnessUnitI18n')
  BuiltMap<String, String>? get witnessUnitI18n;

  /// 见证人
  @BuiltValueField(wireName: r'witness')
  String get witness;

  /// 见证人五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'witnessI18n')
  BuiltMap<String, String>? get witnessI18n;

  /// 见证人电话
  @BuiltValueField(wireName: r'witnessPhone')
  String? get witnessPhone;

  /// 联系人
  @BuiltValueField(wireName: r'contactPerson')
  String? get contactPerson;

  /// 联系人五语孪生（refdata-i18n ①）
  @BuiltValueField(wireName: r'contactPersonI18n')
  BuiltMap<String, String>? get contactPersonI18n;

  /// 联系电话
  @BuiltValueField(wireName: r'contactPhone')
  String? get contactPhone;

  /// 签订日期
  @BuiltValueField(wireName: r'entrustedDate')
  String? get entrustedDate;

  /// 合同状态
  @BuiltValueField(wireName: r'status')
  ContractStatus get status;
  // enum statusEnum {  active,  archived,  };

  /// 创建时间
  @BuiltValueField(wireName: r'createdAt')
  String get createdAt;

  /// 更新时间
  @BuiltValueField(wireName: r'updatedAt')
  String get updatedAt;

  Contract._();

  factory Contract([void updates(ContractBuilder b)]) = _$Contract;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContractBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Contract> get serializer => _$ContractSerializer();
}

class _$ContractSerializer implements PrimitiveSerializer<Contract> {
  @override
  final Iterable<Type> types = const [Contract, _$Contract];

  @override
  final String wireName = r'Contract';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Contract object, {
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
    yield r'contractCode';
    yield serializers.serialize(
      object.contractCode,
      specifiedType: const FullType(String),
    );
    yield r'clientUnit';
    yield serializers.serialize(
      object.clientUnit,
      specifiedType: const FullType(String),
    );
    if (object.clientUnitI18n != null) {
      yield r'clientUnitI18n';
      yield serializers.serialize(
        object.clientUnitI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    yield r'projectName';
    yield serializers.serialize(
      object.projectName,
      specifiedType: const FullType(String),
    );
    if (object.projectNameI18n != null) {
      yield r'projectNameI18n';
      yield serializers.serialize(
        object.projectNameI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.projectLocation != null) {
      yield r'projectLocation';
      yield serializers.serialize(
        object.projectLocation,
        specifiedType: const FullType(String),
      );
    }
    if (object.projectLocationI18n != null) {
      yield r'projectLocationI18n';
      yield serializers.serialize(
        object.projectLocationI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    yield r'constructionUnit';
    yield serializers.serialize(
      object.constructionUnit,
      specifiedType: const FullType(String),
    );
    if (object.constructionUnitI18n != null) {
      yield r'constructionUnitI18n';
      yield serializers.serialize(
        object.constructionUnitI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.inspectionSpecialtyCode != null) {
      yield r'inspectionSpecialtyCode';
      yield serializers.serialize(
        object.inspectionSpecialtyCode,
        specifiedType: const FullType(String),
      );
    }
    if (object.buildingUnit != null) {
      yield r'buildingUnit';
      yield serializers.serialize(
        object.buildingUnit,
        specifiedType: const FullType(String),
      );
    }
    if (object.buildingUnitI18n != null) {
      yield r'buildingUnitI18n';
      yield serializers.serialize(
        object.buildingUnitI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.supervisorUnit != null) {
      yield r'supervisorUnit';
      yield serializers.serialize(
        object.supervisorUnit,
        specifiedType: const FullType(String),
      );
    }
    if (object.supervisorUnitI18n != null) {
      yield r'supervisorUnitI18n';
      yield serializers.serialize(
        object.supervisorUnitI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.inspectionPerson != null) {
      yield r'inspectionPerson';
      yield serializers.serialize(
        object.inspectionPerson,
        specifiedType: const FullType(String),
      );
    }
    if (object.inspectionPersonI18n != null) {
      yield r'inspectionPersonI18n';
      yield serializers.serialize(
        object.inspectionPersonI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.inspectionPhone != null) {
      yield r'inspectionPhone';
      yield serializers.serialize(
        object.inspectionPhone,
        specifiedType: const FullType(String),
      );
    }
    yield r'witnessUnit';
    yield serializers.serialize(
      object.witnessUnit,
      specifiedType: const FullType(String),
    );
    if (object.witnessUnitI18n != null) {
      yield r'witnessUnitI18n';
      yield serializers.serialize(
        object.witnessUnitI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    yield r'witness';
    yield serializers.serialize(
      object.witness,
      specifiedType: const FullType(String),
    );
    if (object.witnessI18n != null) {
      yield r'witnessI18n';
      yield serializers.serialize(
        object.witnessI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.witnessPhone != null) {
      yield r'witnessPhone';
      yield serializers.serialize(
        object.witnessPhone,
        specifiedType: const FullType(String),
      );
    }
    if (object.contactPerson != null) {
      yield r'contactPerson';
      yield serializers.serialize(
        object.contactPerson,
        specifiedType: const FullType(String),
      );
    }
    if (object.contactPersonI18n != null) {
      yield r'contactPersonI18n';
      yield serializers.serialize(
        object.contactPersonI18n,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(String),
        ]),
      );
    }
    if (object.contactPhone != null) {
      yield r'contactPhone';
      yield serializers.serialize(
        object.contactPhone,
        specifiedType: const FullType(String),
      );
    }
    if (object.entrustedDate != null) {
      yield r'entrustedDate';
      yield serializers.serialize(
        object.entrustedDate,
        specifiedType: const FullType(String),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(ContractStatus),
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
    Contract object, {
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
    required ContractBuilder result,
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
        case r'contractCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.contractCode = valueDes;
          break;
        case r'clientUnit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.clientUnit = valueDes;
          break;
        case r'clientUnitI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.clientUnitI18n.replace(valueDes);
          break;
        case r'projectName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.projectName = valueDes;
          break;
        case r'projectNameI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.projectNameI18n.replace(valueDes);
          break;
        case r'projectLocation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.projectLocation = valueDes;
          break;
        case r'projectLocationI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.projectLocationI18n.replace(valueDes);
          break;
        case r'constructionUnit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.constructionUnit = valueDes;
          break;
        case r'constructionUnitI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.constructionUnitI18n.replace(valueDes);
          break;
        case r'inspectionSpecialtyCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.inspectionSpecialtyCode = valueDes;
          break;
        case r'buildingUnit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.buildingUnit = valueDes;
          break;
        case r'buildingUnitI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.buildingUnitI18n.replace(valueDes);
          break;
        case r'supervisorUnit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.supervisorUnit = valueDes;
          break;
        case r'supervisorUnitI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.supervisorUnitI18n.replace(valueDes);
          break;
        case r'inspectionPerson':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.inspectionPerson = valueDes;
          break;
        case r'inspectionPersonI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.inspectionPersonI18n.replace(valueDes);
          break;
        case r'inspectionPhone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.inspectionPhone = valueDes;
          break;
        case r'witnessUnit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.witnessUnit = valueDes;
          break;
        case r'witnessUnitI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.witnessUnitI18n.replace(valueDes);
          break;
        case r'witness':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.witness = valueDes;
          break;
        case r'witnessI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.witnessI18n.replace(valueDes);
          break;
        case r'witnessPhone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.witnessPhone = valueDes;
          break;
        case r'contactPerson':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.contactPerson = valueDes;
          break;
        case r'contactPersonI18n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.contactPersonI18n.replace(valueDes);
          break;
        case r'contactPhone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.contactPhone = valueDes;
          break;
        case r'entrustedDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.entrustedDate = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ContractStatus),
          ) as ContractStatus;
          result.status = valueDes;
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
  Contract deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContractBuilder();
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
