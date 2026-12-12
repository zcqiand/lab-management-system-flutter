//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contract_status.g.dart';

/// 合同状态
class ContractStatus extends EnumClass {
  @BuiltValueEnumConst(wireName: r'active')
  static const ContractStatus active = _$active;
  @BuiltValueEnumConst(wireName: r'archived')
  static const ContractStatus archived = _$archived;

  static Serializer<ContractStatus> get serializer =>
      _$contractStatusSerializer;

  const ContractStatus._(String name) : super(name);

  static BuiltSet<ContractStatus> get values => _$values;
  static ContractStatus valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
