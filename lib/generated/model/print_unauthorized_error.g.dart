// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'print_unauthorized_error.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PrintUnauthorizedErrorCodeEnum
_$printUnauthorizedErrorCodeEnum_UNAUTHORIZED =
    const PrintUnauthorizedErrorCodeEnum._('UNAUTHORIZED');

PrintUnauthorizedErrorCodeEnum _$printUnauthorizedErrorCodeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'UNAUTHORIZED':
      return _$printUnauthorizedErrorCodeEnum_UNAUTHORIZED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PrintUnauthorizedErrorCodeEnum>
_$printUnauthorizedErrorCodeEnumValues =
    BuiltSet<PrintUnauthorizedErrorCodeEnum>(
      const <PrintUnauthorizedErrorCodeEnum>[
        _$printUnauthorizedErrorCodeEnum_UNAUTHORIZED,
      ],
    );

Serializer<PrintUnauthorizedErrorCodeEnum>
_$printUnauthorizedErrorCodeEnumSerializer =
    _$PrintUnauthorizedErrorCodeEnumSerializer();

class _$PrintUnauthorizedErrorCodeEnumSerializer
    implements PrimitiveSerializer<PrintUnauthorizedErrorCodeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'UNAUTHORIZED': 'UNAUTHORIZED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'UNAUTHORIZED': 'UNAUTHORIZED',
  };

  @override
  final Iterable<Type> types = const <Type>[PrintUnauthorizedErrorCodeEnum];
  @override
  final String wireName = 'PrintUnauthorizedErrorCodeEnum';

  @override
  Object serialize(
    Serializers serializers,
    PrintUnauthorizedErrorCodeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  PrintUnauthorizedErrorCodeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => PrintUnauthorizedErrorCodeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$PrintUnauthorizedError extends PrintUnauthorizedError {
  @override
  final PrintUnauthorizedErrorCodeEnum code;
  @override
  final String message;

  factory _$PrintUnauthorizedError([
    void Function(PrintUnauthorizedErrorBuilder)? updates,
  ]) => (PrintUnauthorizedErrorBuilder()..update(updates))._build();

  _$PrintUnauthorizedError._({required this.code, required this.message})
    : super._();
  @override
  PrintUnauthorizedError rebuild(
    void Function(PrintUnauthorizedErrorBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PrintUnauthorizedErrorBuilder toBuilder() =>
      PrintUnauthorizedErrorBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PrintUnauthorizedError &&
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
    return (newBuiltValueToStringHelper(r'PrintUnauthorizedError')
          ..add('code', code)
          ..add('message', message))
        .toString();
  }
}

class PrintUnauthorizedErrorBuilder
    implements Builder<PrintUnauthorizedError, PrintUnauthorizedErrorBuilder> {
  _$PrintUnauthorizedError? _$v;

  PrintUnauthorizedErrorCodeEnum? _code;
  PrintUnauthorizedErrorCodeEnum? get code => _$this._code;
  set code(PrintUnauthorizedErrorCodeEnum? code) => _$this._code = code;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  PrintUnauthorizedErrorBuilder() {
    PrintUnauthorizedError._defaults(this);
  }

  PrintUnauthorizedErrorBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PrintUnauthorizedError other) {
    _$v = other as _$PrintUnauthorizedError;
  }

  @override
  void update(void Function(PrintUnauthorizedErrorBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PrintUnauthorizedError build() => _build();

  _$PrintUnauthorizedError _build() {
    final _$result =
        _$v ??
        _$PrintUnauthorizedError._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'PrintUnauthorizedError',
            'code',
          ),
          message: BuiltValueNullFieldError.checkNotNull(
            message,
            r'PrintUnauthorizedError',
            'message',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
