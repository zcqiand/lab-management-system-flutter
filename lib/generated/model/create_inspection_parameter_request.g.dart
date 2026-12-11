// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_inspection_parameter_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreateInspectionParameterRequest
    extends CreateInspectionParameterRequest {
  @override
  final String code;
  @override
  final String name;
  @override
  final String? unit;
  @override
  final InspectionParameterSourceType? sourceType;
  @override
  final int? sortOrder;

  factory _$CreateInspectionParameterRequest([
    void Function(CreateInspectionParameterRequestBuilder)? updates,
  ]) => (CreateInspectionParameterRequestBuilder()..update(updates))._build();

  _$CreateInspectionParameterRequest._({
    required this.code,
    required this.name,
    this.unit,
    this.sourceType,
    this.sortOrder,
  }) : super._();
  @override
  CreateInspectionParameterRequest rebuild(
    void Function(CreateInspectionParameterRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CreateInspectionParameterRequestBuilder toBuilder() =>
      CreateInspectionParameterRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateInspectionParameterRequest &&
        code == other.code &&
        name == other.name &&
        unit == other.unit &&
        sourceType == other.sourceType &&
        sortOrder == other.sortOrder;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, unit.hashCode);
    _$hash = $jc(_$hash, sourceType.hashCode);
    _$hash = $jc(_$hash, sortOrder.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CreateInspectionParameterRequest')
          ..add('code', code)
          ..add('name', name)
          ..add('unit', unit)
          ..add('sourceType', sourceType)
          ..add('sortOrder', sortOrder))
        .toString();
  }
}

class CreateInspectionParameterRequestBuilder
    implements
        Builder<
          CreateInspectionParameterRequest,
          CreateInspectionParameterRequestBuilder
        > {
  _$CreateInspectionParameterRequest? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _unit;
  String? get unit => _$this._unit;
  set unit(String? unit) => _$this._unit = unit;

  InspectionParameterSourceType? _sourceType;
  InspectionParameterSourceType? get sourceType => _$this._sourceType;
  set sourceType(InspectionParameterSourceType? sourceType) =>
      _$this._sourceType = sourceType;

  int? _sortOrder;
  int? get sortOrder => _$this._sortOrder;
  set sortOrder(int? sortOrder) => _$this._sortOrder = sortOrder;

  CreateInspectionParameterRequestBuilder() {
    CreateInspectionParameterRequest._defaults(this);
  }

  CreateInspectionParameterRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _unit = $v.unit;
      _sourceType = $v.sourceType;
      _sortOrder = $v.sortOrder;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreateInspectionParameterRequest other) {
    _$v = other as _$CreateInspectionParameterRequest;
  }

  @override
  void update(void Function(CreateInspectionParameterRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateInspectionParameterRequest build() => _build();

  _$CreateInspectionParameterRequest _build() {
    final _$result =
        _$v ??
        _$CreateInspectionParameterRequest._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'CreateInspectionParameterRequest',
            'code',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'CreateInspectionParameterRequest',
            'name',
          ),
          unit: unit,
          sourceType: sourceType,
          sortOrder: sortOrder,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
