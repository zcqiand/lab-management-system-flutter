// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'print_template_not_found_error.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PrintTemplateNotFoundErrorCodeEnum
_$printTemplateNotFoundErrorCodeEnum_TEMPLATE_NOT_FOUND =
    const PrintTemplateNotFoundErrorCodeEnum._('TEMPLATE_NOT_FOUND');

PrintTemplateNotFoundErrorCodeEnum _$printTemplateNotFoundErrorCodeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'TEMPLATE_NOT_FOUND':
      return _$printTemplateNotFoundErrorCodeEnum_TEMPLATE_NOT_FOUND;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PrintTemplateNotFoundErrorCodeEnum>
_$printTemplateNotFoundErrorCodeEnumValues =
    BuiltSet<PrintTemplateNotFoundErrorCodeEnum>(
      const <PrintTemplateNotFoundErrorCodeEnum>[
        _$printTemplateNotFoundErrorCodeEnum_TEMPLATE_NOT_FOUND,
      ],
    );

Serializer<PrintTemplateNotFoundErrorCodeEnum>
_$printTemplateNotFoundErrorCodeEnumSerializer =
    _$PrintTemplateNotFoundErrorCodeEnumSerializer();

class _$PrintTemplateNotFoundErrorCodeEnumSerializer
    implements PrimitiveSerializer<PrintTemplateNotFoundErrorCodeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'TEMPLATE_NOT_FOUND': 'TEMPLATE_NOT_FOUND',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'TEMPLATE_NOT_FOUND': 'TEMPLATE_NOT_FOUND',
  };

  @override
  final Iterable<Type> types = const <Type>[PrintTemplateNotFoundErrorCodeEnum];
  @override
  final String wireName = 'PrintTemplateNotFoundErrorCodeEnum';

  @override
  Object serialize(
    Serializers serializers,
    PrintTemplateNotFoundErrorCodeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  PrintTemplateNotFoundErrorCodeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => PrintTemplateNotFoundErrorCodeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$PrintTemplateNotFoundError extends PrintTemplateNotFoundError {
  @override
  final PrintTemplateNotFoundErrorCodeEnum code;
  @override
  final String message;

  factory _$PrintTemplateNotFoundError([
    void Function(PrintTemplateNotFoundErrorBuilder)? updates,
  ]) => (PrintTemplateNotFoundErrorBuilder()..update(updates))._build();

  _$PrintTemplateNotFoundError._({required this.code, required this.message})
    : super._();
  @override
  PrintTemplateNotFoundError rebuild(
    void Function(PrintTemplateNotFoundErrorBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PrintTemplateNotFoundErrorBuilder toBuilder() =>
      PrintTemplateNotFoundErrorBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PrintTemplateNotFoundError &&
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
    return (newBuiltValueToStringHelper(r'PrintTemplateNotFoundError')
          ..add('code', code)
          ..add('message', message))
        .toString();
  }
}

class PrintTemplateNotFoundErrorBuilder
    implements
        Builder<PrintTemplateNotFoundError, PrintTemplateNotFoundErrorBuilder> {
  _$PrintTemplateNotFoundError? _$v;

  PrintTemplateNotFoundErrorCodeEnum? _code;
  PrintTemplateNotFoundErrorCodeEnum? get code => _$this._code;
  set code(PrintTemplateNotFoundErrorCodeEnum? code) => _$this._code = code;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  PrintTemplateNotFoundErrorBuilder() {
    PrintTemplateNotFoundError._defaults(this);
  }

  PrintTemplateNotFoundErrorBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PrintTemplateNotFoundError other) {
    _$v = other as _$PrintTemplateNotFoundError;
  }

  @override
  void update(void Function(PrintTemplateNotFoundErrorBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PrintTemplateNotFoundError build() => _build();

  _$PrintTemplateNotFoundError _build() {
    final _$result =
        _$v ??
        _$PrintTemplateNotFoundError._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'PrintTemplateNotFoundError',
            'code',
          ),
          message: BuiltValueNullFieldError.checkNotNull(
            message,
            r'PrintTemplateNotFoundError',
            'message',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
