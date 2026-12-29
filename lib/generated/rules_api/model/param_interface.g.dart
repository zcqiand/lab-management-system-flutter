// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'param_interface.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ParamInterface extends ParamInterface {
  @override
  final String code;
  @override
  final String? name;
  @override
  final BuiltMap<String, String>? nameI18n;
  @override
  final String? description;
  @override
  final BuiltMap<String, String>? descriptionI18n;
  @override
  final int version;
  @override
  final BuiltMap<String, JsonObject?>? config;
  @override
  final String createdAt;
  @override
  final String updatedAt;

  factory _$ParamInterface([void Function(ParamInterfaceBuilder)? updates]) =>
      (ParamInterfaceBuilder()..update(updates))._build();

  _$ParamInterface._({
    required this.code,
    this.name,
    this.nameI18n,
    this.description,
    this.descriptionI18n,
    required this.version,
    this.config,
    required this.createdAt,
    required this.updatedAt,
  }) : super._();
  @override
  ParamInterface rebuild(void Function(ParamInterfaceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ParamInterfaceBuilder toBuilder() => ParamInterfaceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ParamInterface &&
        code == other.code &&
        name == other.name &&
        nameI18n == other.nameI18n &&
        description == other.description &&
        descriptionI18n == other.descriptionI18n &&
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
    _$hash = $jc(_$hash, nameI18n.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, descriptionI18n.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, config.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ParamInterface')
          ..add('code', code)
          ..add('name', name)
          ..add('nameI18n', nameI18n)
          ..add('description', description)
          ..add('descriptionI18n', descriptionI18n)
          ..add('version', version)
          ..add('config', config)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class ParamInterfaceBuilder
    implements Builder<ParamInterface, ParamInterfaceBuilder> {
  _$ParamInterface? _$v;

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

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  MapBuilder<String, String>? _descriptionI18n;
  MapBuilder<String, String> get descriptionI18n =>
      _$this._descriptionI18n ??= MapBuilder<String, String>();
  set descriptionI18n(MapBuilder<String, String>? descriptionI18n) =>
      _$this._descriptionI18n = descriptionI18n;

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

  ParamInterfaceBuilder() {
    ParamInterface._defaults(this);
  }

  ParamInterfaceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _nameI18n = $v.nameI18n?.toBuilder();
      _description = $v.description;
      _descriptionI18n = $v.descriptionI18n?.toBuilder();
      _version = $v.version;
      _config = $v.config?.toBuilder();
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ParamInterface other) {
    _$v = other as _$ParamInterface;
  }

  @override
  void update(void Function(ParamInterfaceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ParamInterface build() => _build();

  _$ParamInterface _build() {
    _$ParamInterface _$result;
    try {
      _$result =
          _$v ??
          _$ParamInterface._(
            code: BuiltValueNullFieldError.checkNotNull(
              code,
              r'ParamInterface',
              'code',
            ),
            name: name,
            nameI18n: _nameI18n?.build(),
            description: description,
            descriptionI18n: _descriptionI18n?.build(),
            version: BuiltValueNullFieldError.checkNotNull(
              version,
              r'ParamInterface',
              'version',
            ),
            config: _config?.build(),
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'ParamInterface',
              'createdAt',
            ),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt,
              r'ParamInterface',
              'updatedAt',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'nameI18n';
        _nameI18n?.build();

        _$failedField = 'descriptionI18n';
        _descriptionI18n?.build();

        _$failedField = 'config';
        _config?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ParamInterface',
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
