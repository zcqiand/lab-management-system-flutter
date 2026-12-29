// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'technical_requirement.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TechnicalRequirement extends TechnicalRequirement {
  @override
  final String inspectionObjectCode;
  @override
  final String inspectionParameterCode;
  @override
  final String judgmentStandardCode;
  @override
  final String? conditions;
  @override
  final RequirementValueType valueType;
  @override
  final num? minValue;
  @override
  final num? maxValue;
  @override
  final String? targetValue;
  @override
  final String? expression;
  @override
  final String? unit;
  @override
  final BuiltMap<String, String>? unitI18n;
  @override
  final RequirementComparison comparison;
  @override
  final RequirementJudgmentMode judgmentMode;
  @override
  final RequirementVerificationStatus verificationStatus;
  @override
  final String? clause;
  @override
  final BuiltMap<String, String>? clauseI18n;
  @override
  final int? sourcePage;
  @override
  final String? sourceHash;
  @override
  final String? brand;
  @override
  final String? model;
  @override
  final String? grade;
  @override
  final String? spec;
  @override
  final String? sieve;
  @override
  final String? remark;
  @override
  final BuiltMap<String, String>? remarkI18n;
  @override
  final int sortOrder;
  @override
  final String createdAt;
  @override
  final String updatedAt;

  factory _$TechnicalRequirement([
    void Function(TechnicalRequirementBuilder)? updates,
  ]) => (TechnicalRequirementBuilder()..update(updates))._build();

  _$TechnicalRequirement._({
    required this.inspectionObjectCode,
    required this.inspectionParameterCode,
    required this.judgmentStandardCode,
    this.conditions,
    required this.valueType,
    this.minValue,
    this.maxValue,
    this.targetValue,
    this.expression,
    this.unit,
    this.unitI18n,
    required this.comparison,
    required this.judgmentMode,
    required this.verificationStatus,
    this.clause,
    this.clauseI18n,
    this.sourcePage,
    this.sourceHash,
    this.brand,
    this.model,
    this.grade,
    this.spec,
    this.sieve,
    this.remark,
    this.remarkI18n,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  }) : super._();
  @override
  TechnicalRequirement rebuild(
    void Function(TechnicalRequirementBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  TechnicalRequirementBuilder toBuilder() =>
      TechnicalRequirementBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TechnicalRequirement &&
        inspectionObjectCode == other.inspectionObjectCode &&
        inspectionParameterCode == other.inspectionParameterCode &&
        judgmentStandardCode == other.judgmentStandardCode &&
        conditions == other.conditions &&
        valueType == other.valueType &&
        minValue == other.minValue &&
        maxValue == other.maxValue &&
        targetValue == other.targetValue &&
        expression == other.expression &&
        unit == other.unit &&
        unitI18n == other.unitI18n &&
        comparison == other.comparison &&
        judgmentMode == other.judgmentMode &&
        verificationStatus == other.verificationStatus &&
        clause == other.clause &&
        clauseI18n == other.clauseI18n &&
        sourcePage == other.sourcePage &&
        sourceHash == other.sourceHash &&
        brand == other.brand &&
        model == other.model &&
        grade == other.grade &&
        spec == other.spec &&
        sieve == other.sieve &&
        remark == other.remark &&
        remarkI18n == other.remarkI18n &&
        sortOrder == other.sortOrder &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, inspectionObjectCode.hashCode);
    _$hash = $jc(_$hash, inspectionParameterCode.hashCode);
    _$hash = $jc(_$hash, judgmentStandardCode.hashCode);
    _$hash = $jc(_$hash, conditions.hashCode);
    _$hash = $jc(_$hash, valueType.hashCode);
    _$hash = $jc(_$hash, minValue.hashCode);
    _$hash = $jc(_$hash, maxValue.hashCode);
    _$hash = $jc(_$hash, targetValue.hashCode);
    _$hash = $jc(_$hash, expression.hashCode);
    _$hash = $jc(_$hash, unit.hashCode);
    _$hash = $jc(_$hash, unitI18n.hashCode);
    _$hash = $jc(_$hash, comparison.hashCode);
    _$hash = $jc(_$hash, judgmentMode.hashCode);
    _$hash = $jc(_$hash, verificationStatus.hashCode);
    _$hash = $jc(_$hash, clause.hashCode);
    _$hash = $jc(_$hash, clauseI18n.hashCode);
    _$hash = $jc(_$hash, sourcePage.hashCode);
    _$hash = $jc(_$hash, sourceHash.hashCode);
    _$hash = $jc(_$hash, brand.hashCode);
    _$hash = $jc(_$hash, model.hashCode);
    _$hash = $jc(_$hash, grade.hashCode);
    _$hash = $jc(_$hash, spec.hashCode);
    _$hash = $jc(_$hash, sieve.hashCode);
    _$hash = $jc(_$hash, remark.hashCode);
    _$hash = $jc(_$hash, remarkI18n.hashCode);
    _$hash = $jc(_$hash, sortOrder.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TechnicalRequirement')
          ..add('inspectionObjectCode', inspectionObjectCode)
          ..add('inspectionParameterCode', inspectionParameterCode)
          ..add('judgmentStandardCode', judgmentStandardCode)
          ..add('conditions', conditions)
          ..add('valueType', valueType)
          ..add('minValue', minValue)
          ..add('maxValue', maxValue)
          ..add('targetValue', targetValue)
          ..add('expression', expression)
          ..add('unit', unit)
          ..add('unitI18n', unitI18n)
          ..add('comparison', comparison)
          ..add('judgmentMode', judgmentMode)
          ..add('verificationStatus', verificationStatus)
          ..add('clause', clause)
          ..add('clauseI18n', clauseI18n)
          ..add('sourcePage', sourcePage)
          ..add('sourceHash', sourceHash)
          ..add('brand', brand)
          ..add('model', model)
          ..add('grade', grade)
          ..add('spec', spec)
          ..add('sieve', sieve)
          ..add('remark', remark)
          ..add('remarkI18n', remarkI18n)
          ..add('sortOrder', sortOrder)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class TechnicalRequirementBuilder
    implements Builder<TechnicalRequirement, TechnicalRequirementBuilder> {
  _$TechnicalRequirement? _$v;

  String? _inspectionObjectCode;
  String? get inspectionObjectCode => _$this._inspectionObjectCode;
  set inspectionObjectCode(String? inspectionObjectCode) =>
      _$this._inspectionObjectCode = inspectionObjectCode;

  String? _inspectionParameterCode;
  String? get inspectionParameterCode => _$this._inspectionParameterCode;
  set inspectionParameterCode(String? inspectionParameterCode) =>
      _$this._inspectionParameterCode = inspectionParameterCode;

  String? _judgmentStandardCode;
  String? get judgmentStandardCode => _$this._judgmentStandardCode;
  set judgmentStandardCode(String? judgmentStandardCode) =>
      _$this._judgmentStandardCode = judgmentStandardCode;

  String? _conditions;
  String? get conditions => _$this._conditions;
  set conditions(String? conditions) => _$this._conditions = conditions;

  RequirementValueType? _valueType;
  RequirementValueType? get valueType => _$this._valueType;
  set valueType(RequirementValueType? valueType) =>
      _$this._valueType = valueType;

  num? _minValue;
  num? get minValue => _$this._minValue;
  set minValue(num? minValue) => _$this._minValue = minValue;

  num? _maxValue;
  num? get maxValue => _$this._maxValue;
  set maxValue(num? maxValue) => _$this._maxValue = maxValue;

  String? _targetValue;
  String? get targetValue => _$this._targetValue;
  set targetValue(String? targetValue) => _$this._targetValue = targetValue;

  String? _expression;
  String? get expression => _$this._expression;
  set expression(String? expression) => _$this._expression = expression;

  String? _unit;
  String? get unit => _$this._unit;
  set unit(String? unit) => _$this._unit = unit;

  MapBuilder<String, String>? _unitI18n;
  MapBuilder<String, String> get unitI18n =>
      _$this._unitI18n ??= MapBuilder<String, String>();
  set unitI18n(MapBuilder<String, String>? unitI18n) =>
      _$this._unitI18n = unitI18n;

  RequirementComparison? _comparison;
  RequirementComparison? get comparison => _$this._comparison;
  set comparison(RequirementComparison? comparison) =>
      _$this._comparison = comparison;

  RequirementJudgmentMode? _judgmentMode;
  RequirementJudgmentMode? get judgmentMode => _$this._judgmentMode;
  set judgmentMode(RequirementJudgmentMode? judgmentMode) =>
      _$this._judgmentMode = judgmentMode;

  RequirementVerificationStatus? _verificationStatus;
  RequirementVerificationStatus? get verificationStatus =>
      _$this._verificationStatus;
  set verificationStatus(RequirementVerificationStatus? verificationStatus) =>
      _$this._verificationStatus = verificationStatus;

  String? _clause;
  String? get clause => _$this._clause;
  set clause(String? clause) => _$this._clause = clause;

  MapBuilder<String, String>? _clauseI18n;
  MapBuilder<String, String> get clauseI18n =>
      _$this._clauseI18n ??= MapBuilder<String, String>();
  set clauseI18n(MapBuilder<String, String>? clauseI18n) =>
      _$this._clauseI18n = clauseI18n;

  int? _sourcePage;
  int? get sourcePage => _$this._sourcePage;
  set sourcePage(int? sourcePage) => _$this._sourcePage = sourcePage;

  String? _sourceHash;
  String? get sourceHash => _$this._sourceHash;
  set sourceHash(String? sourceHash) => _$this._sourceHash = sourceHash;

  String? _brand;
  String? get brand => _$this._brand;
  set brand(String? brand) => _$this._brand = brand;

  String? _model;
  String? get model => _$this._model;
  set model(String? model) => _$this._model = model;

  String? _grade;
  String? get grade => _$this._grade;
  set grade(String? grade) => _$this._grade = grade;

  String? _spec;
  String? get spec => _$this._spec;
  set spec(String? spec) => _$this._spec = spec;

  String? _sieve;
  String? get sieve => _$this._sieve;
  set sieve(String? sieve) => _$this._sieve = sieve;

  String? _remark;
  String? get remark => _$this._remark;
  set remark(String? remark) => _$this._remark = remark;

  MapBuilder<String, String>? _remarkI18n;
  MapBuilder<String, String> get remarkI18n =>
      _$this._remarkI18n ??= MapBuilder<String, String>();
  set remarkI18n(MapBuilder<String, String>? remarkI18n) =>
      _$this._remarkI18n = remarkI18n;

  int? _sortOrder;
  int? get sortOrder => _$this._sortOrder;
  set sortOrder(int? sortOrder) => _$this._sortOrder = sortOrder;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  TechnicalRequirementBuilder() {
    TechnicalRequirement._defaults(this);
  }

  TechnicalRequirementBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _inspectionObjectCode = $v.inspectionObjectCode;
      _inspectionParameterCode = $v.inspectionParameterCode;
      _judgmentStandardCode = $v.judgmentStandardCode;
      _conditions = $v.conditions;
      _valueType = $v.valueType;
      _minValue = $v.minValue;
      _maxValue = $v.maxValue;
      _targetValue = $v.targetValue;
      _expression = $v.expression;
      _unit = $v.unit;
      _unitI18n = $v.unitI18n?.toBuilder();
      _comparison = $v.comparison;
      _judgmentMode = $v.judgmentMode;
      _verificationStatus = $v.verificationStatus;
      _clause = $v.clause;
      _clauseI18n = $v.clauseI18n?.toBuilder();
      _sourcePage = $v.sourcePage;
      _sourceHash = $v.sourceHash;
      _brand = $v.brand;
      _model = $v.model;
      _grade = $v.grade;
      _spec = $v.spec;
      _sieve = $v.sieve;
      _remark = $v.remark;
      _remarkI18n = $v.remarkI18n?.toBuilder();
      _sortOrder = $v.sortOrder;
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TechnicalRequirement other) {
    _$v = other as _$TechnicalRequirement;
  }

  @override
  void update(void Function(TechnicalRequirementBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TechnicalRequirement build() => _build();

  _$TechnicalRequirement _build() {
    _$TechnicalRequirement _$result;
    try {
      _$result =
          _$v ??
          _$TechnicalRequirement._(
            inspectionObjectCode: BuiltValueNullFieldError.checkNotNull(
              inspectionObjectCode,
              r'TechnicalRequirement',
              'inspectionObjectCode',
            ),
            inspectionParameterCode: BuiltValueNullFieldError.checkNotNull(
              inspectionParameterCode,
              r'TechnicalRequirement',
              'inspectionParameterCode',
            ),
            judgmentStandardCode: BuiltValueNullFieldError.checkNotNull(
              judgmentStandardCode,
              r'TechnicalRequirement',
              'judgmentStandardCode',
            ),
            conditions: conditions,
            valueType: BuiltValueNullFieldError.checkNotNull(
              valueType,
              r'TechnicalRequirement',
              'valueType',
            ),
            minValue: minValue,
            maxValue: maxValue,
            targetValue: targetValue,
            expression: expression,
            unit: unit,
            unitI18n: _unitI18n?.build(),
            comparison: BuiltValueNullFieldError.checkNotNull(
              comparison,
              r'TechnicalRequirement',
              'comparison',
            ),
            judgmentMode: BuiltValueNullFieldError.checkNotNull(
              judgmentMode,
              r'TechnicalRequirement',
              'judgmentMode',
            ),
            verificationStatus: BuiltValueNullFieldError.checkNotNull(
              verificationStatus,
              r'TechnicalRequirement',
              'verificationStatus',
            ),
            clause: clause,
            clauseI18n: _clauseI18n?.build(),
            sourcePage: sourcePage,
            sourceHash: sourceHash,
            brand: brand,
            model: model,
            grade: grade,
            spec: spec,
            sieve: sieve,
            remark: remark,
            remarkI18n: _remarkI18n?.build(),
            sortOrder: BuiltValueNullFieldError.checkNotNull(
              sortOrder,
              r'TechnicalRequirement',
              'sortOrder',
            ),
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'TechnicalRequirement',
              'createdAt',
            ),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt,
              r'TechnicalRequirement',
              'updatedAt',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'unitI18n';
        _unitI18n?.build();

        _$failedField = 'clauseI18n';
        _clauseI18n?.build();

        _$failedField = 'remarkI18n';
        _remarkI18n?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'TechnicalRequirement',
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
