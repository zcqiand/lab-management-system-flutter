// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calc_sample_context.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CalcSampleContext extends CalcSampleContext {
  @override
  final String? brand;
  @override
  final String? grade;
  @override
  final String? spec;
  @override
  final String? model;

  factory _$CalcSampleContext([
    void Function(CalcSampleContextBuilder)? updates,
  ]) => (CalcSampleContextBuilder()..update(updates))._build();

  _$CalcSampleContext._({this.brand, this.grade, this.spec, this.model})
    : super._();
  @override
  CalcSampleContext rebuild(void Function(CalcSampleContextBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CalcSampleContextBuilder toBuilder() =>
      CalcSampleContextBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CalcSampleContext &&
        brand == other.brand &&
        grade == other.grade &&
        spec == other.spec &&
        model == other.model;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, brand.hashCode);
    _$hash = $jc(_$hash, grade.hashCode);
    _$hash = $jc(_$hash, spec.hashCode);
    _$hash = $jc(_$hash, model.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CalcSampleContext')
          ..add('brand', brand)
          ..add('grade', grade)
          ..add('spec', spec)
          ..add('model', model))
        .toString();
  }
}

class CalcSampleContextBuilder
    implements Builder<CalcSampleContext, CalcSampleContextBuilder> {
  _$CalcSampleContext? _$v;

  String? _brand;
  String? get brand => _$this._brand;
  set brand(String? brand) => _$this._brand = brand;

  String? _grade;
  String? get grade => _$this._grade;
  set grade(String? grade) => _$this._grade = grade;

  String? _spec;
  String? get spec => _$this._spec;
  set spec(String? spec) => _$this._spec = spec;

  String? _model;
  String? get model => _$this._model;
  set model(String? model) => _$this._model = model;

  CalcSampleContextBuilder() {
    CalcSampleContext._defaults(this);
  }

  CalcSampleContextBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _brand = $v.brand;
      _grade = $v.grade;
      _spec = $v.spec;
      _model = $v.model;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CalcSampleContext other) {
    _$v = other as _$CalcSampleContext;
  }

  @override
  void update(void Function(CalcSampleContextBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CalcSampleContext build() => _build();

  _$CalcSampleContext _build() {
    final _$result =
        _$v ??
        _$CalcSampleContext._(
          brand: brand,
          grade: grade,
          spec: spec,
          model: model,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
