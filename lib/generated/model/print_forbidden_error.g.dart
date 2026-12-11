// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'print_forbidden_error.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PrintForbiddenErrorCodeEnum _$printForbiddenErrorCodeEnum_FORBIDDEN =
    const PrintForbiddenErrorCodeEnum._('FORBIDDEN');

PrintForbiddenErrorCodeEnum _$printForbiddenErrorCodeEnumValueOf(String name) {
  switch (name) {
    case 'FORBIDDEN':
      return _$printForbiddenErrorCodeEnum_FORBIDDEN;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PrintForbiddenErrorCodeEnum>
_$printForbiddenErrorCodeEnumValues = BuiltSet<PrintForbiddenErrorCodeEnum>(
  const <PrintForbiddenErrorCodeEnum>[_$printForbiddenErrorCodeEnum_FORBIDDEN],
);

Serializer<PrintForbiddenErrorCodeEnum>
_$printForbiddenErrorCodeEnumSerializer =
    _$PrintForbiddenErrorCodeEnumSerializer();

class _$PrintForbiddenErrorCodeEnumSerializer
    implements PrimitiveSerializer<PrintForbiddenErrorCodeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'FORBIDDEN': 'FORBIDDEN',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'FORBIDDEN': 'FORBIDDEN',
  };

  @override
  final Iterable<Type> types = const <Type>[PrintForbiddenErrorCodeEnum];
  @override
  final String wireName = 'PrintForbiddenErrorCodeEnum';

  @override
  Object serialize(
    Serializers serializers,
    PrintForbiddenErrorCodeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  PrintForbiddenErrorCodeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => PrintForbiddenErrorCodeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$PrintForbiddenError extends PrintForbiddenError {
  @override
  final PrintForbiddenErrorCodeEnum code;
  @override
  final String message;

  factory _$PrintForbiddenError([
    void Function(PrintForbiddenErrorBuilder)? updates,
  ]) => (PrintForbiddenErrorBuilder()..update(updates))._build();

  _$PrintForbiddenError._({required this.code, required this.message})
    : super._();
  @override
  PrintForbiddenError rebuild(
    void Function(PrintForbiddenErrorBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PrintForbiddenErrorBuilder toBuilder() =>
      PrintForbiddenErrorBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PrintForbiddenError &&
        code == other.code &&
        message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PrintForbiddenError')
          ..add('code', code)
          ..add('message', message))
        .toString();
  }
}

class PrintForbiddenErrorBuilder
    implements Builder<PrintForbiddenError, PrintForbiddenErrorBuilder> {
  _$PrintForbiddenError? _$v;

  PrintForbiddenErrorCodeEnum? _code;
  PrintForbiddenErrorCodeEnum? get code => _$this._code;
  set code(PrintForbiddenErrorCodeEnum? code) => _$this._code = code;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  PrintForbiddenErrorBuilder() {
    PrintForbiddenError._defaults(this);
  }

  PrintForbiddenErrorBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PrintForbiddenError other) {
    _$v = other as _$PrintForbiddenError;
  }

  @override
  void update(void Function(PrintForbiddenErrorBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PrintForbiddenError build() => _build();

  _$PrintForbiddenError _build() {
    final _$result =
        _$v ??
        _$PrintForbiddenError._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'PrintForbiddenError',
            'code',
          ),
          message: BuiltValueNullFieldError.checkNotNull(
            message,
            r'PrintForbiddenError',
            'message',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
