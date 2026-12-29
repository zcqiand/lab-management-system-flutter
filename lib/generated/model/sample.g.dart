// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sample.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Sample extends Sample {
  @override
  final String id;
  @override
  final String tenantId;
  @override
  final String receiptId;
  @override
  final String sampleCode;
  @override
  final String? sampleName;
  @override
  final BuiltMap<String, String>? sampleNameI18n;
  @override
  final String? model;
  @override
  final String? specification;
  @override
  final BuiltMap<String, String>? specificationI18n;
  @override
  final String? grade;
  @override
  final String? brand;
  @override
  final String? manufacturer;
  @override
  final BuiltMap<String, String>? manufacturerI18n;
  @override
  final String? structuralPart;
  @override
  final BuiltMap<String, String>? structuralPartI18n;
  @override
  final String? representQuantity;
  @override
  final BuiltMap<String, String>? representQuantityI18n;
  @override
  final String? sampleQuantity;
  @override
  final BuiltMap<String, String>? sampleQuantityI18n;
  @override
  final String? batchNumber;
  @override
  final String? supplyUnit;
  @override
  final BuiltMap<String, String>? supplyUnitI18n;
  @override
  final String? arrivalDate;
  @override
  final String? samplingDate;
  @override
  final BuiltMap<String, String> ext;
  @override
  final String? remark;
  @override
  final String createdAt;
  @override
  final String updatedAt;

  factory _$Sample([void Function(SampleBuilder)? updates]) =>
      (SampleBuilder()..update(updates))._build();

  _$Sample._({
    required this.id,
    required this.tenantId,
    required this.receiptId,
    required this.sampleCode,
    this.sampleName,
    this.sampleNameI18n,
    this.model,
    this.specification,
    this.specificationI18n,
    this.grade,
    this.brand,
    this.manufacturer,
    this.manufacturerI18n,
    this.structuralPart,
    this.structuralPartI18n,
    this.representQuantity,
    this.representQuantityI18n,
    this.sampleQuantity,
    this.sampleQuantityI18n,
    this.batchNumber,
    this.supplyUnit,
    this.supplyUnitI18n,
    this.arrivalDate,
    this.samplingDate,
    required this.ext,
    this.remark,
    required this.createdAt,
    required this.updatedAt,
  }) : super._();
  @override
  Sample rebuild(void Function(SampleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SampleBuilder toBuilder() => SampleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Sample &&
        id == other.id &&
        tenantId == other.tenantId &&
        receiptId == other.receiptId &&
        sampleCode == other.sampleCode &&
        sampleName == other.sampleName &&
        sampleNameI18n == other.sampleNameI18n &&
        model == other.model &&
        specification == other.specification &&
        specificationI18n == other.specificationI18n &&
        grade == other.grade &&
        brand == other.brand &&
        manufacturer == other.manufacturer &&
        manufacturerI18n == other.manufacturerI18n &&
        structuralPart == other.structuralPart &&
        structuralPartI18n == other.structuralPartI18n &&
        representQuantity == other.representQuantity &&
        representQuantityI18n == other.representQuantityI18n &&
        sampleQuantity == other.sampleQuantity &&
        sampleQuantityI18n == other.sampleQuantityI18n &&
        batchNumber == other.batchNumber &&
        supplyUnit == other.supplyUnit &&
        supplyUnitI18n == other.supplyUnitI18n &&
        arrivalDate == other.arrivalDate &&
        samplingDate == other.samplingDate &&
        ext == other.ext &&
        remark == other.remark &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, tenantId.hashCode);
    _$hash = $jc(_$hash, receiptId.hashCode);
    _$hash = $jc(_$hash, sampleCode.hashCode);
    _$hash = $jc(_$hash, sampleName.hashCode);
    _$hash = $jc(_$hash, sampleNameI18n.hashCode);
    _$hash = $jc(_$hash, model.hashCode);
    _$hash = $jc(_$hash, specification.hashCode);
    _$hash = $jc(_$hash, specificationI18n.hashCode);
    _$hash = $jc(_$hash, grade.hashCode);
    _$hash = $jc(_$hash, brand.hashCode);
    _$hash = $jc(_$hash, manufacturer.hashCode);
    _$hash = $jc(_$hash, manufacturerI18n.hashCode);
    _$hash = $jc(_$hash, structuralPart.hashCode);
    _$hash = $jc(_$hash, structuralPartI18n.hashCode);
    _$hash = $jc(_$hash, representQuantity.hashCode);
    _$hash = $jc(_$hash, representQuantityI18n.hashCode);
    _$hash = $jc(_$hash, sampleQuantity.hashCode);
    _$hash = $jc(_$hash, sampleQuantityI18n.hashCode);
    _$hash = $jc(_$hash, batchNumber.hashCode);
    _$hash = $jc(_$hash, supplyUnit.hashCode);
    _$hash = $jc(_$hash, supplyUnitI18n.hashCode);
    _$hash = $jc(_$hash, arrivalDate.hashCode);
    _$hash = $jc(_$hash, samplingDate.hashCode);
    _$hash = $jc(_$hash, ext.hashCode);
    _$hash = $jc(_$hash, remark.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Sample')
          ..add('id', id)
          ..add('tenantId', tenantId)
          ..add('receiptId', receiptId)
          ..add('sampleCode', sampleCode)
          ..add('sampleName', sampleName)
          ..add('sampleNameI18n', sampleNameI18n)
          ..add('model', model)
          ..add('specification', specification)
          ..add('specificationI18n', specificationI18n)
          ..add('grade', grade)
          ..add('brand', brand)
          ..add('manufacturer', manufacturer)
          ..add('manufacturerI18n', manufacturerI18n)
          ..add('structuralPart', structuralPart)
          ..add('structuralPartI18n', structuralPartI18n)
          ..add('representQuantity', representQuantity)
          ..add('representQuantityI18n', representQuantityI18n)
          ..add('sampleQuantity', sampleQuantity)
          ..add('sampleQuantityI18n', sampleQuantityI18n)
          ..add('batchNumber', batchNumber)
          ..add('supplyUnit', supplyUnit)
          ..add('supplyUnitI18n', supplyUnitI18n)
          ..add('arrivalDate', arrivalDate)
          ..add('samplingDate', samplingDate)
          ..add('ext', ext)
          ..add('remark', remark)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class SampleBuilder implements Builder<Sample, SampleBuilder> {
  _$Sample? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _tenantId;
  String? get tenantId => _$this._tenantId;
  set tenantId(String? tenantId) => _$this._tenantId = tenantId;

  String? _receiptId;
  String? get receiptId => _$this._receiptId;
  set receiptId(String? receiptId) => _$this._receiptId = receiptId;

  String? _sampleCode;
  String? get sampleCode => _$this._sampleCode;
  set sampleCode(String? sampleCode) => _$this._sampleCode = sampleCode;

  String? _sampleName;
  String? get sampleName => _$this._sampleName;
  set sampleName(String? sampleName) => _$this._sampleName = sampleName;

  MapBuilder<String, String>? _sampleNameI18n;
  MapBuilder<String, String> get sampleNameI18n =>
      _$this._sampleNameI18n ??= MapBuilder<String, String>();
  set sampleNameI18n(MapBuilder<String, String>? sampleNameI18n) =>
      _$this._sampleNameI18n = sampleNameI18n;

  String? _model;
  String? get model => _$this._model;
  set model(String? model) => _$this._model = model;

  String? _specification;
  String? get specification => _$this._specification;
  set specification(String? specification) =>
      _$this._specification = specification;

  MapBuilder<String, String>? _specificationI18n;
  MapBuilder<String, String> get specificationI18n =>
      _$this._specificationI18n ??= MapBuilder<String, String>();
  set specificationI18n(MapBuilder<String, String>? specificationI18n) =>
      _$this._specificationI18n = specificationI18n;

  String? _grade;
  String? get grade => _$this._grade;
  set grade(String? grade) => _$this._grade = grade;

  String? _brand;
  String? get brand => _$this._brand;
  set brand(String? brand) => _$this._brand = brand;

  String? _manufacturer;
  String? get manufacturer => _$this._manufacturer;
  set manufacturer(String? manufacturer) => _$this._manufacturer = manufacturer;

  MapBuilder<String, String>? _manufacturerI18n;
  MapBuilder<String, String> get manufacturerI18n =>
      _$this._manufacturerI18n ??= MapBuilder<String, String>();
  set manufacturerI18n(MapBuilder<String, String>? manufacturerI18n) =>
      _$this._manufacturerI18n = manufacturerI18n;

  String? _structuralPart;
  String? get structuralPart => _$this._structuralPart;
  set structuralPart(String? structuralPart) =>
      _$this._structuralPart = structuralPart;

  MapBuilder<String, String>? _structuralPartI18n;
  MapBuilder<String, String> get structuralPartI18n =>
      _$this._structuralPartI18n ??= MapBuilder<String, String>();
  set structuralPartI18n(MapBuilder<String, String>? structuralPartI18n) =>
      _$this._structuralPartI18n = structuralPartI18n;

  String? _representQuantity;
  String? get representQuantity => _$this._representQuantity;
  set representQuantity(String? representQuantity) =>
      _$this._representQuantity = representQuantity;

  MapBuilder<String, String>? _representQuantityI18n;
  MapBuilder<String, String> get representQuantityI18n =>
      _$this._representQuantityI18n ??= MapBuilder<String, String>();
  set representQuantityI18n(
    MapBuilder<String, String>? representQuantityI18n,
  ) => _$this._representQuantityI18n = representQuantityI18n;

  String? _sampleQuantity;
  String? get sampleQuantity => _$this._sampleQuantity;
  set sampleQuantity(String? sampleQuantity) =>
      _$this._sampleQuantity = sampleQuantity;

  MapBuilder<String, String>? _sampleQuantityI18n;
  MapBuilder<String, String> get sampleQuantityI18n =>
      _$this._sampleQuantityI18n ??= MapBuilder<String, String>();
  set sampleQuantityI18n(MapBuilder<String, String>? sampleQuantityI18n) =>
      _$this._sampleQuantityI18n = sampleQuantityI18n;

  String? _batchNumber;
  String? get batchNumber => _$this._batchNumber;
  set batchNumber(String? batchNumber) => _$this._batchNumber = batchNumber;

  String? _supplyUnit;
  String? get supplyUnit => _$this._supplyUnit;
  set supplyUnit(String? supplyUnit) => _$this._supplyUnit = supplyUnit;

  MapBuilder<String, String>? _supplyUnitI18n;
  MapBuilder<String, String> get supplyUnitI18n =>
      _$this._supplyUnitI18n ??= MapBuilder<String, String>();
  set supplyUnitI18n(MapBuilder<String, String>? supplyUnitI18n) =>
      _$this._supplyUnitI18n = supplyUnitI18n;

  String? _arrivalDate;
  String? get arrivalDate => _$this._arrivalDate;
  set arrivalDate(String? arrivalDate) => _$this._arrivalDate = arrivalDate;

  String? _samplingDate;
  String? get samplingDate => _$this._samplingDate;
  set samplingDate(String? samplingDate) => _$this._samplingDate = samplingDate;

  MapBuilder<String, String>? _ext;
  MapBuilder<String, String> get ext =>
      _$this._ext ??= MapBuilder<String, String>();
  set ext(MapBuilder<String, String>? ext) => _$this._ext = ext;

  String? _remark;
  String? get remark => _$this._remark;
  set remark(String? remark) => _$this._remark = remark;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  SampleBuilder() {
    Sample._defaults(this);
  }

  SampleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _tenantId = $v.tenantId;
      _receiptId = $v.receiptId;
      _sampleCode = $v.sampleCode;
      _sampleName = $v.sampleName;
      _sampleNameI18n = $v.sampleNameI18n?.toBuilder();
      _model = $v.model;
      _specification = $v.specification;
      _specificationI18n = $v.specificationI18n?.toBuilder();
      _grade = $v.grade;
      _brand = $v.brand;
      _manufacturer = $v.manufacturer;
      _manufacturerI18n = $v.manufacturerI18n?.toBuilder();
      _structuralPart = $v.structuralPart;
      _structuralPartI18n = $v.structuralPartI18n?.toBuilder();
      _representQuantity = $v.representQuantity;
      _representQuantityI18n = $v.representQuantityI18n?.toBuilder();
      _sampleQuantity = $v.sampleQuantity;
      _sampleQuantityI18n = $v.sampleQuantityI18n?.toBuilder();
      _batchNumber = $v.batchNumber;
      _supplyUnit = $v.supplyUnit;
      _supplyUnitI18n = $v.supplyUnitI18n?.toBuilder();
      _arrivalDate = $v.arrivalDate;
      _samplingDate = $v.samplingDate;
      _ext = $v.ext.toBuilder();
      _remark = $v.remark;
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Sample other) {
    _$v = other as _$Sample;
  }

  @override
  void update(void Function(SampleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Sample build() => _build();

  _$Sample _build() {
    _$Sample _$result;
    try {
      _$result =
          _$v ??
          _$Sample._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'Sample', 'id'),
            tenantId: BuiltValueNullFieldError.checkNotNull(
              tenantId,
              r'Sample',
              'tenantId',
            ),
            receiptId: BuiltValueNullFieldError.checkNotNull(
              receiptId,
              r'Sample',
              'receiptId',
            ),
            sampleCode: BuiltValueNullFieldError.checkNotNull(
              sampleCode,
              r'Sample',
              'sampleCode',
            ),
            sampleName: sampleName,
            sampleNameI18n: _sampleNameI18n?.build(),
            model: model,
            specification: specification,
            specificationI18n: _specificationI18n?.build(),
            grade: grade,
            brand: brand,
            manufacturer: manufacturer,
            manufacturerI18n: _manufacturerI18n?.build(),
            structuralPart: structuralPart,
            structuralPartI18n: _structuralPartI18n?.build(),
            representQuantity: representQuantity,
            representQuantityI18n: _representQuantityI18n?.build(),
            sampleQuantity: sampleQuantity,
            sampleQuantityI18n: _sampleQuantityI18n?.build(),
            batchNumber: batchNumber,
            supplyUnit: supplyUnit,
            supplyUnitI18n: _supplyUnitI18n?.build(),
            arrivalDate: arrivalDate,
            samplingDate: samplingDate,
            ext: ext.build(),
            remark: remark,
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'Sample',
              'createdAt',
            ),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt,
              r'Sample',
              'updatedAt',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'sampleNameI18n';
        _sampleNameI18n?.build();

        _$failedField = 'specificationI18n';
        _specificationI18n?.build();

        _$failedField = 'manufacturerI18n';
        _manufacturerI18n?.build();

        _$failedField = 'structuralPartI18n';
        _structuralPartI18n?.build();

        _$failedField = 'representQuantityI18n';
        _representQuantityI18n?.build();

        _$failedField = 'sampleQuantityI18n';
        _sampleQuantityI18n?.build();

        _$failedField = 'supplyUnitI18n';
        _supplyUnitI18n?.build();

        _$failedField = 'ext';
        ext.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'Sample',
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
