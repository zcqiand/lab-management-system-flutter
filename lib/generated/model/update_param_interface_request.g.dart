// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_param_interface_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdateParamInterfaceRequest extends UpdateParamInterfaceRequest {
  @override
  final String? name;
  @override
  final String? description;
  @override
  final int? version;
  @override
  final BuiltMap<String, JsonObject?>? config;

  factory _$UpdateParamInterfaceRequest([
    void Function(UpdateParamInterfaceRequestBuilder)? updates,
  ]) => (UpdateParamInterfaceRequestBuilder()..update(updates))._build();

  _$UpdateParamInterfaceRequest._({
    this.name,
    this.description,
    this.version,
    this.config,
  }) : super._();
  @override
  UpdateParamInterfaceRequest rebuild(
    void Function(UpdateParamInterfaceRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  UpdateParamInterfaceRequestBuilder toBuilder() =>
      UpdateParamInterfaceRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdateParamInterfaceRequest &&
        name == other.name &&
        description == other.description &&
        version == other.version &&
        config == other.config;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, config.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UpdateParamInterfaceRequest')
          ..add('name', name)
          ..add('description', description)
          ..add('version', version)
          ..add('config', config))
        .toString();
  }
}

class UpdateParamInterfaceRequestBuilder
    implements
        Builder<
          UpdateParamInterfaceRequest,
          UpdateParamInterfaceRequestBuilder
        > {
  _$UpdateParamInterfaceRequest? _$v;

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

  UpdateParamInterfaceRequestBuilder() {
    UpdateParamInterfaceRequest._defaults(this);
  }

  UpdateParamInterfaceRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _description = $v.description;
      _version = $v.version;
      _config = $v.config?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdateParamInterfaceRequest other) {
    _$v = other as _$UpdateParamInterfaceRequest;
  }

  @override
  void update(void Function(UpdateParamInterfaceRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdateParamInterfaceRequest build() => _build();

  _$UpdateParamInterfaceRequest _build() {
    _$UpdateParamInterfaceRequest _$result;
    try {
      _$result =
          _$v ??
          _$UpdateParamInterfaceRequest._(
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
          r'UpdateParamInterfaceRequest',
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
