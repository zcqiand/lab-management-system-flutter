// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calc_evaluate_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CalcEvaluateRequest extends CalcEvaluateRequest {
  @override
  final String parameterCode;
  @override
  final String judgmentStandardCode;
  @override
  final String? testingStandardCode;
  @override
  final BuiltList<BuiltMap<String, double>> contexts;
  @override
  final CalcSampleContext? sample;

  factory _$CalcEvaluateRequest([
    void Function(CalcEvaluateRequestBuilder)? updates,
  ]) => (CalcEvaluateRequestBuilder()..update(updates))._build();

  _$CalcEvaluateRequest._({
    required this.parameterCode,
    required this.judgmentStandardCode,
    this.testingStandardCode,
    required this.contexts,
    this.sample,
  }) : super._();
  @override
  CalcEvaluateRequest rebuild(
    void Function(CalcEvaluateRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CalcEvaluateRequestBuilder toBuilder() =>
      CalcEvaluateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CalcEvaluateRequest &&
        parameterCode == other.parameterCode &&
        judgmentStandardCode == other.judgmentStandardCode &&
        testingStandardCode == other.testingStandardCode &&
        contexts == other.contexts &&
        sample == other.sample;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, parameterCode.hashCode);
    _$hash = $jc(_$hash, judgmentStandardCode.hashCode);
    _$hash = $jc(_$hash, testingStandardCode.hashCode);
    _$hash = $jc(_$hash, contexts.hashCode);
    _$hash = $jc(_$hash, sample.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CalcEvaluateRequest')
          ..add('parameterCode', parameterCode)
          ..add('judgmentStandardCode', judgmentStandardCode)
          ..add('testingStandardCode', testingStandardCode)
          ..add('contexts', contexts)
          ..add('sample', sample))
        .toString();
  }
}

class CalcEvaluateRequestBuilder
    implements Builder<CalcEvaluateRequest, CalcEvaluateRequestBuilder> {
  _$CalcEvaluateRequest? _$v;

  String? _parameterCode;
  String? get parameterCode => _$this._parameterCode;
  set parameterCode(String? parameterCode) =>
      _$this._parameterCode = parameterCode;

  String? _judgmentStandardCode;
  String? get judgmentStandardCode => _$this._judgmentStandardCode;
  set judgmentStandardCode(String? judgmentStandardCode) =>
      _$this._judgmentStandardCode = judgmentStandardCode;

  String? _testingStandardCode;
  String? get testingStandardCode => _$this._testingStandardCode;
  set testingStandardCode(String? testingStandardCode) =>
      _$this._testingStandardCode = testingStandardCode;

  ListBuilder<BuiltMap<String, double>>? _contexts;
  ListBuilder<BuiltMap<String, double>> get contexts =>
      _$this._contexts ??= ListBuilder<BuiltMap<String, double>>();
  set contexts(ListBuilder<BuiltMap<String, double>>? contexts) =>
      _$this._contexts = contexts;

  CalcSampleContextBuilder? _sample;
  CalcSampleContextBuilder get sample =>
      _$this._sample ??= CalcSampleContextBuilder();
  set sample(CalcSampleContextBuilder? sample) => _$this._sample = sample;

  CalcEvaluateRequestBuilder() {
    CalcEvaluateRequest._defaults(this);
  }

  CalcEvaluateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _parameterCode = $v.parameterCode;
      _judgmentStandardCode = $v.judgmentStandardCode;
      _testingStandardCode = $v.testingStandardCode;
      _contexts = $v.contexts.toBuilder();
      _sample = $v.sample?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CalcEvaluateRequest other) {
    _$v = other as _$CalcEvaluateRequest;
  }

  @override
  void update(void Function(CalcEvaluateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CalcEvaluateRequest build() => _build();

  _$CalcEvaluateRequest _build() {
    _$CalcEvaluateRequest _$result;
    try {
      _$result =
          _$v ??
          _$CalcEvaluateRequest._(
            parameterCode: BuiltValueNullFieldError.checkNotNull(
              parameterCode,
              r'CalcEvaluateRequest',
              'parameterCode',
            ),
            judgmentStandardCode: BuiltValueNullFieldError.checkNotNull(
              judgmentStandardCode,
              r'CalcEvaluateRequest',
              'judgmentStandardCode',
            ),
            testingStandardCode: testingStandardCode,
            contexts: contexts.build(),
            sample: _sample?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'contexts';
        contexts.build();
        _$failedField = 'sample';
        _sample?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CalcEvaluateRequest',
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
