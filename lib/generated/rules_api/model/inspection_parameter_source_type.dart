//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'inspection_parameter_source_type.g.dart';

/// 检测参数来源类型
class InspectionParameterSourceType extends EnumClass {
  @BuiltValueEnumConst(wireName: r'official')
  static const InspectionParameterSourceType official = _$official;
  @BuiltValueEnumConst(wireName: r'custom')
  static const InspectionParameterSourceType custom = _$custom;

  static Serializer<InspectionParameterSourceType> get serializer =>
      _$inspectionParameterSourceTypeSerializer;

  const InspectionParameterSourceType._(String name) : super(name);

  static BuiltSet<InspectionParameterSourceType> get values => _$values;
  static InspectionParameterSourceType valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
