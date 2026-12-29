// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inspection_report_name.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$InspectionReportName extends InspectionReportName {
  @override
  final String code;
  @override
  final String name;
  @override
  final BuiltMap<String, String>? nameI18n;
  @override
  final String? fullName;
  @override
  final BuiltMap<String, String>? fullNameI18n;
  @override
  final String? templatePath;
  @override
  final String? summaryName;
  @override
  final BuiltMap<String, String>? summaryNameI18n;
  @override
  final String? description;
  @override
  final BuiltMap<String, String>? descriptionI18n;
  @override
  final int sortOrder;
  @override
  final String createdAt;
  @override
  final String updatedAt;

  factory _$InspectionReportName([
    void Function(InspectionReportNameBuilder)? updates,
  ]) => (InspectionReportNameBuilder()..update(updates))._build();

  _$InspectionReportName._({
    required this.code,
    required this.name,
    this.nameI18n,
    this.fullName,
    this.fullNameI18n,
    this.templatePath,
    this.summaryName,
    this.summaryNameI18n,
    this.description,
    this.descriptionI18n,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  }) : super._();
  @override
  InspectionReportName rebuild(
    void Function(InspectionReportNameBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  InspectionReportNameBuilder toBuilder() =>
      InspectionReportNameBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InspectionReportName &&
        code == other.code &&
        name == other.name &&
        nameI18n == other.nameI18n &&
        fullName == other.fullName &&
        fullNameI18n == other.fullNameI18n &&
        templatePath == other.templatePath &&
        summaryName == other.summaryName &&
        summaryNameI18n == other.summaryNameI18n &&
        description == other.description &&
        descriptionI18n == other.descriptionI18n &&
        sortOrder == other.sortOrder &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, nameI18n.hashCode);
    _$hash = $jc(_$hash, fullName.hashCode);
    _$hash = $jc(_$hash, fullNameI18n.hashCode);
    _$hash = $jc(_$hash, templatePath.hashCode);
    _$hash = $jc(_$hash, summaryName.hashCode);
    _$hash = $jc(_$hash, summaryNameI18n.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, descriptionI18n.hashCode);
    _$hash = $jc(_$hash, sortOrder.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'InspectionReportName')
          ..add('code', code)
          ..add('name', name)
          ..add('nameI18n', nameI18n)
          ..add('fullName', fullName)
          ..add('fullNameI18n', fullNameI18n)
          ..add('templatePath', templatePath)
          ..add('summaryName', summaryName)
          ..add('summaryNameI18n', summaryNameI18n)
          ..add('description', description)
          ..add('descriptionI18n', descriptionI18n)
          ..add('sortOrder', sortOrder)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class InspectionReportNameBuilder
    implements Builder<InspectionReportName, InspectionReportNameBuilder> {
  _$InspectionReportName? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  MapBuilder<String, String>? _nameI18n;
  MapBuilder<String, String> get nameI18n =>
      _$this._nameI18n ??= MapBuilder<String, String>();
  set nameI18n(MapBuilder<String, String>? nameI18n) =>
      _$this._nameI18n = nameI18n;

  String? _fullName;
  String? get fullName => _$this._fullName;
  set fullName(String? fullName) => _$this._fullName = fullName;

  MapBuilder<String, String>? _fullNameI18n;
  MapBuilder<String, String> get fullNameI18n =>
      _$this._fullNameI18n ??= MapBuilder<String, String>();
  set fullNameI18n(MapBuilder<String, String>? fullNameI18n) =>
      _$this._fullNameI18n = fullNameI18n;

  String? _templatePath;
  String? get templatePath => _$this._templatePath;
  set templatePath(String? templatePath) => _$this._templatePath = templatePath;

  String? _summaryName;
  String? get summaryName => _$this._summaryName;
  set summaryName(String? summaryName) => _$this._summaryName = summaryName;

  MapBuilder<String, String>? _summaryNameI18n;
  MapBuilder<String, String> get summaryNameI18n =>
      _$this._summaryNameI18n ??= MapBuilder<String, String>();
  set summaryNameI18n(MapBuilder<String, String>? summaryNameI18n) =>
      _$this._summaryNameI18n = summaryNameI18n;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  MapBuilder<String, String>? _descriptionI18n;
  MapBuilder<String, String> get descriptionI18n =>
      _$this._descriptionI18n ??= MapBuilder<String, String>();
  set descriptionI18n(MapBuilder<String, String>? descriptionI18n) =>
      _$this._descriptionI18n = descriptionI18n;

  int? _sortOrder;
  int? get sortOrder => _$this._sortOrder;
  set sortOrder(int? sortOrder) => _$this._sortOrder = sortOrder;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  InspectionReportNameBuilder() {
    InspectionReportName._defaults(this);
  }

  InspectionReportNameBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _nameI18n = $v.nameI18n?.toBuilder();
      _fullName = $v.fullName;
      _fullNameI18n = $v.fullNameI18n?.toBuilder();
      _templatePath = $v.templatePath;
      _summaryName = $v.summaryName;
      _summaryNameI18n = $v.summaryNameI18n?.toBuilder();
      _description = $v.description;
      _descriptionI18n = $v.descriptionI18n?.toBuilder();
      _sortOrder = $v.sortOrder;
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InspectionReportName other) {
    _$v = other as _$InspectionReportName;
  }

  @override
  void update(void Function(InspectionReportNameBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InspectionReportName build() => _build();

  _$InspectionReportName _build() {
    _$InspectionReportName _$result;
    try {
      _$result =
          _$v ??
          _$InspectionReportName._(
            code: BuiltValueNullFieldError.checkNotNull(
              code,
              r'InspectionReportName',
              'code',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'InspectionReportName',
              'name',
            ),
            nameI18n: _nameI18n?.build(),
            fullName: fullName,
            fullNameI18n: _fullNameI18n?.build(),
            templatePath: templatePath,
            summaryName: summaryName,
            summaryNameI18n: _summaryNameI18n?.build(),
            description: description,
            descriptionI18n: _descriptionI18n?.build(),
            sortOrder: BuiltValueNullFieldError.checkNotNull(
              sortOrder,
              r'InspectionReportName',
              'sortOrder',
            ),
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'InspectionReportName',
              'createdAt',
            ),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt,
              r'InspectionReportName',
              'updatedAt',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'nameI18n';
        _nameI18n?.build();

        _$failedField = 'fullNameI18n';
        _fullNameI18n?.build();

        _$failedField = 'summaryNameI18n';
        _summaryNameI18n?.build();

        _$failedField = 'descriptionI18n';
        _descriptionI18n?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'InspectionReportName',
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
