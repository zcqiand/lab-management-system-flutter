//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lab_management_system_flutter/generated/rules_api/model/calc_sample_context.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'calc_evaluate_request.g.dart';

/// CalcEvaluateRequest
///
/// Properties:
/// * [parameterCode] - 检测参数码（calc_methods.inspection_parameter_code，服务端选行键之一）
/// * [judgmentStandardCode] - 判定依据标准码（tech_req.judgment_standard_code 选行键；2026-11-25 人裁：判定依据必填，缺省 400）
/// * [testingStandardCode] - 检测依据标准码（calc_methods.testing_standard_code 选行键；2026-11-25 人裁：可空——空时服务端按参数选行，obj 升序首个）
/// * [contexts] - 每组试件一个上下文（实测值键值集）
/// * [sample] - 样品属性上下文（裁定 3：techReq 行属性过滤）；缺省=零过滤
@BuiltValue()
abstract class CalcEvaluateRequest
    implements Built<CalcEvaluateRequest, CalcEvaluateRequestBuilder> {
  /// 检测参数码（calc_methods.inspection_parameter_code，服务端选行键之一）
  @BuiltValueField(wireName: r'parameterCode')
  String get parameterCode;

  /// 判定依据标准码（tech_req.judgment_standard_code 选行键；2026-11-25 人裁：判定依据必填，缺省 400）
  @BuiltValueField(wireName: r'judgmentStandardCode')
  String get judgmentStandardCode;

  /// 检测依据标准码（calc_methods.testing_standard_code 选行键；2026-11-25 人裁：可空——空时服务端按参数选行，obj 升序首个）
  @BuiltValueField(wireName: r'testingStandardCode')
  String? get testingStandardCode;

  /// 每组试件一个上下文（实测值键值集）
  @BuiltValueField(wireName: r'contexts')
  BuiltList<BuiltMap<String, double>> get contexts;

  /// 样品属性上下文（裁定 3：techReq 行属性过滤）；缺省=零过滤
  @BuiltValueField(wireName: r'sample')
  CalcSampleContext? get sample;

  CalcEvaluateRequest._();

  factory CalcEvaluateRequest([void updates(CalcEvaluateRequestBuilder b)]) =
      _$CalcEvaluateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CalcEvaluateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CalcEvaluateRequest> get serializer =>
      _$CalcEvaluateRequestSerializer();
}

class _$CalcEvaluateRequestSerializer
    implements PrimitiveSerializer<CalcEvaluateRequest> {
  @override
  final Iterable<Type> types = const [
    CalcEvaluateRequest,
    _$CalcEvaluateRequest,
  ];

  @override
  final String wireName = r'CalcEvaluateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CalcEvaluateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'parameterCode';
    yield serializers.serialize(
      object.parameterCode,
      specifiedType: const FullType(String),
    );
    yield r'judgmentStandardCode';
    yield serializers.serialize(
      object.judgmentStandardCode,
      specifiedType: const FullType(String),
    );
    if (object.testingStandardCode != null) {
      yield r'testingStandardCode';
      yield serializers.serialize(
        object.testingStandardCode,
        specifiedType: const FullType(String),
      );
    }
    yield r'contexts';
    yield serializers.serialize(
      object.contexts,
      specifiedType: const FullType(BuiltList, [
        FullType(BuiltMap, [FullType(String), FullType(double)]),
      ]),
    );
    if (object.sample != null) {
      yield r'sample';
      yield serializers.serialize(
        object.sample,
        specifiedType: const FullType(CalcSampleContext),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CalcEvaluateRequest object, {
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
    required CalcEvaluateRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'parameterCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.parameterCode = valueDes;
          break;
        case r'judgmentStandardCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.judgmentStandardCode = valueDes;
          break;
        case r'testingStandardCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.testingStandardCode = valueDes;
          break;
        case r'contexts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [
              FullType(BuiltMap, [FullType(String), FullType(double)]),
            ]),
          ) as BuiltList<BuiltMap<String, double>>;
          result.contexts.replace(valueDes);
          break;
        case r'sample':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(CalcSampleContext),
          ) as CalcSampleContext?;
          if (valueDes == null) continue;
          result.sample.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CalcEvaluateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CalcEvaluateRequestBuilder();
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
