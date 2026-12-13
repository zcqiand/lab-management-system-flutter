// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calc_evaluation_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CalcEvaluationResult extends CalcEvaluationResult {
  @override
  final BuiltList<double?> strengths;
  @override
  final double? mean;
  @override
  final BuiltList<CalcError> errors;
  @override
  final String verdict;

  factory _$CalcEvaluationResult([
    void Function(CalcEvaluationResultBuilder)? updates,
  ]) => (CalcEvaluationResultBuilder()..update(updates))._build();

  _$CalcEvaluationResult._({
    required this.strengths,
    this.mean,
    required this.errors,
    required this.verdict,
  }) : super._();
  @override
  CalcEvaluationResult rebuild(
    void Function(CalcEvaluationResultBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CalcEvaluationResultBuilder toBuilder() =>
      CalcEvaluationResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CalcEvaluationResult &&
        strengths == other.strengths &&
        mean == other.mean &&
        errors == other.errors &&
        verdict == other.verdict;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, strengths.hashCode);
    _$hash = $jc(_$hash, mean.hashCode);
    _$hash = $jc(_$hash, errors.hashCode);
    _$hash = $jc(_$hash, verdict.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CalcEvaluationResult')
          ..add('strengths', strengths)
          ..add('mean', mean)
          ..add('errors', errors)
          ..add('verdict', verdict))
        .toString();
  }
}

class CalcEvaluationResultBuilder
    implements Builder<CalcEvaluationResult, CalcEvaluationResultBuilder> {
  _$CalcEvaluationResult? _$v;

  ListBuilder<double?>? _strengths;
  ListBuilder<double?> get strengths =>
      _$this._strengths ??= ListBuilder<double?>();
  set strengths(ListBuilder<double?>? strengths) =>
      _$this._strengths = strengths;

  double? _mean;
  double? get mean => _$this._mean;
  set mean(double? mean) => _$this._mean = mean;

  ListBuilder<CalcError>? _errors;
  ListBuilder<CalcError> get errors =>
      _$this._errors ??= ListBuilder<CalcError>();
  set errors(ListBuilder<CalcError>? errors) => _$this._errors = errors;

  String? _verdict;
  String? get verdict => _$this._verdict;
  set verdict(String? verdict) => _$this._verdict = verdict;

  CalcEvaluationResultBuilder() {
    CalcEvaluationResult._defaults(this);
  }

  CalcEvaluationResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _strengths = $v.strengths.toBuilder();
      _mean = $v.mean;
      _errors = $v.errors.toBuilder();
      _verdict = $v.verdict;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CalcEvaluationResult other) {
    _$v = other as _$CalcEvaluationResult;
  }

  @override
  void update(void Function(CalcEvaluationResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CalcEvaluationResult build() => _build();

  _$CalcEvaluationResult _build() {
    _$CalcEvaluationResult _$result;
    try {
      _$result =
          _$v ??
          _$CalcEvaluationResult._(
            strengths: strengths.build(),
            mean: mean,
            errors: errors.build(),
            verdict: BuiltValueNullFieldError.checkNotNull(
              verdict,
              r'CalcEvaluationResult',
              'verdict',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'strengths';
        strengths.build();

        _$failedField = 'errors';
        errors.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CalcEvaluationResult',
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
