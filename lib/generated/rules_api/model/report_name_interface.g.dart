// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_name_interface.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReportNameInterface extends ReportNameInterface {
  @override
  final String code;
  @override
  final String? name;
  @override
  final String? description;
  @override
  final int version;
  @override
  final BuiltMap<String, JsonObject?>? config;
  @override
  final String createdAt;
  @override
  final String updatedAt;

  factory _$ReportNameInterface([
    void Function(ReportNameInterfaceBuilder)? updates,
  ]) => (ReportNameInterfaceBuilder()..update(updates))._build();

  _$ReportNameInterface._({
    required this.code,
    this.name,
    this.description,
    required this.version,
    this.config,
    required this.createdAt,
    required this.updatedAt,
  }) : super._();
  @override
  ReportNameInterface rebuild(
    void Function(ReportNameInterfaceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReportNameInterfaceBuilder toBuilder() =>
      ReportNameInterfaceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReportNameInterface &&
        code == other.code &&
        name == other.name &&
        description == other.description &&
        version == other.version &&
        config == other.config &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, config.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReportNameInterface')
          ..add('code', code)
          ..add('name', name)
          ..add('description', description)
          ..add('version', version)
          ..add('config', config)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class ReportNameInterfaceBuilder
    implements Builder<ReportNameInterface, ReportNameInterfaceBuilder> {
  _$ReportNameInterface? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  MapBuilder<String, JsonObject?>? _config;
  MapBuilder<String, JsonObject?> get config =>
      _$this._config ??= MapBuilder<String, JsonObject?>();
  set config(MapBuilder<String, JsonObject?>? config) =>
      _$this._config = config;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  ReportNameInterfaceBuilder() {
    ReportNameInterface._defaults(this);
  }

  ReportNameInterfaceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _description = $v.description;
      _version = $v.version;
      _config = $v.config?.toBuilder();
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReportNameInterface other) {
    _$v = other as _$ReportNameInterface;
  }

  @override
  void update(void Function(ReportNameInterfaceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReportNameInterface build() => _build();

  _$ReportNameInterface _build() {
    _$ReportNameInterface _$result;
    try {
      _$result =
          _$v ??
          _$ReportNameInterface._(
            code: BuiltValueNullFieldError.checkNotNull(
              code,
              r'ReportNameInterface',
              'code',
            ),
            name: name,
            description: description,
            version: BuiltValueNullFieldError.checkNotNull(
              version,
              r'ReportNameInterface',
              'version',
            ),
            config: _config?.build(),
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'ReportNameInterface',
              'createdAt',
            ),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt,
              r'ReportNameInterface',
              'updatedAt',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'config';
        _config?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReportNameInterface',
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
