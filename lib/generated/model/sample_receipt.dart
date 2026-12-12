//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lab_management_system_flutter/generated/model/receipt_result.dart';
import 'package:lab_management_system_flutter/generated/model/flow_history_entry.dart';
import 'package:lab_management_system_flutter/generated/model/flow_status.dart';
import 'package:lab_management_system_flutter/generated/model/retest_mode.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sample_receipt.g.dart';

/// 接样单（M03 流程主实体，试验流程 8 阶段状态机 + 报告字段并入）
///
/// Properties:
/// * [id] - 接样单 ID
/// * [tenantId] - 租户 ID
/// * [contractId] - 所属合同 ID（逻辑 FK → contracts）
/// * [commissionCode] - 委托编号
/// * [commissionDate] - 委托日期
/// * [commissionRegisterCode] - 委托登记编号
/// * [commissionRegisterDate] - 委托登记日期
/// * [categoryCode] - 检测类别 code（逻辑引用 M06 报告名称，不强制）
/// * [projectName] - 工程名称
/// * [clientUnit] - 委托单位
/// * [buildingUnit] - 建设单位
/// * [supervisorUnit] - 监理单位
/// * [constructionUnit] - 施工单位
/// * [witnessUnit] - 见证单位
/// * [samplingLocation] - 取样地点
/// * [witness] - 见证人
/// * [witnessPhone] - 见证人电话
/// * [inspector] - 取样人
/// * [inspectorPhone] - 取样人电话
/// * [receivedBy] - 接样人
/// * [sampleSource] - 样品来源
/// * [testCategory] - 检测类别（业务分类文案）
/// * [testEnvironment] - 检测环境
/// * [mainEquipment] - 主要设备
/// * [testOperator] - 检测人员
/// * [testStartDate] - 检测开始日期
/// * [testEndDate] - 检测结束日期
/// * [originalRecordNo] - 原始记录编号
/// * [retestMode] - 复验方式
/// * [remark] - 备注
/// * [judgmentBasis] - 判定依据标准 code 数组
/// * [testingBasis] - 检测依据标准 code 数组
/// * [testParameters] - 检测参数 code 数组
/// * [flowStatus] - 试验流程状态（8 阶段状态机）
/// * [flowHistory] - 流程历史（动作流水，append-only）
/// * [lastSubmittedBy] - 最近一次提交人
/// * [assigneeId] - 检测任务负责人 ID
/// * [assigneeName] - 检测任务负责人姓名
/// * [plannedTestDate] - 计划检测日期
/// * [reportCode] - 报告编号
/// * [reportDate] - 报告日期
/// * [conclusion] - 报告结论
/// * [result] - 检测结果（通过/不通过/未评定）
/// * [issuedAt] - 报告签发时间
/// * [createdAt] - 创建时间
/// * [updatedAt] - 更新时间
@BuiltValue()
abstract class SampleReceipt
    implements Built<SampleReceipt, SampleReceiptBuilder> {
  /// 接样单 ID
  @BuiltValueField(wireName: r'id')
  String get id;

  /// 租户 ID
  @BuiltValueField(wireName: r'tenantId')
  String get tenantId;

  /// 所属合同 ID（逻辑 FK → contracts）
  @BuiltValueField(wireName: r'contractId')
  String get contractId;

  /// 委托编号
  @BuiltValueField(wireName: r'commissionCode')
  String get commissionCode;

  /// 委托日期
  @BuiltValueField(wireName: r'commissionDate')
  String get commissionDate;

  /// 委托登记编号
  @BuiltValueField(wireName: r'commissionRegisterCode')
  String? get commissionRegisterCode;

  /// 委托登记日期
  @BuiltValueField(wireName: r'commissionRegisterDate')
  String? get commissionRegisterDate;

  /// 检测类别 code（逻辑引用 M06 报告名称，不强制）
  @BuiltValueField(wireName: r'categoryCode')
  String get categoryCode;

  /// 工程名称
  @BuiltValueField(wireName: r'projectName')
  String? get projectName;

  /// 委托单位
  @BuiltValueField(wireName: r'clientUnit')
  String? get clientUnit;

  /// 建设单位
  @BuiltValueField(wireName: r'buildingUnit')
  String? get buildingUnit;

  /// 监理单位
  @BuiltValueField(wireName: r'supervisorUnit')
  String? get supervisorUnit;

  /// 施工单位
  @BuiltValueField(wireName: r'constructionUnit')
  String? get constructionUnit;

  /// 见证单位
  @BuiltValueField(wireName: r'witnessUnit')
  String? get witnessUnit;

  /// 取样地点
  @BuiltValueField(wireName: r'samplingLocation')
  String? get samplingLocation;

  /// 见证人
  @BuiltValueField(wireName: r'witness')
  String? get witness;

  /// 见证人电话
  @BuiltValueField(wireName: r'witnessPhone')
  String? get witnessPhone;

  /// 取样人
  @BuiltValueField(wireName: r'inspector')
  String? get inspector;

  /// 取样人电话
  @BuiltValueField(wireName: r'inspectorPhone')
  String? get inspectorPhone;

  /// 接样人
  @BuiltValueField(wireName: r'receivedBy')
  String get receivedBy;

  /// 样品来源
  @BuiltValueField(wireName: r'sampleSource')
  String get sampleSource;

  /// 检测类别（业务分类文案）
  @BuiltValueField(wireName: r'testCategory')
  String get testCategory;

  /// 检测环境
  @BuiltValueField(wireName: r'testEnvironment')
  String? get testEnvironment;

  /// 主要设备
  @BuiltValueField(wireName: r'mainEquipment')
  String? get mainEquipment;

  /// 检测人员
  @BuiltValueField(wireName: r'testOperator')
  String? get testOperator;

  /// 检测开始日期
  @BuiltValueField(wireName: r'testStartDate')
  String? get testStartDate;

  /// 检测结束日期
  @BuiltValueField(wireName: r'testEndDate')
  String? get testEndDate;

  /// 原始记录编号
  @BuiltValueField(wireName: r'originalRecordNo')
  String? get originalRecordNo;

  /// 复验方式
  @BuiltValueField(wireName: r'retestMode')
  RetestMode? get retestMode;
  // enum retestModeEnum {  none,  double,  original,  };

  /// 备注
  @BuiltValueField(wireName: r'remark')
  String? get remark;

  /// 判定依据标准 code 数组
  @BuiltValueField(wireName: r'judgmentBasis')
  BuiltList<String>? get judgmentBasis;

  /// 检测依据标准 code 数组
  @BuiltValueField(wireName: r'testingBasis')
  BuiltList<String>? get testingBasis;

  /// 检测参数 code 数组
  @BuiltValueField(wireName: r'testParameters')
  BuiltList<String>? get testParameters;

  /// 试验流程状态（8 阶段状态机）
  @BuiltValueField(wireName: r'flowStatus')
  FlowStatus get flowStatus;
  // enum flowStatusEnum {  receiving,  task_assignment,  data_entry,  review,  approval,  issuance,  archived,  completed,  };

  /// 流程历史（动作流水，append-only）
  @BuiltValueField(wireName: r'flowHistory')
  BuiltList<FlowHistoryEntry> get flowHistory;

  /// 最近一次提交人
  @BuiltValueField(wireName: r'lastSubmittedBy')
  String? get lastSubmittedBy;

  /// 检测任务负责人 ID
  @BuiltValueField(wireName: r'assigneeId')
  String? get assigneeId;

  /// 检测任务负责人姓名
  @BuiltValueField(wireName: r'assigneeName')
  String? get assigneeName;

  /// 计划检测日期
  @BuiltValueField(wireName: r'plannedTestDate')
  String? get plannedTestDate;

  /// 报告编号
  @BuiltValueField(wireName: r'reportCode')
  String? get reportCode;

  /// 报告日期
  @BuiltValueField(wireName: r'reportDate')
  String? get reportDate;

  /// 报告结论
  @BuiltValueField(wireName: r'conclusion')
  String? get conclusion;

  /// 检测结果（通过/不通过/未评定）
  @BuiltValueField(wireName: r'result')
  ReceiptResult? get result;
  // enum resultEnum {  pass,  fail,  ,  };

  /// 报告签发时间
  @BuiltValueField(wireName: r'issuedAt')
  String? get issuedAt;

  /// 创建时间
  @BuiltValueField(wireName: r'createdAt')
  String get createdAt;

  /// 更新时间
  @BuiltValueField(wireName: r'updatedAt')
  String get updatedAt;

  SampleReceipt._();

  factory SampleReceipt([void updates(SampleReceiptBuilder b)]) =
      _$SampleReceipt;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SampleReceiptBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SampleReceipt> get serializer =>
      _$SampleReceiptSerializer();
}

