//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'dart:core';

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/any_of.dart';

part 'print_render_request_fields_value_any_of_inner.g.dart';

/// PrintRenderRequestFieldsValueAnyOfInner
@BuiltValue()
abstract class PrintRenderRequestFieldsValueAnyOfInner
    implements
        Built<
          PrintRenderRequestFieldsValueAnyOfInner,
          PrintRenderRequestFieldsValueAnyOfInnerBuilder
        > {
  /// Any Of [String], [double]
  AnyOf get anyOf;

  PrintRenderRequestFieldsValueAnyOfInner._();

  factory PrintRenderRequestFieldsValueAnyOfInner([
    void updates(PrintRenderRequestFieldsValueAnyOfInnerBuilder b),
  ]) = _$PrintRenderRequestFieldsValueAnyOfInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PrintRenderRequestFieldsValueAnyOfInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PrintRenderRequestFieldsValueAnyOfInner> get serializer =>
      _$PrintRenderRequestFieldsValueAnyOfInnerSerializer();
}

class _$PrintRenderRequestFieldsValueAnyOfInnerSerializer
    implements PrimitiveSerializer<PrintRenderRequestFieldsValueAnyOfInner> {
  @override
  final Iterable<Type> types = const [
    PrintRenderRequestFieldsValueAnyOfInner,
    _$PrintRenderRequestFieldsValueAnyOfInner,
  ];

  @override
  final String wireName = r'PrintRenderRequestFieldsValueAnyOfInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PrintRenderRequestFieldsValueAnyOfInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {}

  @override
  Object serialize(
    Serializers serializers,
    PrintRenderRequestFieldsValueAnyOfInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final anyOf = object.anyOf;
    return serializers.serialize(
      anyOf,
      specifiedType: FullType(
        AnyOf,
        anyOf.types.map((type) => FullType(type)).toList(),
      ),
    )!;
  }

  @override
  PrintRenderRequestFieldsValueAnyOfInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PrintRenderRequestFieldsValueAnyOfInnerBuilder();
    Object? anyOfDataSrc;
    final targetType = const FullType(AnyOf, [
      FullType(String),
      FullType(double),
    ]);
    anyOfDataSrc = serialized;
    result.anyOf = serializers.deserialize(
      anyOfDataSrc,
      specifiedType: targetType,
    ) as AnyOf;
    return result.build();
  }
}
