// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'print_render_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PrintRenderRequest extends PrintRenderRequest {
  @override
  final String templateCode;
  @override
  final BuiltMap<String, PrintRenderRequestFieldsValue> fields;

  factory _$PrintRenderRequest([
    void Function(PrintRenderRequestBuilder)? updates,
  ]) => (PrintRenderRequestBuilder()..update(updates))._build();

  _$PrintRenderRequest._({required this.templateCode, required this.fields})
    : super._();
  @override
  PrintRenderRequest rebuild(
    void Function(PrintRenderRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PrintRenderRequestBuilder toBuilder() =>
      PrintRenderRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PrintRenderRequest &&
        templateCode == other.templateCode &&
        fields == other.fields;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, templateCode.hashCode);
    _$hash = $jc(_$hash, fields.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PrintRenderRequest')
          ..add('templateCode', templateCode)
          ..add('fields', fields))
        .toString();
  }
}

class PrintRenderRequestBuilder
    implements Builder<PrintRenderRequest, PrintRenderRequestBuilder> {
  _$PrintRenderRequest? _$v;

  String? _templateCode;
  String? get templateCode => _$this._templateCode;
  set templateCode(String? templateCode) => _$this._templateCode = templateCode;

  MapBuilder<String, PrintRenderRequestFieldsValue>? _fields;
  MapBuilder<String, PrintRenderRequestFieldsValue> get fields =>
      _$this._fields ??= MapBuilder<String, PrintRenderRequestFieldsValue>();
  set fields(MapBuilder<String, PrintRenderRequestFieldsValue>? fields) =>
      _$this._fields = fields;

  PrintRenderRequestBuilder() {
    PrintRenderRequest._defaults(this);
  }

  PrintRenderRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _templateCode = $v.templateCode;
      _fields = $v.fields.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PrintRenderRequest other) {
    _$v = other as _$PrintRenderRequest;
  }

  @override
  void update(void Function(PrintRenderRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PrintRenderRequest build() => _build();

  _$PrintRenderRequest _build() {
    _$PrintRenderRequest _$result;
    try {
      _$result =
          _$v ??
          _$PrintRenderRequest._(
            templateCode: BuiltValueNullFieldError.checkNotNull(
              templateCode,
              r'PrintRenderRequest',
              'templateCode',
            ),
            fields: fields.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'fields';
        fields.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PrintRenderRequest',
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