class _$SampleReceiptSerializer implements PrimitiveSerializer<SampleReceipt> {
  @override
  final Iterable<Type> types = const [SampleReceipt, _$SampleReceipt];

  @override
  final String wireName = r'SampleReceipt';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SampleReceipt object, {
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
    yield r'contractId';
    yield serializers.serialize(
      object.contractId,
      specifiedType: const FullType(String),
    );
    yield r'commissionCode';
    yield serializers.serialize(
      object.commissionCode,
      specifiedType: const FullType(String),
    );
    yield r'commissionDate';
    yield serializers.serialize(
      object.commissionDate,
      specifiedType: const FullType(String),
    );
    if (object.commissionRegisterCode != null) {
      yield r'commissionRegisterCode';
      yield serializers.serialize(
        object.commissionRegisterCode,
        specifiedType: const FullType(String),
      );
    }
    if (object.commissionRegisterDate != null) {
      yield r'commissionRegisterDate';
      yield serializers.serialize(
        object.commissionRegisterDate,
        specifiedType: const FullType(String),
      );
    }
    yield r'categoryCode';
    yield serializers.serialize(
      object.categoryCode,
      specifiedType: const FullType(String),
    );
    if (object.projectName != null) {
      yield r'projectName';
      yield serializers.serialize(
        object.projectName,
        specifiedType: const FullType(String),
      );
    }
    if (object.clientUnit != null) {
      yield r'clientUnit';
      yield serializers.serialize(
        object.clientUnit,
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
    if (object.supervisorUnit != null) {
      yield r'supervisorUnit';
      yield serializers.serialize(
        object.supervisorUnit,
        specifiedType: const FullType(String),
      );
    }
    if (object.constructionUnit != null) {
      yield r'constructionUnit';
      yield serializers.serialize(
        object.constructionUnit,
        specifiedType: const FullType(String),
      );
    }
    if (object.witnessUnit != null) {
      yield r'witnessUnit';
      yield serializers.serialize(
        object.witnessUnit,
        specifiedType: const FullType(String),
      );
    }
    if (object.samplingLocation != null) {
      yield r'samplingLocation';
      yield serializers.serialize(
        object.samplingLocation,
        specifiedType: const FullType(String),
      );
    }
    if (object.witness != null) {
      yield r'witness';
      yield serializers.serialize(
        object.witness,
        specifiedType: const FullType(String),
      );
    }
    if (object.witnessPhone != null) {
      yield r'witnessPhone';
      yield serializers.serialize(
        object.witnessPhone,
        specifiedType: const FullType(String),
      );
    }
    if (object.inspector != null) {
      yield r'inspector';
      yield serializers.serialize(
        object.inspector,
        specifiedType: const FullType(String),
      );
    }
    if (object.inspectorPhone != null) {
      yield r'inspectorPhone';
      yield serializers.serialize(
        object.inspectorPhone,
        specifiedType: const FullType(String),
      );
    }
    yield r'receivedBy';
    yield serializers.serialize(
      object.receivedBy,
      specifiedType: const FullType(String),
    );
    yield r'sampleSource';
    yield serializers.serialize(
      object.sampleSource,
      specifiedType: const FullType(String),
    );
    yield r'testCategory';
    yield serializers.serialize(
      object.testCategory,
      specifiedType: const FullType(String),
    );
    if (object.testEnvironment != null) {
      yield r'testEnvironment';
      yield serializers.serialize(
        object.testEnvironment,
        specifiedType: const FullType(String),
      );
    }
    if (object.mainEquipment != null) {
      yield r'mainEquipment';
      yield serializers.serialize(
        object.mainEquipment,
        specifiedType: const FullType(String),
      );
    }
    if (object.testOperator != null) {
      yield r'testOperator';
      yield serializers.serialize(
        object.testOperator,
        specifiedType: const FullType(String),
      );
    }
    if (object.testStartDate != null) {
      yield r'testStartDate';
      yield serializers.serialize(
        object.testStartDate,
        specifiedType: const FullType(String),
      );
    }
    if (object.testEndDate != null) {
      yield r'testEndDate';
      yield serializers.serialize(
        object.testEndDate,
        specifiedType: const FullType(String),
      );
    }
    if (object.originalRecordNo != null) {
      yield r'originalRecordNo';
      yield serializers.serialize(
        object.originalRecordNo,
        specifiedType: const FullType(String),
      );
    }
    if (object.retestMode != null) {
      yield r'retestMode';
      yield serializers.serialize(
        object.retestMode,
        specifiedType: const FullType(RetestMode),
      );
    }
    if (object.remark != null) {
      yield r'remark';
      yield serializers.serialize(
        object.remark,
        specifiedType: const FullType(String),
      );
    }
    if (object.judgmentBasis != null) {
      yield r'judgmentBasis';
      yield serializers.serialize(
        object.judgmentBasis,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.testingBasis != null) {
      yield r'testingBasis';
      yield serializers.serialize(
        object.testingBasis,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.testParameters != null) {
      yield r'testParameters';
      yield serializers.serialize(
        object.testParameters,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    yield r'flowStatus';
    yield serializers.serialize(
      object.flowStatus,
      specifiedType: const FullType(FlowStatus),
    );
    yield r'flowHistory';
    yield serializers.serialize(
      object.flowHistory,
      specifiedType: const FullType(BuiltList, [FullType(FlowHistoryEntry)]),
    );
    if (object.lastSubmittedBy != null) {
      yield r'lastSubmittedBy';
      yield serializers.serialize(
        object.lastSubmittedBy,
        specifiedType: const FullType(String),
      );
    }
    if (object.assigneeId != null) {
      yield r'assigneeId';
      yield serializers.serialize(
        object.assigneeId,
        specifiedType: const FullType(String),
      );
    }
    if (object.assigneeName != null) {
      yield r'assigneeName';
      yield serializers.serialize(
        object.assigneeName,
        specifiedType: const FullType(String),
      );
    }
    if (object.plannedTestDate != null) {
      yield r'plannedTestDate';
      yield serializers.serialize(
        object.plannedTestDate,
        specifiedType: const FullType(String),
      );
    }
    if (object.reportCode != null) {
      yield r'reportCode';
      yield serializers.serialize(
        object.reportCode,
        specifiedType: const FullType(String),
      );
    }
    if (object.reportDate != null) {
      yield r'reportDate';
      yield serializers.serialize(
        object.reportDate,
        specifiedType: const FullType(String),
      );
    }
    if (object.conclusion != null) {
      yield r'conclusion';
      yield serializers.serialize(
        object.conclusion,
        specifiedType: const FullType(String),
      );
    }
    if (object.result != null) {
      yield r'result';
      yield serializers.serialize(
        object.result,
        specifiedType: const FullType(ReceiptResult),
      );
    }
    if (object.issuedAt != null) {
      yield r'issuedAt';
      yield serializers.serialize(
        object.issuedAt,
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
    SampleReceipt object, {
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
    required SampleReceiptBuilder result,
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
        case r'contractId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.contractId = valueDes;
          break;
        case r'commissionCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.commissionCode = valueDes;
          break;
        case r'commissionDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.commissionDate = valueDes;
          break;
        case r'commissionRegisterCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.commissionRegisterCode = valueDes;
          break;
        case r'commissionRegisterDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.commissionRegisterDate = valueDes;
          break;
        case r'categoryCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.categoryCode = valueDes;
          break;
        case r'projectName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.projectName = valueDes;
          break;
        case r'clientUnit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.clientUnit = valueDes;
          break;
        case r'buildingUnit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.buildingUnit = valueDes;
          break;
        case r'supervisorUnit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.supervisorUnit = valueDes;
          break;
        case r'constructionUnit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.constructionUnit = valueDes;
          break;
        case r'witnessUnit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.witnessUnit = valueDes;
          break;
        case r'samplingLocation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.samplingLocation = valueDes;
          break;
        case r'witness':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.witness = valueDes;
          break;
        case r'witnessPhone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.witnessPhone = valueDes;
          break;
        case r'inspector':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.inspector = valueDes;
          break;
        case r'inspectorPhone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.inspectorPhone = valueDes;
          break;
        case r'receivedBy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.receivedBy = valueDes;
          break;
        case r'sampleSource':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sampleSource = valueDes;
          break;
        case r'testCategory':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.testCategory = valueDes;
          break;
        case r'testEnvironment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.testEnvironment = valueDes;
          break;
        case r'mainEquipment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.mainEquipment = valueDes;
          break;
        case r'testOperator':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.testOperator = valueDes;
          break;
        case r'testStartDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.testStartDate = valueDes;
          break;
        case r'testEndDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.testEndDate = valueDes;
          break;
        case r'originalRecordNo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.originalRecordNo = valueDes;
          break;
        case r'retestMode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(RetestMode),
          ) as RetestMode?;
          if (valueDes == null) continue;
          result.retestMode = valueDes;
          break;
        case r'remark':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.remark = valueDes;
          break;
        case r'judgmentBasis':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [
              FullType(String),
            ]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.judgmentBasis.replace(valueDes);
          break;
        case r'testingBasis':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [
              FullType(String),
            ]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.testingBasis.replace(valueDes);
          break;
        case r'testParameters':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [
              FullType(String),
            ]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.testParameters.replace(valueDes);
          break;
        case r'flowStatus':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(FlowStatus),
          ) as FlowStatus;
          result.flowStatus = valueDes;
          break;
        case r'flowHistory':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [
              FullType(FlowHistoryEntry),
            ]),
          ) as BuiltList<FlowHistoryEntry>;
          result.flowHistory.replace(valueDes);
          break;
        case r'lastSubmittedBy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.lastSubmittedBy = valueDes;
          break;
        case r'assigneeId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.assigneeId = valueDes;
          break;
        case r'assigneeName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.assigneeName = valueDes;
          break;
        case r'plannedTestDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.plannedTestDate = valueDes;
          break;
        case r'reportCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reportCode = valueDes;
          break;
        case r'reportDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reportDate = valueDes;
          break;
        case r'conclusion':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.conclusion = valueDes;
          break;
        case r'result':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ReceiptResult),
          ) as ReceiptResult?;
          if (valueDes == null) continue;
          result.result = valueDes;
          break;
        case r'issuedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.issuedAt = valueDes;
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
  SampleReceipt deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SampleReceiptBuilder();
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
