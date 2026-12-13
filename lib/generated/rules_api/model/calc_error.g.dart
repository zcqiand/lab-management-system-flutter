// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calc_error.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CalcErrorCodeEnum _$calcErrorCodeEnum_FORMULA_PARSE_ERROR =
    const CalcErrorCodeEnum._('FORMULA_PARSE_ERROR');
const CalcErrorCodeEnum _$calcErrorCodeEnum_CONTEXT_KEY_MISSING =
    const CalcErrorCodeEnum._('CONTEXT_KEY_MISSING');
const CalcErrorCodeEnum _$calcErrorCodeEnum_DIVIDE_BY_ZERO =
    const CalcErrorCodeEnum._('DIVIDE_BY_ZERO');
const CalcErrorCodeEnum _$calcErrorCodeEnum_NEGATIVE_RESULT =
    const CalcErrorCodeEnum._('NEGATIVE_RESULT');

CalcErrorCodeEnum _$calcErrorCodeEnumValueOf(String name) {
  switch (name) {
    case 'FORMULA_PARSE_ERROR':
      return _$calcErrorCodeEnum_FORMULA_PARSE_ERROR;
    case 'CONTEXT_KEY_MISSING':
      return _$calcErrorCodeEnum_CONTEXT_KEY_MISSING;
    case 'DIVIDE_BY_ZERO':
      return _$calcErrorCodeEnum_DIVIDE_BY_ZERO;
    case 'NEGATIVE_RESULT':
      return _$calcErrorCodeEnum_NEGATIVE_RESULT;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CalcErrorCodeEnum> _$calcErrorCodeEnumValues =
    BuiltSet<CalcErrorCodeEnum>(const <CalcErrorCodeEnum>[
      _$calcErrorCodeEnum_FORMULA_PARSE_ERROR,
      _$calcErrorCodeEnum_CONTEXT_KEY_MISSING,
      _$calcErrorCodeEnum_DIVIDE_BY_ZERO,
      _$calcErrorCodeEnum_NEGATIVE_RESULT,
    ]);

Serializer<CalcErrorCodeEnum> _$calcErrorCodeEnumSerializer =
    _$CalcErrorCodeEnumSerializer();

class _$CalcErrorCodeEnumSerializer
    implements PrimitiveSerializer<CalcErrorCodeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'FORMULA_PARSE_ERROR': 'FORMULA_PARSE_ERROR',
    'CONTEXT_KEY_MISSING': 'CONTEXT_KEY_MISSING',
    'DIVIDE_BY_ZERO': 'DIVIDE_BY_ZERO',
    'NEGATIVE_RESULT': 'NEGATIVE_RESULT',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'FORMULA_PARSE_ERROR': 'FORMULA_PARSE_ERROR',
    'CONTEXT_KEY_MISSING': 'CONTEXT_KEY_MISSING',
    'DIVIDE_BY_ZERO': 'DIVIDE_BY_ZERO',
    'NEGATIVE_RESULT': 'NEGATIVE_RESULT',
  };

  @override
  final Iterable<Type> types = const <Type>[CalcErrorCodeEnum];
  @override
  final String wireName = 'CalcErrorCodeEnum';

  @override
  Object serialize(
    Serializers serializers,
    CalcErrorCodeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CalcErrorCodeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CalcErrorCodeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CalcError extends CalcError {
  @override
  final CalcErrorCodeEnum code;
  @override
  final int? position;
  @override
  final String message;
  @override
  final int? group;

  factory _$CalcError([void Function(CalcErrorBuilder)? updates]) =>
      (CalcErrorBuilder()..update(updates))._build();

  _$CalcError._({
    required this.code,
    this.position,
    required this.message,
    this.group,
  }) : super._();
  @override
  CalcError rebuild(void Function(CalcErrorBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CalcErrorBuilder toBuilder() => CalcErrorBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CalcError &&
        code == other.code &&
        position == other.position &&
        message == other.message &&
        group == other.group;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, position.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jc(_$hash, group.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CalcError')
          ..add('code', code)
          ..add('position', position)
          ..add('message', message)
          ..add('group', group))
        .toString();
  }
}

class CalcErrorBuilder implements Builder<CalcError, CalcErrorBuilder> {
  _$CalcError? _$v;

  CalcErrorCodeEnum? _code;
  CalcErrorCodeEnum? get code => _$this._code;
  set code(CalcErrorCodeEnum? code) => _$this._code = code;

  int? _position;
  int? get position => _$this._position;
  set position(int? position) => _$this._position = position;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  int? _group;
  int? get group => _$this._group;
  set group(int? group) => _$this._group = group;

  CalcErrorBuilder() {
    CalcError._defaults(this);
  }

  CalcErrorBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _position = $v.position;
      _message = $v.message;
      _group = $v.group;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CalcError other) {
    _$v = other as _$CalcError;
  }

  @override
  void update(void Function(CalcErrorBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CalcError build() => _build();

  _$CalcError _build() {
    final _$result =
        _$v ??
        _$CalcError._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'CalcError',
            'code',
          ),
          position: position,
          message: BuiltValueNullFieldError.checkNotNull(
            message,
            r'CalcError',
            'message',
          ),
          group: group,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
