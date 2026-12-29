// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sample_receipt.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SampleReceipt extends SampleReceipt {
  @override
  final String id;
  @override
  final String tenantId;
  @override
  final String contractId;
  @override
  final String commissionCode;
  @override
  final String commissionDate;
  @override
  final String? commissionRegisterCode;
  @override
  final String? commissionRegisterDate;
  @override
  final String categoryCode;
  @override
  final String? projectName;
  @override
  final BuiltMap<String, String>? projectNameI18n;
  @override
  final String? clientUnit;
  @override
  final BuiltMap<String, String>? clientUnitI18n;
  @override
  final String? buildingUnit;
  @override
  final BuiltMap<String, String>? buildingUnitI18n;
  @override
  final String? supervisorUnit;
  @override
  final BuiltMap<String, String>? supervisorUnitI18n;
  @override
  final String? constructionUnit;
  @override
  final BuiltMap<String, String>? constructionUnitI18n;
  @override
  final String? witnessUnit;
  @override
  final BuiltMap<String, String>? witnessUnitI18n;
  @override
  final String? samplingLocation;
  @override
  final BuiltMap<String, String>? samplingLocationI18n;
  @override
  final String? witness;
  @override
  final BuiltMap<String, String>? witnessI18n;
  @override
  final String? witnessPhone;
  @override
  final String? inspector;
  @override
  final BuiltMap<String, String>? inspectorI18n;
  @override
  final String? inspectorPhone;
  @override
  final String receivedBy;
  @override
  final BuiltMap<String, String>? receivedByI18n;
  @override
  final String sampleSource;
  @override
  final BuiltMap<String, String>? sampleSourceI18n;
  @override
  final String testCategory;
  @override
  final BuiltMap<String, String>? testCategoryI18n;
  @override
  final String? testEnvironment;
  @override
  final BuiltMap<String, String>? testEnvironmentI18n;
  @override
  final String? mainEquipment;
  @override
  final BuiltMap<String, String>? mainEquipmentI18n;
  @override
  final String? testOperator;
  @override
  final BuiltMap<String, String>? testOperatorI18n;
  @override
  final String? testStartDate;
  @override
  final String? testEndDate;
  @override
  final String? originalRecordNo;
  @override
  final RetestMode? retestMode;
  @override
  final String? remark;
  @override
  final BuiltMap<String, String>? remarkI18n;
  @override
  final BuiltList<String>? judgmentBasis;
  @override
  final BuiltList<String>? testingBasis;
  @override
  final BuiltList<String>? testParameters;
  @override
  final FlowStatus flowStatus;
  @override
  final BuiltList<FlowHistoryEntry> flowHistory;
  @override
  final String? lastSubmittedBy;
  @override
  final BuiltMap<String, String>? lastSubmittedByI18n;
  @override
  final String? assigneeId;
  @override
  final String? assigneeName;
  @override
  final BuiltMap<String, String>? assigneeNameI18n;
  @override
  final String? plannedTestDate;
  @override
  final String? reportCode;
  @override
  final String? reportDate;
  @override
  final String? conclusion;
  @override
  final BuiltMap<String, String>? conclusionI18n;
  @override
  final ReceiptResult? result;
  @override
  final String? issuedAt;
  @override
  final String createdAt;
  @override
  final String updatedAt;

  factory _$SampleReceipt([void Function(SampleReceiptBuilder)? updates]) =>
      (SampleReceiptBuilder()..update(updates))._build();

  _$SampleReceipt._({
    required this.id,
    required this.tenantId,
    required this.contractId,
    required this.commissionCode,
    required this.commissionDate,
    this.commissionRegisterCode,
    this.commissionRegisterDate,
    required this.categoryCode,
    this.projectName,
    this.projectNameI18n,
    this.clientUnit,
    this.clientUnitI18n,
    this.buildingUnit,
    this.buildingUnitI18n,
    this.supervisorUnit,
    this.supervisorUnitI18n,
    this.constructionUnit,
    this.constructionUnitI18n,
    this.witnessUnit,
    this.witnessUnitI18n,
    this.samplingLocation,
    this.samplingLocationI18n,
    this.witness,
    this.witnessI18n,
    this.witnessPhone,
    this.inspector,
    this.inspectorI18n,
    this.inspectorPhone,
    required this.receivedBy,
    this.receivedByI18n,
    required this.sampleSource,
    this.sampleSourceI18n,
    required this.testCategory,
    this.testCategoryI18n,
    this.testEnvironment,
    this.testEnvironmentI18n,
    this.mainEquipment,
    this.mainEquipmentI18n,
    this.testOperator,
    this.testOperatorI18n,
    this.testStartDate,
    this.testEndDate,
    this.originalRecordNo,
    this.retestMode,
    this.remark,
    this.remarkI18n,
    this.judgmentBasis,
    this.testingBasis,
    this.testParameters,
    required this.flowStatus,
    required this.flowHistory,
    this.lastSubmittedBy,
    this.lastSubmittedByI18n,
    this.assigneeId,
    this.assigneeName,
    this.assigneeNameI18n,
    this.plannedTestDate,
    this.reportCode,
    this.reportDate,
    this.conclusion,
    this.conclusionI18n,
    this.result,
    this.issuedAt,
    required this.createdAt,
    required this.updatedAt,
  }) : super._();
  @override
  SampleReceipt rebuild(void Function(SampleReceiptBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SampleReceiptBuilder toBuilder() => SampleReceiptBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SampleReceipt &&
        id == other.id &&
        tenantId == other.tenantId &&
        contractId == other.contractId &&
        commissionCode == other.commissionCode &&
        commissionDate == other.commissionDate &&
        commissionRegisterCode == other.commissionRegisterCode &&
        commissionRegisterDate == other.commissionRegisterDate &&
        categoryCode == other.categoryCode &&
        projectName == other.projectName &&
        projectNameI18n == other.projectNameI18n &&
        clientUnit == other.clientUnit &&
        clientUnitI18n == other.clientUnitI18n &&
        buildingUnit == other.buildingUnit &&
        buildingUnitI18n == other.buildingUnitI18n &&
        supervisorUnit == other.supervisorUnit &&
        supervisorUnitI18n == other.supervisorUnitI18n &&
        constructionUnit == other.constructionUnit &&
        constructionUnitI18n == other.constructionUnitI18n &&
        witnessUnit == other.witnessUnit &&
        witnessUnitI18n == other.witnessUnitI18n &&
        samplingLocation == other.samplingLocation &&
        samplingLocationI18n == other.samplingLocationI18n &&
        witness == other.witness &&
        witnessI18n == other.witnessI18n &&
        witnessPhone == other.witnessPhone &&
        inspector == other.inspector &&
        inspectorI18n == other.inspectorI18n &&
        inspectorPhone == other.inspectorPhone &&
        receivedBy == other.receivedBy &&
        receivedByI18n == other.receivedByI18n &&
        sampleSource == other.sampleSource &&
        sampleSourceI18n == other.sampleSourceI18n &&
        testCategory == other.testCategory &&
        testCategoryI18n == other.testCategoryI18n &&
        testEnvironment == other.testEnvironment &&
        testEnvironmentI18n == other.testEnvironmentI18n &&
        mainEquipment == other.mainEquipment &&
        mainEquipmentI18n == other.mainEquipmentI18n &&
        testOperator == other.testOperator &&
        testOperatorI18n == other.testOperatorI18n &&
        testStartDate == other.testStartDate &&
        testEndDate == other.testEndDate &&
        originalRecordNo == other.originalRecordNo &&
        retestMode == other.retestMode &&
        remark == other.remark &&
        remarkI18n == other.remarkI18n &&
        judgmentBasis == other.judgmentBasis &&
        testingBasis == other.testingBasis &&
        testParameters == other.testParameters &&
        flowStatus == other.flowStatus &&
        flowHistory == other.flowHistory &&
        lastSubmittedBy == other.lastSubmittedBy &&
        lastSubmittedByI18n == other.lastSubmittedByI18n &&
        assigneeId == other.assigneeId &&
        assigneeName == other.assigneeName &&
        assigneeNameI18n == other.assigneeNameI18n &&
        plannedTestDate == other.plannedTestDate &&
        reportCode == other.reportCode &&
        reportDate == other.reportDate &&
        conclusion == other.conclusion &&
        conclusionI18n == other.conclusionI18n &&
        result == other.result &&
        issuedAt == other.issuedAt &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, tenantId.hashCode);
    _$hash = $jc(_$hash, contractId.hashCode);
    _$hash = $jc(_$hash, commissionCode.hashCode);
    _$hash = $jc(_$hash, commissionDate.hashCode);
    _$hash = $jc(_$hash, commissionRegisterCode.hashCode);
    _$hash = $jc(_$hash, commissionRegisterDate.hashCode);
    _$hash = $jc(_$hash, categoryCode.hashCode);
    _$hash = $jc(_$hash, projectName.hashCode);
    _$hash = $jc(_$hash, projectNameI18n.hashCode);
    _$hash = $jc(_$hash, clientUnit.hashCode);
    _$hash = $jc(_$hash, clientUnitI18n.hashCode);
    _$hash = $jc(_$hash, buildingUnit.hashCode);
    _$hash = $jc(_$hash, buildingUnitI18n.hashCode);
    _$hash = $jc(_$hash, supervisorUnit.hashCode);
    _$hash = $jc(_$hash, supervisorUnitI18n.hashCode);
    _$hash = $jc(_$hash, constructionUnit.hashCode);
    _$hash = $jc(_$hash, constructionUnitI18n.hashCode);
    _$hash = $jc(_$hash, witnessUnit.hashCode);
    _$hash = $jc(_$hash, witnessUnitI18n.hashCode);
    _$hash = $jc(_$hash, samplingLocation.hashCode);
    _$hash = $jc(_$hash, samplingLocationI18n.hashCode);
    _$hash = $jc(_$hash, witness.hashCode);
    _$hash = $jc(_$hash, witnessI18n.hashCode);
    _$hash = $jc(_$hash, witnessPhone.hashCode);
    _$hash = $jc(_$hash, inspector.hashCode);
    _$hash = $jc(_$hash, inspectorI18n.hashCode);
    _$hash = $jc(_$hash, inspectorPhone.hashCode);
    _$hash = $jc(_$hash, receivedBy.hashCode);
    _$hash = $jc(_$hash, receivedByI18n.hashCode);
    _$hash = $jc(_$hash, sampleSource.hashCode);
    _$hash = $jc(_$hash, sampleSourceI18n.hashCode);
    _$hash = $jc(_$hash, testCategory.hashCode);
    _$hash = $jc(_$hash, testCategoryI18n.hashCode);
    _$hash = $jc(_$hash, testEnvironment.hashCode);
    _$hash = $jc(_$hash, testEnvironmentI18n.hashCode);
    _$hash = $jc(_$hash, mainEquipment.hashCode);
    _$hash = $jc(_$hash, mainEquipmentI18n.hashCode);
    _$hash = $jc(_$hash, testOperator.hashCode);
    _$hash = $jc(_$hash, testOperatorI18n.hashCode);
    _$hash = $jc(_$hash, testStartDate.hashCode);
    _$hash = $jc(_$hash, testEndDate.hashCode);
    _$hash = $jc(_$hash, originalRecordNo.hashCode);
    _$hash = $jc(_$hash, retestMode.hashCode);
    _$hash = $jc(_$hash, remark.hashCode);
    _$hash = $jc(_$hash, remarkI18n.hashCode);
    _$hash = $jc(_$hash, judgmentBasis.hashCode);
    _$hash = $jc(_$hash, testingBasis.hashCode);
    _$hash = $jc(_$hash, testParameters.hashCode);
    _$hash = $jc(_$hash, flowStatus.hashCode);
    _$hash = $jc(_$hash, flowHistory.hashCode);
    _$hash = $jc(_$hash, lastSubmittedBy.hashCode);
    _$hash = $jc(_$hash, lastSubmittedByI18n.hashCode);
    _$hash = $jc(_$hash, assigneeId.hashCode);
    _$hash = $jc(_$hash, assigneeName.hashCode);
    _$hash = $jc(_$hash, assigneeNameI18n.hashCode);
    _$hash = $jc(_$hash, plannedTestDate.hashCode);
    _$hash = $jc(_$hash, reportCode.hashCode);
    _$hash = $jc(_$hash, reportDate.hashCode);
    _$hash = $jc(_$hash, conclusion.hashCode);
    _$hash = $jc(_$hash, conclusionI18n.hashCode);
    _$hash = $jc(_$hash, result.hashCode);
    _$hash = $jc(_$hash, issuedAt.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SampleReceipt')
          ..add('id', id)
          ..add('tenantId', tenantId)
          ..add('contractId', contractId)
          ..add('commissionCode', commissionCode)
          ..add('commissionDate', commissionDate)
          ..add('commissionRegisterCode', commissionRegisterCode)
          ..add('commissionRegisterDate', commissionRegisterDate)
          ..add('categoryCode', categoryCode)
          ..add('projectName', projectName)
          ..add('projectNameI18n', projectNameI18n)
          ..add('clientUnit', clientUnit)
          ..add('clientUnitI18n', clientUnitI18n)
          ..add('buildingUnit', buildingUnit)
          ..add('buildingUnitI18n', buildingUnitI18n)
          ..add('supervisorUnit', supervisorUnit)
          ..add('supervisorUnitI18n', supervisorUnitI18n)
          ..add('constructionUnit', constructionUnit)
          ..add('constructionUnitI18n', constructionUnitI18n)
          ..add('witnessUnit', witnessUnit)
          ..add('witnessUnitI18n', witnessUnitI18n)
          ..add('samplingLocation', samplingLocation)
          ..add('samplingLocationI18n', samplingLocationI18n)
          ..add('witness', witness)
          ..add('witnessI18n', witnessI18n)
          ..add('witnessPhone', witnessPhone)
          ..add('inspector', inspector)
          ..add('inspectorI18n', inspectorI18n)
          ..add('inspectorPhone', inspectorPhone)
          ..add('receivedBy', receivedBy)
          ..add('receivedByI18n', receivedByI18n)
          ..add('sampleSource', sampleSource)
          ..add('sampleSourceI18n', sampleSourceI18n)
          ..add('testCategory', testCategory)
          ..add('testCategoryI18n', testCategoryI18n)
          ..add('testEnvironment', testEnvironment)
          ..add('testEnvironmentI18n', testEnvironmentI18n)
          ..add('mainEquipment', mainEquipment)
          ..add('mainEquipmentI18n', mainEquipmentI18n)
          ..add('testOperator', testOperator)
          ..add('testOperatorI18n', testOperatorI18n)
          ..add('testStartDate', testStartDate)
          ..add('testEndDate', testEndDate)
          ..add('originalRecordNo', originalRecordNo)
          ..add('retestMode', retestMode)
          ..add('remark', remark)
          ..add('remarkI18n', remarkI18n)
          ..add('judgmentBasis', judgmentBasis)
          ..add('testingBasis', testingBasis)
          ..add('testParameters', testParameters)
          ..add('flowStatus', flowStatus)
          ..add('flowHistory', flowHistory)
          ..add('lastSubmittedBy', lastSubmittedBy)
          ..add('lastSubmittedByI18n', lastSubmittedByI18n)
          ..add('assigneeId', assigneeId)
          ..add('assigneeName', assigneeName)
          ..add('assigneeNameI18n', assigneeNameI18n)
          ..add('plannedTestDate', plannedTestDate)
          ..add('reportCode', reportCode)
          ..add('reportDate', reportDate)
          ..add('conclusion', conclusion)
          ..add('conclusionI18n', conclusionI18n)
          ..add('result', result)
          ..add('issuedAt', issuedAt)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class SampleReceiptBuilder
    implements Builder<SampleReceipt, SampleReceiptBuilder> {
  _$SampleReceipt? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _tenantId;
  String? get tenantId => _$this._tenantId;
  set tenantId(String? tenantId) => _$this._tenantId = tenantId;

  String? _contractId;
  String? get contractId => _$this._contractId;
  set contractId(String? contractId) => _$this._contractId = contractId;

  String? _commissionCode;
  String? get commissionCode => _$this._commissionCode;
  set commissionCode(String? commissionCode) =>
      _$this._commissionCode = commissionCode;

  String? _commissionDate;
  String? get commissionDate => _$this._commissionDate;
  set commissionDate(String? commissionDate) =>
      _$this._commissionDate = commissionDate;

  String? _commissionRegisterCode;
  String? get commissionRegisterCode => _$this._commissionRegisterCode;
  set commissionRegisterCode(String? commissionRegisterCode) =>
      _$this._commissionRegisterCode = commissionRegisterCode;

  String? _commissionRegisterDate;
  String? get commissionRegisterDate => _$this._commissionRegisterDate;
  set commissionRegisterDate(String? commissionRegisterDate) =>
      _$this._commissionRegisterDate = commissionRegisterDate;

  String? _categoryCode;
  String? get categoryCode => _$this._categoryCode;
  set categoryCode(String? categoryCode) => _$this._categoryCode = categoryCode;

  String? _projectName;
  String? get projectName => _$this._projectName;
  set projectName(String? projectName) => _$this._projectName = projectName;

  MapBuilder<String, String>? _projectNameI18n;
  MapBuilder<String, String> get projectNameI18n =>
      _$this._projectNameI18n ??= MapBuilder<String, String>();
  set projectNameI18n(MapBuilder<String, String>? projectNameI18n) =>
      _$this._projectNameI18n = projectNameI18n;

  String? _clientUnit;
  String? get clientUnit => _$this._clientUnit;
  set clientUnit(String? clientUnit) => _$this._clientUnit = clientUnit;

  MapBuilder<String, String>? _clientUnitI18n;
  MapBuilder<String, String> get clientUnitI18n =>
      _$this._clientUnitI18n ??= MapBuilder<String, String>();
  set clientUnitI18n(MapBuilder<String, String>? clientUnitI18n) =>
      _$this._clientUnitI18n = clientUnitI18n;

  String? _buildingUnit;
  String? get buildingUnit => _$this._buildingUnit;
  set buildingUnit(String? buildingUnit) => _$this._buildingUnit = buildingUnit;

  MapBuilder<String, String>? _buildingUnitI18n;
  MapBuilder<String, String> get buildingUnitI18n =>
      _$this._buildingUnitI18n ??= MapBuilder<String, String>();
  set buildingUnitI18n(MapBuilder<String, String>? buildingUnitI18n) =>
      _$this._buildingUnitI18n = buildingUnitI18n;

  String? _supervisorUnit;
  String? get supervisorUnit => _$this._supervisorUnit;
  set supervisorUnit(String? supervisorUnit) =>
      _$this._supervisorUnit = supervisorUnit;

  MapBuilder<String, String>? _supervisorUnitI18n;
  MapBuilder<String, String> get supervisorUnitI18n =>
      _$this._supervisorUnitI18n ??= MapBuilder<String, String>();
  set supervisorUnitI18n(MapBuilder<String, String>? supervisorUnitI18n) =>
      _$this._supervisorUnitI18n = supervisorUnitI18n;

  String? _constructionUnit;
  String? get constructionUnit => _$this._constructionUnit;
  set constructionUnit(String? constructionUnit) =>
      _$this._constructionUnit = constructionUnit;

  MapBuilder<String, String>? _constructionUnitI18n;
  MapBuilder<String, String> get constructionUnitI18n =>
      _$this._constructionUnitI18n ??= MapBuilder<String, String>();
  set constructionUnitI18n(MapBuilder<String, String>? constructionUnitI18n) =>
      _$this._constructionUnitI18n = constructionUnitI18n;

  String? _witnessUnit;
  String? get witnessUnit => _$this._witnessUnit;
  set witnessUnit(String? witnessUnit) => _$this._witnessUnit = witnessUnit;

  MapBuilder<String, String>? _witnessUnitI18n;
  MapBuilder<String, String> get witnessUnitI18n =>
      _$this._witnessUnitI18n ??= MapBuilder<String, String>();
  set witnessUnitI18n(MapBuilder<String, String>? witnessUnitI18n) =>
      _$this._witnessUnitI18n = witnessUnitI18n;

  String? _samplingLocation;
  String? get samplingLocation => _$this._samplingLocation;
  set samplingLocation(String? samplingLocation) =>
      _$this._samplingLocation = samplingLocation;

  MapBuilder<String, String>? _samplingLocationI18n;
  MapBuilder<String, String> get samplingLocationI18n =>
      _$this._samplingLocationI18n ??= MapBuilder<String, String>();
  set samplingLocationI18n(MapBuilder<String, String>? samplingLocationI18n) =>
      _$this._samplingLocationI18n = samplingLocationI18n;

  String? _witness;
  String? get witness => _$this._witness;
  set witness(String? witness) => _$this._witness = witness;

  MapBuilder<String, String>? _witnessI18n;
  MapBuilder<String, String> get witnessI18n =>
      _$this._witnessI18n ??= MapBuilder<String, String>();
  set witnessI18n(MapBuilder<String, String>? witnessI18n) =>
      _$this._witnessI18n = witnessI18n;

  String? _witnessPhone;
  String? get witnessPhone => _$this._witnessPhone;
  set witnessPhone(String? witnessPhone) => _$this._witnessPhone = witnessPhone;

  String? _inspector;
  String? get inspector => _$this._inspector;
  set inspector(String? inspector) => _$this._inspector = inspector;

  MapBuilder<String, String>? _inspectorI18n;
  MapBuilder<String, String> get inspectorI18n =>
      _$this._inspectorI18n ??= MapBuilder<String, String>();
  set inspectorI18n(MapBuilder<String, String>? inspectorI18n) =>
      _$this._inspectorI18n = inspectorI18n;

  String? _inspectorPhone;
  String? get inspectorPhone => _$this._inspectorPhone;
  set inspectorPhone(String? inspectorPhone) =>
      _$this._inspectorPhone = inspectorPhone;

  String? _receivedBy;
  String? get receivedBy => _$this._receivedBy;
  set receivedBy(String? receivedBy) => _$this._receivedBy = receivedBy;

  MapBuilder<String, String>? _receivedByI18n;
  MapBuilder<String, String> get receivedByI18n =>
      _$this._receivedByI18n ??= MapBuilder<String, String>();
  set receivedByI18n(MapBuilder<String, String>? receivedByI18n) =>
      _$this._receivedByI18n = receivedByI18n;

  String? _sampleSource;
  String? get sampleSource => _$this._sampleSource;
  set sampleSource(String? sampleSource) => _$this._sampleSource = sampleSource;

  MapBuilder<String, String>? _sampleSourceI18n;
  MapBuilder<String, String> get sampleSourceI18n =>
      _$this._sampleSourceI18n ??= MapBuilder<String, String>();
  set sampleSourceI18n(MapBuilder<String, String>? sampleSourceI18n) =>
      _$this._sampleSourceI18n = sampleSourceI18n;

  String? _testCategory;
  String? get testCategory => _$this._testCategory;
  set testCategory(String? testCategory) => _$this._testCategory = testCategory;

  MapBuilder<String, String>? _testCategoryI18n;
  MapBuilder<String, String> get testCategoryI18n =>
      _$this._testCategoryI18n ??= MapBuilder<String, String>();
  set testCategoryI18n(MapBuilder<String, String>? testCategoryI18n) =>
      _$this._testCategoryI18n = testCategoryI18n;

  String? _testEnvironment;
  String? get testEnvironment => _$this._testEnvironment;
  set testEnvironment(String? testEnvironment) =>
      _$this._testEnvironment = testEnvironment;

  MapBuilder<String, String>? _testEnvironmentI18n;
  MapBuilder<String, String> get testEnvironmentI18n =>
      _$this._testEnvironmentI18n ??= MapBuilder<String, String>();
  set testEnvironmentI18n(MapBuilder<String, String>? testEnvironmentI18n) =>
      _$this._testEnvironmentI18n = testEnvironmentI18n;

  String? _mainEquipment;
  String? get mainEquipment => _$this._mainEquipment;
  set mainEquipment(String? mainEquipment) =>
      _$this._mainEquipment = mainEquipment;

  MapBuilder<String, String>? _mainEquipmentI18n;
  MapBuilder<String, String> get mainEquipmentI18n =>
      _$this._mainEquipmentI18n ??= MapBuilder<String, String>();
  set mainEquipmentI18n(MapBuilder<String, String>? mainEquipmentI18n) =>
      _$this._mainEquipmentI18n = mainEquipmentI18n;

  String? _testOperator;
  String? get testOperator => _$this._testOperator;
  set testOperator(String? testOperator) => _$this._testOperator = testOperator;

  MapBuilder<String, String>? _testOperatorI18n;
  MapBuilder<String, String> get testOperatorI18n =>
      _$this._testOperatorI18n ??= MapBuilder<String, String>();
  set testOperatorI18n(MapBuilder<String, String>? testOperatorI18n) =>
      _$this._testOperatorI18n = testOperatorI18n;

  String? _testStartDate;
  String? get testStartDate => _$this._testStartDate;
  set testStartDate(String? testStartDate) =>
      _$this._testStartDate = testStartDate;

  String? _testEndDate;
  String? get testEndDate => _$this._testEndDate;
  set testEndDate(String? testEndDate) => _$this._testEndDate = testEndDate;

  String? _originalRecordNo;
  String? get originalRecordNo => _$this._originalRecordNo;
  set originalRecordNo(String? originalRecordNo) =>
      _$this._originalRecordNo = originalRecordNo;

  RetestMode? _retestMode;
  RetestMode? get retestMode => _$this._retestMode;
  set retestMode(RetestMode? retestMode) => _$this._retestMode = retestMode;

  String? _remark;
  String? get remark => _$this._remark;
  set remark(String? remark) => _$this._remark = remark;

  MapBuilder<String, String>? _remarkI18n;
  MapBuilder<String, String> get remarkI18n =>
      _$this._remarkI18n ??= MapBuilder<String, String>();
  set remarkI18n(MapBuilder<String, String>? remarkI18n) =>
      _$this._remarkI18n = remarkI18n;

  ListBuilder<String>? _judgmentBasis;
  ListBuilder<String> get judgmentBasis =>
      _$this._judgmentBasis ??= ListBuilder<String>();
  set judgmentBasis(ListBuilder<String>? judgmentBasis) =>
      _$this._judgmentBasis = judgmentBasis;

  ListBuilder<String>? _testingBasis;
  ListBuilder<String> get testingBasis =>
      _$this._testingBasis ??= ListBuilder<String>();
  set testingBasis(ListBuilder<String>? testingBasis) =>
      _$this._testingBasis = testingBasis;

  ListBuilder<String>? _testParameters;
  ListBuilder<String> get testParameters =>
      _$this._testParameters ??= ListBuilder<String>();
  set testParameters(ListBuilder<String>? testParameters) =>
      _$this._testParameters = testParameters;

  FlowStatus? _flowStatus;
  FlowStatus? get flowStatus => _$this._flowStatus;
  set flowStatus(FlowStatus? flowStatus) => _$this._flowStatus = flowStatus;

  ListBuilder<FlowHistoryEntry>? _flowHistory;
  ListBuilder<FlowHistoryEntry> get flowHistory =>
      _$this._flowHistory ??= ListBuilder<FlowHistoryEntry>();
  set flowHistory(ListBuilder<FlowHistoryEntry>? flowHistory) =>
      _$this._flowHistory = flowHistory;

  String? _lastSubmittedBy;
  String? get lastSubmittedBy => _$this._lastSubmittedBy;
  set lastSubmittedBy(String? lastSubmittedBy) =>
      _$this._lastSubmittedBy = lastSubmittedBy;

  MapBuilder<String, String>? _lastSubmittedByI18n;
  MapBuilder<String, String> get lastSubmittedByI18n =>
      _$this._lastSubmittedByI18n ??= MapBuilder<String, String>();
  set lastSubmittedByI18n(MapBuilder<String, String>? lastSubmittedByI18n) =>
      _$this._lastSubmittedByI18n = lastSubmittedByI18n;

  String? _assigneeId;
  String? get assigneeId => _$this._assigneeId;
  set assigneeId(String? assigneeId) => _$this._assigneeId = assigneeId;

  String? _assigneeName;
  String? get assigneeName => _$this._assigneeName;
  set assigneeName(String? assigneeName) => _$this._assigneeName = assigneeName;

  MapBuilder<String, String>? _assigneeNameI18n;
  MapBuilder<String, String> get assigneeNameI18n =>
      _$this._assigneeNameI18n ??= MapBuilder<String, String>();
  set assigneeNameI18n(MapBuilder<String, String>? assigneeNameI18n) =>
      _$this._assigneeNameI18n = assigneeNameI18n;

  String? _plannedTestDate;
  String? get plannedTestDate => _$this._plannedTestDate;
  set plannedTestDate(String? plannedTestDate) =>
      _$this._plannedTestDate = plannedTestDate;

  String? _reportCode;
  String? get reportCode => _$this._reportCode;
  set reportCode(String? reportCode) => _$this._reportCode = reportCode;

  String? _reportDate;
  String? get reportDate => _$this._reportDate;
  set reportDate(String? reportDate) => _$this._reportDate = reportDate;

  String? _conclusion;
  String? get conclusion => _$this._conclusion;
  set conclusion(String? conclusion) => _$this._conclusion = conclusion;

  MapBuilder<String, String>? _conclusionI18n;
  MapBuilder<String, String> get conclusionI18n =>
      _$this._conclusionI18n ??= MapBuilder<String, String>();
  set conclusionI18n(MapBuilder<String, String>? conclusionI18n) =>
      _$this._conclusionI18n = conclusionI18n;

  ReceiptResult? _result;
  ReceiptResult? get result => _$this._result;
  set result(ReceiptResult? result) => _$this._result = result;

  String? _issuedAt;
  String? get issuedAt => _$this._issuedAt;
  set issuedAt(String? issuedAt) => _$this._issuedAt = issuedAt;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  SampleReceiptBuilder() {
    SampleReceipt._defaults(this);
  }

  SampleReceiptBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _tenantId = $v.tenantId;
      _contractId = $v.contractId;
      _commissionCode = $v.commissionCode;
      _commissionDate = $v.commissionDate;
      _commissionRegisterCode = $v.commissionRegisterCode;
      _commissionRegisterDate = $v.commissionRegisterDate;
      _categoryCode = $v.categoryCode;
      _projectName = $v.projectName;
      _projectNameI18n = $v.projectNameI18n?.toBuilder();
      _clientUnit = $v.clientUnit;
      _clientUnitI18n = $v.clientUnitI18n?.toBuilder();
      _buildingUnit = $v.buildingUnit;
      _buildingUnitI18n = $v.buildingUnitI18n?.toBuilder();
      _supervisorUnit = $v.supervisorUnit;
      _supervisorUnitI18n = $v.supervisorUnitI18n?.toBuilder();
      _constructionUnit = $v.constructionUnit;
      _constructionUnitI18n = $v.constructionUnitI18n?.toBuilder();
      _witnessUnit = $v.witnessUnit;
      _witnessUnitI18n = $v.witnessUnitI18n?.toBuilder();
      _samplingLocation = $v.samplingLocation;
      _samplingLocationI18n = $v.samplingLocationI18n?.toBuilder();
      _witness = $v.witness;
      _witnessI18n = $v.witnessI18n?.toBuilder();
      _witnessPhone = $v.witnessPhone;
      _inspector = $v.inspector;
      _inspectorI18n = $v.inspectorI18n?.toBuilder();
      _inspectorPhone = $v.inspectorPhone;
      _receivedBy = $v.receivedBy;
      _receivedByI18n = $v.receivedByI18n?.toBuilder();
      _sampleSource = $v.sampleSource;
      _sampleSourceI18n = $v.sampleSourceI18n?.toBuilder();
      _testCategory = $v.testCategory;
      _testCategoryI18n = $v.testCategoryI18n?.toBuilder();
      _testEnvironment = $v.testEnvironment;
      _testEnvironmentI18n = $v.testEnvironmentI18n?.toBuilder();
      _mainEquipment = $v.mainEquipment;
      _mainEquipmentI18n = $v.mainEquipmentI18n?.toBuilder();
      _testOperator = $v.testOperator;
      _testOperatorI18n = $v.testOperatorI18n?.toBuilder();
      _testStartDate = $v.testStartDate;
      _testEndDate = $v.testEndDate;
      _originalRecordNo = $v.originalRecordNo;
      _retestMode = $v.retestMode;
      _remark = $v.remark;
      _remarkI18n = $v.remarkI18n?.toBuilder();
      _judgmentBasis = $v.judgmentBasis?.toBuilder();
      _testingBasis = $v.testingBasis?.toBuilder();
      _testParameters = $v.testParameters?.toBuilder();
      _flowStatus = $v.flowStatus;
      _flowHistory = $v.flowHistory.toBuilder();
      _lastSubmittedBy = $v.lastSubmittedBy;
      _lastSubmittedByI18n = $v.lastSubmittedByI18n?.toBuilder();
      _assigneeId = $v.assigneeId;
      _assigneeName = $v.assigneeName;
      _assigneeNameI18n = $v.assigneeNameI18n?.toBuilder();
      _plannedTestDate = $v.plannedTestDate;
      _reportCode = $v.reportCode;
      _reportDate = $v.reportDate;
      _conclusion = $v.conclusion;
      _conclusionI18n = $v.conclusionI18n?.toBuilder();
      _result = $v.result;
      _issuedAt = $v.issuedAt;
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SampleReceipt other) {
    _$v = other as _$SampleReceipt;
  }

  @override
  void update(void Function(SampleReceiptBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SampleReceipt build() => _build();

  _$SampleReceipt _build() {
    _$SampleReceipt _$result;
    try {
      _$result =
          _$v ??
          _$SampleReceipt._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'SampleReceipt',
              'id',
            ),
            tenantId: BuiltValueNullFieldError.checkNotNull(
              tenantId,
              r'SampleReceipt',
              'tenantId',
            ),
            contractId: BuiltValueNullFieldError.checkNotNull(
              contractId,
              r'SampleReceipt',
              'contractId',
            ),
            commissionCode: BuiltValueNullFieldError.checkNotNull(
              commissionCode,
              r'SampleReceipt',
              'commissionCode',
            ),
            commissionDate: BuiltValueNullFieldError.checkNotNull(
              commissionDate,
              r'SampleReceipt',
              'commissionDate',
            ),
            commissionRegisterCode: commissionRegisterCode,
            commissionRegisterDate: commissionRegisterDate,
            categoryCode: BuiltValueNullFieldError.checkNotNull(
              categoryCode,
              r'SampleReceipt',
              'categoryCode',
            ),
            projectName: projectName,
            projectNameI18n: _projectNameI18n?.build(),
            clientUnit: clientUnit,
            clientUnitI18n: _clientUnitI18n?.build(),
            buildingUnit: buildingUnit,
            buildingUnitI18n: _buildingUnitI18n?.build(),
            supervisorUnit: supervisorUnit,
            supervisorUnitI18n: _supervisorUnitI18n?.build(),
            constructionUnit: constructionUnit,
            constructionUnitI18n: _constructionUnitI18n?.build(),
            witnessUnit: witnessUnit,
            witnessUnitI18n: _witnessUnitI18n?.build(),
            samplingLocation: samplingLocation,
            samplingLocationI18n: _samplingLocationI18n?.build(),
            witness: witness,
            witnessI18n: _witnessI18n?.build(),
            witnessPhone: witnessPhone,
            inspector: inspector,
            inspectorI18n: _inspectorI18n?.build(),
            inspectorPhone: inspectorPhone,
            receivedBy: BuiltValueNullFieldError.checkNotNull(
              receivedBy,
              r'SampleReceipt',
              'receivedBy',
            ),
            receivedByI18n: _receivedByI18n?.build(),
            sampleSource: BuiltValueNullFieldError.checkNotNull(
              sampleSource,
              r'SampleReceipt',
              'sampleSource',
            ),
            sampleSourceI18n: _sampleSourceI18n?.build(),
            testCategory: BuiltValueNullFieldError.checkNotNull(
              testCategory,
              r'SampleReceipt',
              'testCategory',
            ),
            testCategoryI18n: _testCategoryI18n?.build(),
            testEnvironment: testEnvironment,
            testEnvironmentI18n: _testEnvironmentI18n?.build(),
            mainEquipment: mainEquipment,
            mainEquipmentI18n: _mainEquipmentI18n?.build(),
            testOperator: testOperator,
            testOperatorI18n: _testOperatorI18n?.build(),
            testStartDate: testStartDate,
            testEndDate: testEndDate,
            originalRecordNo: originalRecordNo,
            retestMode: retestMode,
            remark: remark,
            remarkI18n: _remarkI18n?.build(),
            judgmentBasis: _judgmentBasis?.build(),
            testingBasis: _testingBasis?.build(),
            testParameters: _testParameters?.build(),
            flowStatus: BuiltValueNullFieldError.checkNotNull(
              flowStatus,
              r'SampleReceipt',
              'flowStatus',
            ),
            flowHistory: flowHistory.build(),
            lastSubmittedBy: lastSubmittedBy,
            lastSubmittedByI18n: _lastSubmittedByI18n?.build(),
            assigneeId: assigneeId,
            assigneeName: assigneeName,
            assigneeNameI18n: _assigneeNameI18n?.build(),
            plannedTestDate: plannedTestDate,
            reportCode: reportCode,
            reportDate: reportDate,
            conclusion: conclusion,
            conclusionI18n: _conclusionI18n?.build(),
            result: result,
            issuedAt: issuedAt,
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'SampleReceipt',
              'createdAt',
            ),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt,
              r'SampleReceipt',
              'updatedAt',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'projectNameI18n';
        _projectNameI18n?.build();

        _$failedField = 'clientUnitI18n';
        _clientUnitI18n?.build();

        _$failedField = 'buildingUnitI18n';
        _buildingUnitI18n?.build();

        _$failedField = 'supervisorUnitI18n';
        _supervisorUnitI18n?.build();

        _$failedField = 'constructionUnitI18n';
        _constructionUnitI18n?.build();

        _$failedField = 'witnessUnitI18n';
        _witnessUnitI18n?.build();

        _$failedField = 'samplingLocationI18n';
        _samplingLocationI18n?.build();

        _$failedField = 'witnessI18n';
        _witnessI18n?.build();

        _$failedField = 'inspectorI18n';
        _inspectorI18n?.build();

        _$failedField = 'receivedByI18n';
        _receivedByI18n?.build();

        _$failedField = 'sampleSourceI18n';
        _sampleSourceI18n?.build();

        _$failedField = 'testCategoryI18n';
        _testCategoryI18n?.build();

        _$failedField = 'testEnvironmentI18n';
        _testEnvironmentI18n?.build();

        _$failedField = 'mainEquipmentI18n';
        _mainEquipmentI18n?.build();

        _$failedField = 'testOperatorI18n';
        _testOperatorI18n?.build();

        _$failedField = 'remarkI18n';
        _remarkI18n?.build();
        _$failedField = 'judgmentBasis';
        _judgmentBasis?.build();
        _$failedField = 'testingBasis';
        _testingBasis?.build();
        _$failedField = 'testParameters';
        _testParameters?.build();

        _$failedField = 'flowHistory';
        flowHistory.build();

        _$failedField = 'lastSubmittedByI18n';
        _lastSubmittedByI18n?.build();

        _$failedField = 'assigneeNameI18n';
        _assigneeNameI18n?.build();

        _$failedField = 'conclusionI18n';
        _conclusionI18n?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SampleReceipt',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
