// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'retest_mode.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RetestMode _$none = const RetestMode._('none');
const RetestMode _$double_ = const RetestMode._('double_');
const RetestMode _$original = const RetestMode._('original');

RetestMode _$valueOf(String name) {
  switch (name) {
    case 'none':
      return _$none;
    case 'double_':
      return _$double_;
    case 'original':
      return _$original;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RetestMode> _$values = BuiltSet<RetestMode>(const <RetestMode>[
  _$none,
  _$double_,
  _$original,
]);

Serializer<RetestMode> _$retestModeSerializer = _$RetestModeSerializer();

class _$RetestModeSerializer implements PrimitiveSerializer<RetestMode> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'none': 'none',
    'double_': 'double',
    'original': 'original',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'none': 'none',
    'double': 'double_',
    'original': 'original',
  };

  @override
  final Iterable<Type> types = const <Type>[RetestMode];
  @override
  final String wireName = 'RetestMode';

  @override
  Object serialize(
    Serializers serializers,
    RetestMode object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RetestMode deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RetestMode.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
