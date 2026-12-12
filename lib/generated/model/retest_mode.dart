//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'retest_mode.g.dart';

/// 复验方式
class RetestMode extends EnumClass {
  @BuiltValueEnumConst(wireName: r'none')
  static const RetestMode none = _$none;
  @BuiltValueEnumConst(wireName: r'double')
  static const RetestMode double_ = _$double_;
  @BuiltValueEnumConst(wireName: r'original')
  static const RetestMode original = _$original;

  static Serializer<RetestMode> get serializer => _$retestModeSerializer;

  const RetestMode._(String name) : super(name);

  static BuiltSet<RetestMode> get values => _$values;
  static RetestMode valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
