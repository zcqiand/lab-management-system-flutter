// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'print_template_schema.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PrintTemplateSchema extends PrintTemplateSchema {
  @override
  final String code;
  @override
  final BuiltList<String> fieldKeys;

  factory _$PrintTemplateSchema([
    void Function(PrintTemplateSchemaBuilder)? updates,
  ]) => (PrintTemplateSchemaBuilder()..update(updates))._build();

  _$PrintTemplateSchema._({required this.code, required this.fieldKeys})
    : super._();
  @override
  PrintTemplateSchema rebuild(
    void Function(PrintTemplateSchemaBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PrintTemplateSchemaBuilder toBuilder() =>
      PrintTemplateSchemaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PrintTemplateSchema &&
        code == other.code &&
        fieldKeys == other.fieldKeys;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, fieldKeys.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PrintTemplateSchema')
          ..add('code', code)
          ..add('fieldKeys', fieldKeys))
        .toString();
  }
}

class PrintTemplateSchemaBuilder
    implements Builder<PrintTemplateSchema, PrintTemplateSchemaBuilder> {
  _$PrintTemplateSchema? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  ListBuilder<String>? _fieldKeys;
  ListBuilder<String> get fieldKeys =>
      _$this._fieldKeys ??= ListBuilder<String>();
  set fieldKeys(ListBuilder<String>? fieldKeys) =>
      _$this._fieldKeys = fieldKeys;

  PrintTemplateSchemaBuilder() {
    PrintTemplateSchema._defaults(this);
  }

  PrintTemplateSchemaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _fieldKeys = $v.fieldKeys.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PrintTemplateSchema other) {
    _$v = other as _$PrintTemplateSchema;
  }

  @override
  void update(void Function(PrintTemplateSchemaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PrintTemplateSchema build() => _build();

  _$PrintTemplateSchema _build() {
    _$PrintTemplateSchema _$result;
    try {
      _$result =
          _$v ??
          _$PrintTemplateSchema._(
            code: BuiltValueNullFieldError.checkNotNull(
              code,
              r'PrintTemplateSchema',
              'code',
            ),
            fieldKeys: fieldKeys.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'fieldKeys';
        fieldKeys.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PrintTemplateSchema',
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
