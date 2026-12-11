// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'print_render_request_fields_value_any_of_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PrintRenderRequestFieldsValueAnyOfInner
    extends PrintRenderRequestFieldsValueAnyOfInner {
  @override
  final AnyOf anyOf;

  factory _$PrintRenderRequestFieldsValueAnyOfInner([
    void Function(PrintRenderRequestFieldsValueAnyOfInnerBuilder)? updates,
  ]) => (PrintRenderRequestFieldsValueAnyOfInnerBuilder()..update(updates))
      ._build();

  _$PrintRenderRequestFieldsValueAnyOfInner._({required this.anyOf})
    : super._();
  @override
  PrintRenderRequestFieldsValueAnyOfInner rebuild(
    void Function(PrintRenderRequestFieldsValueAnyOfInnerBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PrintRenderRequestFieldsValueAnyOfInnerBuilder toBuilder() =>
      PrintRenderRequestFieldsValueAnyOfInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PrintRenderRequestFieldsValueAnyOfInner &&
        anyOf == other.anyOf;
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
      r'PrintRenderRequestFieldsValueAnyOfInner',
    )..add('anyOf', anyOf)).toString();
  }
}

class PrintRenderRequestFieldsValueAnyOfInnerBuilder
    implements
        Builder<
          PrintRenderRequestFieldsValueAnyOfInner,
          PrintRenderRequestFieldsValueAnyOfInnerBuilder
        > {
  _$PrintRenderRequestFieldsValueAnyOfInner? _$v;

  AnyOf? _anyOf;
  AnyOf? get anyOf => _$this._anyOf;
  set anyOf(AnyOf? anyOf) => _$this._anyOf = anyOf;

  PrintRenderRequestFieldsValueAnyOfInnerBuilder() {
    PrintRenderRequestFieldsValueAnyOfInner._defaults(this);
  }

  PrintRenderRequestFieldsValueAnyOfInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _anyOf = $v.anyOf;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PrintRenderRequestFieldsValueAnyOfInner other) {
    _$v = other as _$PrintRenderRequestFieldsValueAnyOfInner;
  }

  @override
  void update(
    void Function(PrintRenderRequestFieldsValueAnyOfInnerBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  PrintRenderRequestFieldsValueAnyOfInner build() => _build();

  _$PrintRenderRequestFieldsValueAnyOfInner _build() {
    final _$result =
        _$v ??
        _$PrintRenderRequestFieldsValueAnyOfInner._(
          anyOf: BuiltValueNullFieldError.checkNotNull(
            anyOf,
            r'PrintRenderRequestFieldsValueAnyOfInner',
            'anyOf',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
