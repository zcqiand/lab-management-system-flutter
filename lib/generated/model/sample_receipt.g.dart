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
  final String? clientUnit;
  @override
  final String? buildingUnit;
  @override
  final String? supervisorUnit;
  @override
  final String? constructionUnit;
  @override
  final String? witnessUnit;
  @override
  final String? samplingLocation;
  @override
  final String? witness;
  @override
  final String? witnessPhone;
  @override
  final String? inspector;
  @override
  final String? inspectorPhone;
  @override
  final String receivedBy;
  @override
  final String sampleSource;
  @override
  final String testCategory;
  @override
  final String? testEnvironment;
  @override
  final String? mainEquipment;
  @override
  final String? testOperator;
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
  final String? assigneeId;
  @override
  final String? assigneeName;
  @override
  final String? plannedTestDate;
  @override
  final String? reportCode;
  @override
  final String? reportDate;
  @override
  final String? conclusion;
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
    this.clientUnit,
    this.buildingUnit,
    this.supervisorUnit,
    this.constructionUnit,
    this.witnessUnit,
    this.samplingLocation,
    this.witness,
    this.witnessPhone,
    this.inspector,
    this.inspectorPhone,
    required this.receivedBy,
    required this.sampleSource,
    required this.testCategory,
    this.testEnvironment,
    this.mainEquipment,
    this.testOperator,
    this.testStartDate,
    this.testEndDate,
    this.originalRecordNo,
    this.retestMode,
    this.remark,
    this.judgmentBasis,
    this.testingBasis,
    this.testParameters,
    required this.flowStatus,
    required this.flowHistory,
    this.lastSubmittedBy,
    this.assigneeId,
    this.assigneeName,
    this.plannedTestDate,
    this.reportCode,
    this.reportDate,
    this.conclusion,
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
        clientUnit == other.clientUnit &&
        buildingUnit == other.buildingUnit &&
        supervisorUnit == other.supervisorUnit &&
        constructionUnit == other.constructionUnit &&
        witnessUnit == other.witnessUnit &&
        samplingLocation == other.samplingLocation &&
        witness == other.witness &&
        witnessPhone == other.witnessPhone &&
        inspector == other.inspector &&
        inspectorPhone == other.inspectorPhone &&
        receivedBy == other.receivedBy &&
        sampleSource == other.sampleSource &&
        testCategory == other.testCategory &&
        testEnvironment == other.testEnvironment &&
        mainEquipment == other.mainEquipment &&
        testOperator == other.testOperator &&
        testStartDate == other.testStartDate &&
        testEndDate == other.testEndDate &&
        originalRecordNo == other.originalRecordNo &&
        retestMode == other.retestMode &&
        remark == other.remark &&
        judgmentBasis == other.judgmentBasis &&
        testingBasis == other.testingBasis &&
        testParameters == other.testParameters &&
        flowStatus == other.flowStatus &&
        flowHistory == other.flowHistory &&
        lastSubmittedBy == other.lastSubmittedBy &&
        assigneeId == other.assigneeId &&
        assigneeName == other.assigneeName &&
        plannedTestDate == other.plannedTestDate &&
        reportCode == other.reportCode &&
        reportDate == other.reportDate &&
        conclusion == other.conclusion &&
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
    _$hash = $jc(_$hash, clientUnit.hashCode);
    _$hash = $jc(_$hash, buildingUnit.hashCode);
    _$hash = $jc(_$hash, supervisorUnit.hashCode);
    _$hash = $jc(_$hash, constructionUnit.hashCode);
    _$hash = $jc(_$hash, witnessUnit.hashCode);
    _$hash = $jc(_$hash, samplingLocation.hashCode);
    _$hash = $jc(_$hash, witness.hashCode);
    _$hash = $jc(_$hash, witnessPhone.hashCode);
    _$hash = $jc(_$hash, inspector.hashCode);
    _$hash = $jc(_$hash, inspectorPhone.hashCode);
    _$hash = $jc(_$hash, receivedBy.hashCode);
    _$hash = $jc(_$hash, sampleSource.hashCode);
    _$hash = $jc(_$hash, testCategory.hashCode);
    _$hash = $jc(_$hash, testEnvironment.hashCode);
    _$hash = $jc(_$hash, mainEquipment.hashCode);
    _$hash = $jc(_$hash, testOperator.hashCode);
    _$hash = $jc(_$hash, testStartDate.hashCode);
    _$hash = $jc(_$hash, testEndDate.hashCode);
    _$hash = $jc(_$hash, originalRecordNo.hashCode);
    _$hash = $jc(_$hash, retestMode.hashCode);
    _$hash = $jc(_$hash, remark.hashCode);
    _$hash = $jc(_$hash, judgmentBasis.hashCode);
    _$hash = $jc(_$hash, testingBasis.hashCode);
    _$hash = $jc(_$hash, testParameters.hashCode);
    _$hash = $jc(_$hash, flowStatus.hashCode);
    _$hash = $jc(_$hash, flowHistory.hashCode);
    _$hash = $jc(_$hash, lastSubmittedBy.hashCode);
    _$hash = $jc(_$hash, assigneeId.hashCode);
    _$hash = $jc(_$hash, assigneeName.hashCode);
    _$hash = $jc(_$hash, plannedTestDate.hashCode);
    _$hash = $jc(_$hash, reportCode.hashCode);
    _$hash = $jc(_$hash, reportDate.hashCode);
    _$hash = $jc(_$hash, conclusion.hashCode);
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
          ..add('clientUnit', clientUnit)
          ..add('buildingUnit', buildingUnit)
          ..add('supervisorUnit', supervisorUnit)
          ..add('constructionUnit', constructionUnit)
          ..add('witnessUnit', witnessUnit)
          ..add('samplingLocation', samplingLocation)
          ..add('witness', witness)
          ..add('witnessPhone', witnessPhone)
          ..add('inspector', inspector)
          ..add('inspectorPhone', inspectorPhone)
          ..add('receivedBy', receivedBy)
          ..add('sampleSource', sampleSource)
          ..add('testCategory', testCategory)
          ..add('testEnvironment', testEnvironment)
          ..add('mainEquipment', mainEquipment)
          ..add('testOperator', testOperator)
          ..add('testStartDate', testStartDate)
          ..add('testEndDate', testEndDate)
          ..add('originalRecordNo', originalRecordNo)
          ..add('retestMode', retestMode)
          ..add('remark', remark)
          ..add('judgmentBasis', judgmentBasis)
          ..add('testingBasis', testingBasis)
          ..add('testParameters', testParameters)
          ..add('flowStatus', flowStatus)
          ..add('flowHistory', flowHistory)
          ..add('lastSubmittedBy', lastSubmittedBy)
          ..add('assigneeId', assigneeId)
          ..add('assigneeName', assigneeName)
          ..add('plannedTestDate', plannedTestDate)
          ..add('reportCode', reportCode)
          ..add('reportDate', reportDate)
          ..add('conclusion', conclusion)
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

  String? _clientUnit;
  String? get clientUnit => _$this._clientUnit;
  set clientUnit(String? clientUnit) => _$this._clientUnit = clientUnit;

  String? _buildingUnit;
  String? get buildingUnit => _$this._buildingUnit;
  set buildingUnit(String? buildingUnit) => _$this._buildingUnit = buildingUnit;

  String? _supervisorUnit;
  String? get supervisorUnit => _$this._supervisorUnit;
  set supervisorUnit(String? supervisorUnit) =>
      _$this._supervisorUnit = supervisorUnit;

  String? _constructionUnit;
  String? get constructionUnit => _$this._constructionUnit;
  set constructionUnit(String? constructionUnit) =>
      _$this._constructionUnit = constructionUnit;

  String? _witnessUnit;
  String? get witnessUnit => _$this._witnessUnit;
  set witnessUnit(String? witnessUnit) => _$this._witnessUnit = witnessUnit;

  String? _samplingLocation;
  String? get samplingLocation => _$this._samplingLocation;
  set samplingLocation(String? samplingLocation) =>
      _$this._samplingLocation = samplingLocation;

  String? _witness;
  String? get witness => _$this._witness;
  set witness(String? witness) => _$this._witness = witness;

  String? _witnessPhone;
  String? get witnessPhone => _$this._witnessPhone;
  set witnessPhone(String? witnessPhone) => _$this._witnessPhone = witnessPhone;

  String? _inspector;
  String? get inspector => _$this._inspector;
  set inspector(String? inspector) => _$this._inspector = inspector;

  String? _inspectorPhone;
  String? get inspectorPhone => _$this._inspectorPhone;
  set inspectorPhone(String? inspectorPhone) =>
      _$this._inspectorPhone = inspectorPhone;

  String? _receivedBy;
  String? get receivedBy => _$this._receivedBy;
  set receivedBy(String? receivedBy) => _$this._receivedBy = receivedBy;

  String? _sampleSource;
  String? get sampleSource => _$this._sampleSource;
  set sampleSource(String? sampleSource) => _$this._sampleSource = sampleSource;

  String? _testCategory;
  String? get testCategory => _$this._testCategory;
  set testCategory(String? testCategory) => _$this._testCategory = testCategory;

  String? _testEnvironment;
  String? get testEnvironment => _$this._testEnvironment;
  set testEnvironment(String? testEnvironment) =>
      _$this._testEnvironment = testEnvironment;

  String? _mainEquipment;
  String? get mainEquipment => _$this._mainEquipment;
  set mainEquipment(String? mainEquipment) =>
      _$this._mainEquipment = mainEquipment;

  String? _testOperator;
  String? get testOperator => _$this._testOperator;
  set testOperator(String? testOperator) => _$this._testOperator = testOperator;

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

  String? _assigneeId;
  String? get assigneeId => _$this._assigneeId;
  set assigneeId(String? assigneeId) => _$this._assigneeId = assigneeId;

  String? _assigneeName;
  String? get assigneeName => _$this._assigneeName;
  set assigneeName(String? assigneeName) => _$this._assigneeName = assigneeName;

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
      _clientUnit = $v.clientUnit;
      _buildingUnit = $v.buildingUnit;
      _supervisorUnit = $v.supervisorUnit;
      _constructionUnit = $v.constructionUnit;
      _witnessUnit = $v.witnessUnit;
      _samplingLocation = $v.samplingLocation;
      _witness = $v.witness;
      _witnessPhone = $v.witnessPhone;
      _inspector = $v.inspector;
      _inspectorPhone = $v.inspectorPhone;
      _receivedBy = $v.receivedBy;
      _sampleSource = $v.sampleSource;
      _testCategory = $v.testCategory;
      _testEnvironment = $v.testEnvironment;
      _mainEquipment = $v.mainEquipment;
      _testOperator = $v.testOperator;
      _testStartDate = $v.testStartDate;
      _testEndDate = $v.testEndDate;
      _originalRecordNo = $v.originalRecordNo;
      _retestMode = $v.retestMode;
      _remark = $v.remark;
      _judgmentBasis = $v.judgmentBasis?.toBuilder();
      _testingBasis = $v.testingBasis?.toBuilder();
      _testParameters = $v.testParameters?.toBuilder();
      _flowStatus = $v.flowStatus;
      _flowHistory = $v.flowHistory.toBuilder();
      _lastSubmittedBy = $v.lastSubmittedBy;
      _assigneeId = $v.assigneeId;
      _assigneeName = $v.assigneeName;
      _plannedTestDate = $v.plannedTestDate;
      _reportCode = $v.reportCode;
      _reportDate = $v.reportDate;
      _conclusion = $v.conclusion;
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
            clientUnit: clientUnit,
            buildingUnit: buildingUnit,
            supervisorUnit: supervisorUnit,
            constructionUnit: constructionUnit,
            witnessUnit: witnessUnit,
            samplingLocation: samplingLocation,
            witness: witness,
            witnessPhone: witnessPhone,
            inspector: inspector,
            inspectorPhone: inspectorPhone,
            receivedBy: BuiltValueNullFieldError.checkNotNull(
              receivedBy,
              r'SampleReceipt',
              'receivedBy',
            ),
            sampleSource: BuiltValueNullFieldError.checkNotNull(
              sampleSource,
              r'SampleReceipt',
              'sampleSource',
            ),
            testCategory: BuiltValueNullFieldError.checkNotNull(
              testCategory,
              r'SampleReceipt',
              'testCategory',
            ),
            testEnvironment: testEnvironment,
            mainEquipment: mainEquipment,
            testOperator: testOperator,
            testStartDate: testStartDate,
            testEndDate: testEndDate,
            originalRecordNo: originalRecordNo,
            retestMode: retestMode,
            remark: remark,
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
            assigneeId: assigneeId,
            assigneeName: assigneeName,
            plannedTestDate: plannedTestDate,
            reportCode: reportCode,
            reportDate: reportDate,
            conclusion: conclusion,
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
        _$failedField = 'judgmentBasis';
        _judgmentBasis?.build();
        _$failedField = 'testingBasis';
        _testingBasis?.build();
        _$failedField = 'testParameters';
        _testParameters?.build();

        _$failedField = 'flowHistory';
        flowHistory.build();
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
