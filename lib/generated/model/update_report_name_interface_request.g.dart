// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_report_name_interface_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdateReportNameInterfaceRequest
    extends UpdateReportNameInterfaceRequest {
  @override
  final String? name;
  @override
  final String? description;
  @override
  final int? version;
  @override
  final BuiltMap<String, JsonObject?>? config;

  factory _$UpdateReportNameInterfaceRequest([
    void Function(UpdateReportNameInterfaceRequestBuilder)? updates,
  ]) => (UpdateReportNameInterfaceRequestBuilder()..update(updates))._build();

  _$UpdateReportNameInterfaceRequest._({
    this.name,
    this.description,
    this.version,
    this.config,
  }) : super._();
  @override
  UpdateReportNameInterfaceRequest rebuild(
    void Function(UpdateReportNameInterfaceRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  UpdateReportNameInterfaceRequestBuilder toBuilder() =>
      UpdateReportNameInterfaceRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdateReportNameInterfaceRequest &&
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
    return (newBuiltValueToStringHelper(r'UpdateReportNameInterfaceRequest')
          ..add('name', name)
          ..add('description', description)
          ..add('version', version)
          ..add('config', config))
        .toString();
  }
}

class UpdateReportNameInterfaceRequestBuilder
    implements
        Builder<
          UpdateReportNameInterfaceRequest,
          UpdateReportNameInterfaceRequestBuilder
        > {
  _$UpdateReportNameInterfaceRequest? _$v;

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

  UpdateReportNameInterfaceRequestBuilder() {
    UpdateReportNameInterfaceRequest._defaults(this);
  }

  UpdateReportNameInterfaceRequestBuilder get _$this {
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
  void replace(UpdateReportNameInterfaceRequest other) {
    _$v = other as _$UpdateReportNameInterfaceRequest;
  }

  @override
  void update(void Function(UpdateReportNameInterfaceRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdateReportNameInterfaceRequest build() => _build();

  _$UpdateReportNameInterfaceRequest _build() {
    _$UpdateReportNameInterfaceRequest _$result;
    try {
      _$result =
          _$v ??
          _$UpdateReportNameInterfaceRequest._(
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
          r'UpdateReportNameInterfaceRequest',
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
