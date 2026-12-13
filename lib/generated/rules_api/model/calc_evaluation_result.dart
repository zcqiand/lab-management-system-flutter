//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lab_management_system_flutter/generated/rules_api/model/calc_error.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'calc_evaluation_result.g.dart';

/// CalcEvaluationResult
///
/// Properties:
/// * [strengths] - 逐组结果；无效组 = null（非 0，不兜 0）
/// * [mean] - 有效组全精度均值；无有效组 = null（引擎不修约，展示口径归调用侧）
/// * [errors]
/// * [verdict] - \"合格\" | \"不合格\" | \"\"（mean null / techReq 缺失 / comparison 不命中 → \"\"）
@BuiltValue()
abstract class CalcEvaluationResult
    implements Built<CalcEvaluationResult, CalcEvaluationResultBuilder> {
  /// 逐组结果；无效组 = null（非 0，不兜 0）
  @BuiltValueField(wireName: r'strengths')
  BuiltList<double?> get strengths;

  /// 有效组全精度均值；无有效组 = null（引擎不修约，展示口径归调用侧）
  @BuiltValueField(wireName: r'mean')
  double? get mean;

  @BuiltValueField(wireName: r'errors')
  BuiltList<CalcError> get errors;

  /// \"合格\" | \"不合格\" | \"\"（mean null / techReq 缺失 / comparison 不命中 → \"\"）
  @BuiltValueField(wireName: r'verdict')
  String get verdict;

  CalcEvaluationResult._();

  factory CalcEvaluationResult([void updates(CalcEvaluationResultBuilder b)]) =
      _$CalcEvaluationResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CalcEvaluationResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CalcEvaluationResult> get serializer =>
      _$CalcEvaluationResultSerializer();
}

class _$CalcEvaluationResultSerializer
    implements PrimitiveSerializer<CalcEvaluationResult> {
  @override
  final Iterable<Type> types = const [
    CalcEvaluationResult,
    _$CalcEvaluationResult,
  ];

  @override
  final String wireName = r'CalcEvaluationResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CalcEvaluationResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'strengths';
    yield serializers.serialize(
      object.strengths,
      specifiedType: const FullType(BuiltList, [FullType.nullable(double)]),
    );
    yield r'mean';
    yield object.mean == null
        ? null
        : serializers.serialize(
            object.mean,
            specifiedType: const FullType.nullable(double),
          );
    yield r'errors';
    yield serializers.serialize(
      object.errors,
      specifiedType: const FullType(BuiltList, [FullType(CalcError)]),
    );
    yield r'verdict';
    yield serializers.serialize(
      object.verdict,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CalcEvaluationResult object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(
      serializers,
      object,
      specifiedType: specifiedType,
    ).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CalcEvaluationResultBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'strengths':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [
              FullType.nullable(double),
            ]),
          ) as BuiltList<double?>;
          result.strengths.replace(valueDes);
          break;
        case r'mean':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.mean = valueDes;
          break;
        case r'errors':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(CalcError)]),
          ) as BuiltList<CalcError>;
          result.errors.replace(valueDes);
          break;
        case r'verdict':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.verdict = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CalcEvaluationResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CalcEvaluationResultBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}
