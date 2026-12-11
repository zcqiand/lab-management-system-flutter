//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lab_management_system_flutter/generated/model/print_render_request_fields_value_any_of_inner.dart';

import 'dart:core';

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/any_of.dart';

part 'print_render_request_fields_value.g.dart';

/// PrintRenderRequestFieldsValue
@BuiltValue()
abstract class PrintRenderRequestFieldsValue
    implements
        Built<
          PrintRenderRequestFieldsValue,
          PrintRenderRequestFieldsValueBuilder
        > {
  /// Any Of [BuiltList<PrintRenderRequestFieldsValueAnyOfInner>], [String], [double]
  AnyOf get anyOf;

  PrintRenderRequestFieldsValue._();

  factory PrintRenderRequestFieldsValue([
    void updates(PrintRenderRequestFieldsValueBuilder b),
  ]) = _$PrintRenderRequestFieldsValue;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PrintRenderRequestFieldsValueBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PrintRenderRequestFieldsValue> get serializer =>
      _$PrintRenderRequestFieldsValueSerializer();
}

class _$PrintRenderRequestFieldsValueSerializer
    implements PrimitiveSerializer<PrintRenderRequestFieldsValue> {
  @override
  final Iterable<Type> types = const [
    PrintRenderRequestFieldsValue,
    _$PrintRenderRequestFieldsValue,
  ];

  @override
  final String wireName = r'PrintRenderRequestFieldsValue';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PrintRenderRequestFieldsValue object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {}

  @override
  Object serialize(
    Serializers serializers,
    PrintRenderRequestFieldsValue object, {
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
  PrintRenderRequestFieldsValue deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PrintRenderRequestFieldsValueBuilder();
    Object? anyOfDataSrc;
    final targetType = const FullType(AnyOf, [
      FullType(String),
      FullType(double),
      FullType(BuiltList, [FullType(PrintRenderRequestFieldsValueAnyOfInner)]),
    ]);
    anyOfDataSrc = serialized;
    result.anyOf = serializers.deserialize(
      anyOfDataSrc,
      specifiedType: targetType,
    ) as AnyOf;
    return result.build();
  }
}
