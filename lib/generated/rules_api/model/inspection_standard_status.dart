//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'inspection_standard_status.g.dart';

/// 检测标准状态
class InspectionStandardStatus extends EnumClass {
  @BuiltValueEnumConst(wireName: r'active')
  static const InspectionStandardStatus active = _$active;
  @BuiltValueEnumConst(wireName: r'superseded')
  static const InspectionStandardStatus superseded = _$superseded;
  @BuiltValueEnumConst(wireName: r'draft')
  static const InspectionStandardStatus draft = _$draft;

  static Serializer<InspectionStandardStatus> get serializer =>
      _$inspectionStandardStatusSerializer;

  const InspectionStandardStatus._(String name) : super(name);

  static BuiltSet<InspectionStandardStatus> get values => _$values;
  static InspectionStandardStatus valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
