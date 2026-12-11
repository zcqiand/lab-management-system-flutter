// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'print_field_schema_mismatch_error.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PrintFieldSchemaMismatchErrorCodeEnum
_$printFieldSchemaMismatchErrorCodeEnum_FIELD_SCHEMA_MISMATCH =
    const PrintFieldSchemaMismatchErrorCodeEnum._('FIELD_SCHEMA_MISMATCH');

PrintFieldSchemaMismatchErrorCodeEnum
_$printFieldSchemaMismatchErrorCodeEnumValueOf(String name) {
  switch (name) {
    case 'FIELD_SCHEMA_MISMATCH':
      return _$printFieldSchemaMismatchErrorCodeEnum_FIELD_SCHEMA_MISMATCH;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PrintFieldSchemaMismatchErrorCodeEnum>
_$printFieldSchemaMismatchErrorCodeEnumValues =
    BuiltSet<PrintFieldSchemaMismatchErrorCodeEnum>(
      const <PrintFieldSchemaMismatchErrorCodeEnum>[
        _$printFieldSchemaMismatchErrorCodeEnum_FIELD_SCHEMA_MISMATCH,
      ],
    );

Serializer<PrintFieldSchemaMismatchErrorCodeEnum>
_$printFieldSchemaMismatchErrorCodeEnumSerializer =
    _$PrintFieldSchemaMismatchErrorCodeEnumSerializer();

class _$PrintFieldSchemaMismatchErrorCodeEnumSerializer
    implements PrimitiveSerializer<PrintFieldSchemaMismatchErrorCodeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'FIELD_SCHEMA_MISMATCH': 'FIELD_SCHEMA_MISMATCH',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'FIELD_SCHEMA_MISMATCH': 'FIELD_SCHEMA_MISMATCH',
  };

  @override
  final Iterable<Type> types = const <Type>[
    PrintFieldSchemaMismatchErrorCodeEnum,
  ];
  @override
  final String wireName = 'PrintFieldSchemaMismatchErrorCodeEnum';

  @override
  Object serialize(
    Serializers serializers,
    PrintFieldSchemaMismatchErrorCodeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  PrintFieldSchemaMismatchErrorCodeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => PrintFieldSchemaMismatchErrorCodeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$PrintFieldSchemaMismatchError extends PrintFieldSchemaMismatchError {
  @override
  final PrintFieldSchemaMismatchErrorCodeEnum code;
  @override
  final String message;
  @override
  final BuiltList<String> missingKeys;

  factory _$PrintFieldSchemaMismatchError([
    void Function(PrintFieldSchemaMismatchErrorBuilder)? updates,
  ]) => (PrintFieldSchemaMismatchErrorBuilder()..update(updates))._build();

  _$PrintFieldSchemaMismatchError._({
    required this.code,
    required this.message,
    required this.missingKeys,
  }) : super._();
  @override
  PrintFieldSchemaMismatchError rebuild(
    void Function(PrintFieldSchemaMismatchErrorBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PrintFieldSchemaMismatchErrorBuilder toBuilder() =>
      PrintFieldSchemaMismatchErrorBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PrintFieldSchemaMismatchError &&
        code == other.code &&
        message == other.message &&
        missingKeys == other.missingKeys;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jc(_$hash, missingKeys.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PrintFieldSchemaMismatchError')
          ..add('code', code)
          ..add('message', message)
          ..add('missingKeys', missingKeys))
        .toString();
  }
}

class PrintFieldSchemaMismatchErrorBuilder
    implements
        Builder<
          PrintFieldSchemaMismatchError,
          PrintFieldSchemaMismatchErrorBuilder
        > {
  _$PrintFieldSchemaMismatchError? _$v;

  PrintFieldSchemaMismatchErrorCodeEnum? _code;
  PrintFieldSchemaMismatchErrorCodeEnum? get code => _$this._code;
  set code(PrintFieldSchemaMismatchErrorCodeEnum? code) => _$this._code = code;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  ListBuilder<String>? _missingKeys;
  ListBuilder<String> get missingKeys =>
      _$this._missingKeys ??= ListBuilder<String>();
  set missingKeys(ListBuilder<String>? missingKeys) =>
      _$this._missingKeys = missingKeys;

  PrintFieldSchemaMismatchErrorBuilder() {
    PrintFieldSchemaMismatchError._defaults(this);
  }

  PrintFieldSchemaMismatchErrorBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _message = $v.message;
      _missingKeys = $v.missingKeys.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PrintFieldSchemaMismatchError other) {
    _$v = other as _$PrintFieldSchemaMismatchError;
  }

  @override
  void update(void Function(PrintFieldSchemaMismatchErrorBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PrintFieldSchemaMismatchError build() => _build();

  _$PrintFieldSchemaMismatchError _build() {
    _$PrintFieldSchemaMismatchError _$result;
    try {
      _$result =
          _$v ??
          _$PrintFieldSchemaMismatchError._(
            code: BuiltValueNullFieldError.checkNotNull(
              code,
              r'PrintFieldSchemaMismatchError',
              'code',
            ),
            message: BuiltValueNullFieldError.checkNotNull(
              message,
              r'PrintFieldSchemaMismatchError',
              'message',
            ),
            missingKeys: missingKeys.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'missingKeys';
        missingKeys.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PrintFieldSchemaMismatchError',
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
