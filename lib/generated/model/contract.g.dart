// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contract.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Contract extends Contract {
  @override
  final String id;
  @override
  final String tenantId;
  @override
  final String contractCode;
  @override
  final String clientUnit;
  @override
  final BuiltMap<String, String>? clientUnitI18n;
  @override
  final String projectName;
  @override
  final BuiltMap<String, String>? projectNameI18n;
  @override
  final String? projectLocation;
  @override
  final BuiltMap<String, String>? projectLocationI18n;
  @override
  final String constructionUnit;
  @override
  final BuiltMap<String, String>? constructionUnitI18n;
  @override
  final String? inspectionSpecialtyCode;
  @override
  final String? buildingUnit;
  @override
  final BuiltMap<String, String>? buildingUnitI18n;
  @override
  final String? supervisorUnit;
  @override
  final BuiltMap<String, String>? supervisorUnitI18n;
  @override
  final String? inspectionPerson;
  @override
  final BuiltMap<String, String>? inspectionPersonI18n;
  @override
  final String? inspectionPhone;
  @override
  final String witnessUnit;
  @override
  final BuiltMap<String, String>? witnessUnitI18n;
  @override
  final String witness;
  @override
  final BuiltMap<String, String>? witnessI18n;
  @override
  final String? witnessPhone;
  @override
  final String? contactPerson;
  @override
  final BuiltMap<String, String>? contactPersonI18n;
  @override
  final String? contactPhone;
  @override
  final String? entrustedDate;
  @override
  final ContractStatus status;
  @override
  final String createdAt;
  @override
  final String updatedAt;

  factory _$Contract([void Function(ContractBuilder)? updates]) =>
      (ContractBuilder()..update(updates))._build();

  _$Contract._({
    required this.id,
    required this.tenantId,
    required this.contractCode,
    required this.clientUnit,
    this.clientUnitI18n,
    required this.projectName,
    this.projectNameI18n,
    this.projectLocation,
    this.projectLocationI18n,
    required this.constructionUnit,
    this.constructionUnitI18n,
    this.inspectionSpecialtyCode,
    this.buildingUnit,
    this.buildingUnitI18n,
    this.supervisorUnit,
    this.supervisorUnitI18n,
    this.inspectionPerson,
    this.inspectionPersonI18n,
    this.inspectionPhone,
    required this.witnessUnit,
    this.witnessUnitI18n,
    required this.witness,
    this.witnessI18n,
    this.witnessPhone,
    this.contactPerson,
    this.contactPersonI18n,
    this.contactPhone,
    this.entrustedDate,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  }) : super._();
  @override
  Contract rebuild(void Function(ContractBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ContractBuilder toBuilder() => ContractBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Contract &&
        id == other.id &&
        tenantId == other.tenantId &&
        contractCode == other.contractCode &&
        clientUnit == other.clientUnit &&
        clientUnitI18n == other.clientUnitI18n &&
        projectName == other.projectName &&
        projectNameI18n == other.projectNameI18n &&
        projectLocation == other.projectLocation &&
        projectLocationI18n == other.projectLocationI18n &&
        constructionUnit == other.constructionUnit &&
        constructionUnitI18n == other.constructionUnitI18n &&
        inspectionSpecialtyCode == other.inspectionSpecialtyCode &&
        buildingUnit == other.buildingUnit &&
        buildingUnitI18n == other.buildingUnitI18n &&
        supervisorUnit == other.supervisorUnit &&
        supervisorUnitI18n == other.supervisorUnitI18n &&
        inspectionPerson == other.inspectionPerson &&
        inspectionPersonI18n == other.inspectionPersonI18n &&
        inspectionPhone == other.inspectionPhone &&
        witnessUnit == other.witnessUnit &&
        witnessUnitI18n == other.witnessUnitI18n &&
        witness == other.witness &&
        witnessI18n == other.witnessI18n &&
        witnessPhone == other.witnessPhone &&
        contactPerson == other.contactPerson &&
        contactPersonI18n == other.contactPersonI18n &&
        contactPhone == other.contactPhone &&
        entrustedDate == other.entrustedDate &&
        status == other.status &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, tenantId.hashCode);
    _$hash = $jc(_$hash, contractCode.hashCode);
    _$hash = $jc(_$hash, clientUnit.hashCode);
    _$hash = $jc(_$hash, clientUnitI18n.hashCode);
    _$hash = $jc(_$hash, projectName.hashCode);
    _$hash = $jc(_$hash, projectNameI18n.hashCode);
    _$hash = $jc(_$hash, projectLocation.hashCode);
    _$hash = $jc(_$hash, projectLocationI18n.hashCode);
    _$hash = $jc(_$hash, constructionUnit.hashCode);
    _$hash = $jc(_$hash, constructionUnitI18n.hashCode);
    _$hash = $jc(_$hash, inspectionSpecialtyCode.hashCode);
    _$hash = $jc(_$hash, buildingUnit.hashCode);
    _$hash = $jc(_$hash, buildingUnitI18n.hashCode);
    _$hash = $jc(_$hash, supervisorUnit.hashCode);
    _$hash = $jc(_$hash, supervisorUnitI18n.hashCode);
    _$hash = $jc(_$hash, inspectionPerson.hashCode);
    _$hash = $jc(_$hash, inspectionPersonI18n.hashCode);
    _$hash = $jc(_$hash, inspectionPhone.hashCode);
    _$hash = $jc(_$hash, witnessUnit.hashCode);
    _$hash = $jc(_$hash, witnessUnitI18n.hashCode);
    _$hash = $jc(_$hash, witness.hashCode);
    _$hash = $jc(_$hash, witnessI18n.hashCode);
    _$hash = $jc(_$hash, witnessPhone.hashCode);
    _$hash = $jc(_$hash, contactPerson.hashCode);
    _$hash = $jc(_$hash, contactPersonI18n.hashCode);
    _$hash = $jc(_$hash, contactPhone.hashCode);
    _$hash = $jc(_$hash, entrustedDate.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Contract')
          ..add('id', id)
          ..add('tenantId', tenantId)
          ..add('contractCode', contractCode)
          ..add('clientUnit', clientUnit)
          ..add('clientUnitI18n', clientUnitI18n)
          ..add('projectName', projectName)
          ..add('projectNameI18n', projectNameI18n)
          ..add('projectLocation', projectLocation)
          ..add('projectLocationI18n', projectLocationI18n)
          ..add('constructionUnit', constructionUnit)
          ..add('constructionUnitI18n', constructionUnitI18n)
          ..add('inspectionSpecialtyCode', inspectionSpecialtyCode)
          ..add('buildingUnit', buildingUnit)
          ..add('buildingUnitI18n', buildingUnitI18n)
          ..add('supervisorUnit', supervisorUnit)
          ..add('supervisorUnitI18n', supervisorUnitI18n)
          ..add('inspectionPerson', inspectionPerson)
          ..add('inspectionPersonI18n', inspectionPersonI18n)
          ..add('inspectionPhone', inspectionPhone)
          ..add('witnessUnit', witnessUnit)
          ..add('witnessUnitI18n', witnessUnitI18n)
          ..add('witness', witness)
          ..add('witnessI18n', witnessI18n)
          ..add('witnessPhone', witnessPhone)
          ..add('contactPerson', contactPerson)
          ..add('contactPersonI18n', contactPersonI18n)
          ..add('contactPhone', contactPhone)
          ..add('entrustedDate', entrustedDate)
          ..add('status', status)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class ContractBuilder implements Builder<Contract, ContractBuilder> {
  _$Contract? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _tenantId;
  String? get tenantId => _$this._tenantId;
  set tenantId(String? tenantId) => _$this._tenantId = tenantId;

  String? _contractCode;
  String? get contractCode => _$this._contractCode;
  set contractCode(String? contractCode) => _$this._contractCode = contractCode;

  String? _clientUnit;
  String? get clientUnit => _$this._clientUnit;
  set clientUnit(String? clientUnit) => _$this._clientUnit = clientUnit;

  MapBuilder<String, String>? _clientUnitI18n;
  MapBuilder<String, String> get clientUnitI18n =>
      _$this._clientUnitI18n ??= MapBuilder<String, String>();
  set clientUnitI18n(MapBuilder<String, String>? clientUnitI18n) =>
      _$this._clientUnitI18n = clientUnitI18n;

  String? _projectName;
  String? get projectName => _$this._projectName;
  set projectName(String? projectName) => _$this._projectName = projectName;

  MapBuilder<String, String>? _projectNameI18n;
  MapBuilder<String, String> get projectNameI18n =>
      _$this._projectNameI18n ??= MapBuilder<String, String>();
  set projectNameI18n(MapBuilder<String, String>? projectNameI18n) =>
      _$this._projectNameI18n = projectNameI18n;

  String? _projectLocation;
  String? get projectLocation => _$this._projectLocation;
  set projectLocation(String? projectLocation) =>
      _$this._projectLocation = projectLocation;

  MapBuilder<String, String>? _projectLocationI18n;
  MapBuilder<String, String> get projectLocationI18n =>
      _$this._projectLocationI18n ??= MapBuilder<String, String>();
  set projectLocationI18n(MapBuilder<String, String>? projectLocationI18n) =>
      _$this._projectLocationI18n = projectLocationI18n;

  String? _constructionUnit;
  String? get constructionUnit => _$this._constructionUnit;
  set constructionUnit(String? constructionUnit) =>
      _$this._constructionUnit = constructionUnit;

  MapBuilder<String, String>? _constructionUnitI18n;
  MapBuilder<String, String> get constructionUnitI18n =>
      _$this._constructionUnitI18n ??= MapBuilder<String, String>();
  set constructionUnitI18n(MapBuilder<String, String>? constructionUnitI18n) =>
      _$this._constructionUnitI18n = constructionUnitI18n;

  String? _inspectionSpecialtyCode;
  String? get inspectionSpecialtyCode => _$this._inspectionSpecialtyCode;
  set inspectionSpecialtyCode(String? inspectionSpecialtyCode) =>
      _$this._inspectionSpecialtyCode = inspectionSpecialtyCode;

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

  String? _inspectionPerson;
  String? get inspectionPerson => _$this._inspectionPerson;
  set inspectionPerson(String? inspectionPerson) =>
      _$this._inspectionPerson = inspectionPerson;

  MapBuilder<String, String>? _inspectionPersonI18n;
  MapBuilder<String, String> get inspectionPersonI18n =>
      _$this._inspectionPersonI18n ??= MapBuilder<String, String>();
  set inspectionPersonI18n(MapBuilder<String, String>? inspectionPersonI18n) =>
      _$this._inspectionPersonI18n = inspectionPersonI18n;

  String? _inspectionPhone;
  String? get inspectionPhone => _$this._inspectionPhone;
  set inspectionPhone(String? inspectionPhone) =>
      _$this._inspectionPhone = inspectionPhone;

  String? _witnessUnit;
  String? get witnessUnit => _$this._witnessUnit;
  set witnessUnit(String? witnessUnit) => _$this._witnessUnit = witnessUnit;

  MapBuilder<String, String>? _witnessUnitI18n;
  MapBuilder<String, String> get witnessUnitI18n =>
      _$this._witnessUnitI18n ??= MapBuilder<String, String>();
  set witnessUnitI18n(MapBuilder<String, String>? witnessUnitI18n) =>
      _$this._witnessUnitI18n = witnessUnitI18n;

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

  String? _contactPerson;
  String? get contactPerson => _$this._contactPerson;
  set contactPerson(String? contactPerson) =>
      _$this._contactPerson = contactPerson;

  MapBuilder<String, String>? _contactPersonI18n;
  MapBuilder<String, String> get contactPersonI18n =>
      _$this._contactPersonI18n ??= MapBuilder<String, String>();
  set contactPersonI18n(MapBuilder<String, String>? contactPersonI18n) =>
      _$this._contactPersonI18n = contactPersonI18n;

  String? _contactPhone;
  String? get contactPhone => _$this._contactPhone;
  set contactPhone(String? contactPhone) => _$this._contactPhone = contactPhone;

  String? _entrustedDate;
  String? get entrustedDate => _$this._entrustedDate;
  set entrustedDate(String? entrustedDate) =>
      _$this._entrustedDate = entrustedDate;

  ContractStatus? _status;
  ContractStatus? get status => _$this._status;
  set status(ContractStatus? status) => _$this._status = status;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  ContractBuilder() {
    Contract._defaults(this);
  }

  ContractBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _tenantId = $v.tenantId;
      _contractCode = $v.contractCode;
      _clientUnit = $v.clientUnit;
      _clientUnitI18n = $v.clientUnitI18n?.toBuilder();
      _projectName = $v.projectName;
      _projectNameI18n = $v.projectNameI18n?.toBuilder();
      _projectLocation = $v.projectLocation;
      _projectLocationI18n = $v.projectLocationI18n?.toBuilder();
      _constructionUnit = $v.constructionUnit;
      _constructionUnitI18n = $v.constructionUnitI18n?.toBuilder();
      _inspectionSpecialtyCode = $v.inspectionSpecialtyCode;
      _buildingUnit = $v.buildingUnit;
      _buildingUnitI18n = $v.buildingUnitI18n?.toBuilder();
      _supervisorUnit = $v.supervisorUnit;
      _supervisorUnitI18n = $v.supervisorUnitI18n?.toBuilder();
      _inspectionPerson = $v.inspectionPerson;
      _inspectionPersonI18n = $v.inspectionPersonI18n?.toBuilder();
      _inspectionPhone = $v.inspectionPhone;
      _witnessUnit = $v.witnessUnit;
      _witnessUnitI18n = $v.witnessUnitI18n?.toBuilder();
      _witness = $v.witness;
      _witnessI18n = $v.witnessI18n?.toBuilder();
      _witnessPhone = $v.witnessPhone;
      _contactPerson = $v.contactPerson;
      _contactPersonI18n = $v.contactPersonI18n?.toBuilder();
      _contactPhone = $v.contactPhone;
      _entrustedDate = $v.entrustedDate;
      _status = $v.status;
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Contract other) {
    _$v = other as _$Contract;
  }

  @override
  void update(void Function(ContractBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Contract build() => _build();

  _$Contract _build() {
    _$Contract _$result;
    try {
      _$result =
          _$v ??
          _$Contract._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'Contract', 'id'),
            tenantId: BuiltValueNullFieldError.checkNotNull(
              tenantId,
              r'Contract',
              'tenantId',
            ),
            contractCode: BuiltValueNullFieldError.checkNotNull(
              contractCode,
              r'Contract',
              'contractCode',
            ),
            clientUnit: BuiltValueNullFieldError.checkNotNull(
              clientUnit,
              r'Contract',
              'clientUnit',
            ),
            clientUnitI18n: _clientUnitI18n?.build(),
            projectName: BuiltValueNullFieldError.checkNotNull(
              projectName,
              r'Contract',
              'projectName',
            ),
            projectNameI18n: _projectNameI18n?.build(),
            projectLocation: projectLocation,
            projectLocationI18n: _projectLocationI18n?.build(),
            constructionUnit: BuiltValueNullFieldError.checkNotNull(
              constructionUnit,
              r'Contract',
              'constructionUnit',
            ),
            constructionUnitI18n: _constructionUnitI18n?.build(),
            inspectionSpecialtyCode: inspectionSpecialtyCode,
            buildingUnit: buildingUnit,
            buildingUnitI18n: _buildingUnitI18n?.build(),
            supervisorUnit: supervisorUnit,
            supervisorUnitI18n: _supervisorUnitI18n?.build(),
            inspectionPerson: inspectionPerson,
            inspectionPersonI18n: _inspectionPersonI18n?.build(),
            inspectionPhone: inspectionPhone,
            witnessUnit: BuiltValueNullFieldError.checkNotNull(
              witnessUnit,
              r'Contract',
              'witnessUnit',
            ),
            witnessUnitI18n: _witnessUnitI18n?.build(),
            witness: BuiltValueNullFieldError.checkNotNull(
              witness,
              r'Contract',
              'witness',
            ),
            witnessI18n: _witnessI18n?.build(),
            witnessPhone: witnessPhone,
            contactPerson: contactPerson,
            contactPersonI18n: _contactPersonI18n?.build(),
            contactPhone: contactPhone,
            entrustedDate: entrustedDate,
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'Contract',
              'status',
            ),
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'Contract',
              'createdAt',
            ),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt,
              r'Contract',
              'updatedAt',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'clientUnitI18n';
        _clientUnitI18n?.build();

        _$failedField = 'projectNameI18n';
        _projectNameI18n?.build();

        _$failedField = 'projectLocationI18n';
        _projectLocationI18n?.build();

        _$failedField = 'constructionUnitI18n';
        _constructionUnitI18n?.build();

        _$failedField = 'buildingUnitI18n';
        _buildingUnitI18n?.build();

        _$failedField = 'supervisorUnitI18n';
        _supervisorUnitI18n?.build();

        _$failedField = 'inspectionPersonI18n';
        _inspectionPersonI18n?.build();

        _$failedField = 'witnessUnitI18n';
        _witnessUnitI18n?.build();

        _$failedField = 'witnessI18n';
        _witnessI18n?.build();

        _$failedField = 'contactPersonI18n';
        _contactPersonI18n?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'Contract',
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
