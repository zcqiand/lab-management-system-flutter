// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'print_render_request_fields_value.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PrintRenderRequestFieldsValue extends PrintRenderRequestFieldsValue {
  @override
  final AnyOf anyOf;

  factory _$PrintRenderRequestFieldsValue([
    void Function(PrintRenderRequestFieldsValueBuilder)? updates,
  ]) => (PrintRenderRequestFieldsValueBuilder()..update(updates))._build();

  _$PrintRenderRequestFieldsValue._({required this.anyOf}) : super._();
  @override
  PrintRenderRequestFieldsValue rebuild(
    void Function(PrintRenderRequestFieldsValueBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PrintRenderRequestFieldsValueBuilder toBuilder() =>
      PrintRenderRequestFieldsValueBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PrintRenderRequestFieldsValue && anyOf == other.anyOf;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, anyOf.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'PrintRenderRequestFieldsValue',
    )..add('anyOf', anyOf)).toString();
  }
}

class PrintRenderRequestFieldsValueBuilder
    implements
        Builder<
          PrintRenderRequestFieldsValue,
          PrintRenderRequestFieldsValueBuilder
        > {
  _$PrintRenderRequestFieldsValue? _$v;

  AnyOf? _anyOf;
  AnyOf? get anyOf => _$this._anyOf;
  set anyOf(AnyOf? anyOf) => _$this._anyOf = anyOf;

  PrintRenderRequestFieldsValueBuilder() {
    PrintRenderRequestFieldsValue._defaults(this);
  }

  PrintRenderRequestFieldsValueBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _anyOf = $v.anyOf;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PrintRenderRequestFieldsValue other) {
    _$v = other as _$PrintRenderRequestFieldsValue;
  }

  @override
  void update(void Function(PrintRenderRequestFieldsValueBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PrintRenderRequestFieldsValue build() => _build();

  _$PrintRenderRequestFieldsValue _build() {
    final _$result =
        _$v ??
        _$PrintRenderRequestFieldsValue._(
          anyOf: BuiltValueNullFieldError.checkNotNull(
            anyOf,
            r'PrintRenderRequestFieldsValue',
            'anyOf',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
