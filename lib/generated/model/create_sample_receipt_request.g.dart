// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_sample_receipt_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreateSampleReceiptRequest extends CreateSampleReceiptRequest {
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

  factory _$CreateSampleReceiptRequest([
    void Function(CreateSampleReceiptRequestBuilder)? updates,
  ]) => (CreateSampleReceiptRequestBuilder()..update(updates))._build();

  _$CreateSampleReceiptRequest._({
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
  }) : super._();
  @override
  CreateSampleReceiptRequest rebuild(
    void Function(CreateSampleReceiptRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CreateSampleReceiptRequestBuilder toBuilder() =>
      CreateSampleReceiptRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateSampleReceiptRequest &&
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
        testParameters == other.testParameters;
  }

  @override
  int get hashCode {
    var _$hash = 0;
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
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CreateSampleReceiptRequest')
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
          ..add('testParameters', testParameters))
        .toString();
  }
}

class CreateSampleReceiptRequestBuilder
    implements
        Builder<CreateSampleReceiptRequest, CreateSampleReceiptRequestBuilder> {
  _$CreateSampleReceiptRequest? _$v;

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

  CreateSampleReceiptRequestBuilder() {
    CreateSampleReceiptRequest._defaults(this);
  }

  CreateSampleReceiptRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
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
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreateSampleReceiptRequest other) {
    _$v = other as _$CreateSampleReceiptRequest;
  }

  @override
  void update(void Function(CreateSampleReceiptRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateSampleReceiptRequest build() => _build();

  _$CreateSampleReceiptRequest _build() {
    _$CreateSampleReceiptRequest _$result;
    try {
      _$result =
          _$v ??
          _$CreateSampleReceiptRequest._(
            contractId: BuiltValueNullFieldError.checkNotNull(
              contractId,
              r'CreateSampleReceiptRequest',
              'contractId',
            ),
            commissionCode: BuiltValueNullFieldError.checkNotNull(
              commissionCode,
              r'CreateSampleReceiptRequest',
              'commissionCode',
            ),
            commissionDate: BuiltValueNullFieldError.checkNotNull(
              commissionDate,
              r'CreateSampleReceiptRequest',
              'commissionDate',
            ),
            commissionRegisterCode: commissionRegisterCode,
            commissionRegisterDate: commissionRegisterDate,
            categoryCode: BuiltValueNullFieldError.checkNotNull(
              categoryCode,
              r'CreateSampleReceiptRequest',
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
              r'CreateSampleReceiptRequest',
              'receivedBy',
            ),
            sampleSource: BuiltValueNullFieldError.checkNotNull(
              sampleSource,
              r'CreateSampleReceiptRequest',
              'sampleSource',
            ),
            testCategory: BuiltValueNullFieldError.checkNotNull(
              testCategory,
              r'CreateSampleReceiptRequest',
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
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CreateSampleReceiptRequest',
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
