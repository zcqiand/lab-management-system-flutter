// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_param_interface_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreateParamInterfaceRequest extends CreateParamInterfaceRequest {
  @override
  final String code;
  @override
  final String? name;
  @override
  final String? description;
  @override
  final int? version;
  @override
  final BuiltMap<String, JsonObject?>? config;

  factory _$CreateParamInterfaceRequest([
    void Function(CreateParamInterfaceRequestBuilder)? updates,
  ]) => (CreateParamInterfaceRequestBuilder()..update(updates))._build();

  _$CreateParamInterfaceRequest._({
    required this.code,
    this.name,
    this.description,
    this.version,
    this.config,
  }) : super._();
  @override
  CreateParamInterfaceRequest rebuild(
    void Function(CreateParamInterfaceRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CreateParamInterfaceRequestBuilder toBuilder() =>
      CreateParamInterfaceRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateParamInterfaceRequest &&
        code == other.code &&
        name == other.name &&
        description == other.description &&
        version == other.version &&
        config == other.config;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, config.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CreateParamInterfaceRequest')
          ..add('code', code)
          ..add('name', name)
          ..add('description', description)
          ..add('version', version)
          ..add('config', config))
        .toString();
  }
}

class CreateParamInterfaceRequestBuilder
    implements
        Builder<
          CreateParamInterfaceRequest,
          CreateParamInterfaceRequestBuilder
        > {
  _$CreateParamInterfaceRequest? _$v;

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

  CreateParamInterfaceRequestBuilder() {
    CreateParamInterfaceRequest._defaults(this);
  }

  CreateParamInterfaceRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _description = $v.description;
      _version = $v.version;
      _config = $v.config?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreateParamInterfaceRequest other) {
    _$v = other as _$CreateParamInterfaceRequest;
  }

  @override
  void update(void Function(CreateParamInterfaceRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateParamInterfaceRequest build() => _build();

  _$CreateParamInterfaceRequest _build() {
    _$CreateParamInterfaceRequest _$result;
    try {
      _$result =
          _$v ??
          _$CreateParamInterfaceRequest._(
            code: BuiltValueNullFieldError.checkNotNull(
              code,
              r'CreateParamInterfaceRequest',
              'code',
            ),
            name: name,
            description: description,
            version: version,
            config: _config?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'config';
        _config?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CreateParamInterfaceRequest',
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
