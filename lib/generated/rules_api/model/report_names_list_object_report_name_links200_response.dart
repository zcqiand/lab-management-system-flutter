//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lab_management_system_flutter/generated/rules_api/model/object_report_name_link.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'report_names_list_object_report_name_links200_response.g.dart';

/// ReportNamesListObjectReportNameLinks200Response
///
/// Properties:
/// * [items]
/// * [page] - 通用分页参数；具体语义以各 op 级 @doc 为准。
/// * [pageSize] - 通用分页参数；具体语义以各 op 级 @doc 为准。
/// * [total]
@BuiltValue()
abstract class ReportNamesListObjectReportNameLinks200Response
    implements
        Built<
          ReportNamesListObjectReportNameLinks200Response,
          ReportNamesListObjectReportNameLinks200ResponseBuilder
        > {
  @BuiltValueField(wireName: r'items')
  BuiltList<ObjectReportNameLink> get items;

  /// 通用分页参数；具体语义以各 op 级 @doc 为准。
  @BuiltValueField(wireName: r'page')
  int get page;

  /// 通用分页参数；具体语义以各 op 级 @doc 为准。
  @BuiltValueField(wireName: r'pageSize')
  int get pageSize;

  @BuiltValueField(wireName: r'total')
  int get total;

  ReportNamesListObjectReportNameLinks200Response._();

  factory ReportNamesListObjectReportNameLinks200Response([
    void updates(ReportNamesListObjectReportNameLinks200ResponseBuilder b),
  ]) = _$ReportNamesListObjectReportNameLinks200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(
    ReportNamesListObjectReportNameLinks200ResponseBuilder b,
  ) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReportNamesListObjectReportNameLinks200Response>
  get serializer =>
      _$ReportNamesListObjectReportNameLinks200ResponseSerializer();
}

class _$ReportNamesListObjectReportNameLinks200ResponseSerializer
    implements
        PrimitiveSerializer<ReportNamesListObjectReportNameLinks200Response> {
  @override
  final Iterable<Type> types = const [
    ReportNamesListObjectReportNameLinks200Response,
    _$ReportNamesListObjectReportNameLinks200Response,
  ];

  @override
  final String wireName = r'ReportNamesListObjectReportNameLinks200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReportNamesListObjectReportNameLinks200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [
        FullType(ObjectReportNameLink),
      ]),
    );
    yield r'page';
    yield serializers.serialize(
      object.page,
      specifiedType: const FullType(int),
    );
    yield r'pageSize';
    yield serializers.serialize(
      object.pageSize,
      specifiedType: const FullType(int),
    );
    yield r'total';
    yield serializers.serialize(
      object.total,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReportNamesListObjectReportNameLinks200Response object, {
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
    required ReportNamesListObjectReportNameLinks200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [
              FullType(ObjectReportNameLink),
            ]),
          ) as BuiltList<ObjectReportNameLink>;
          result.items.replace(valueDes);
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.page = valueDes;
          break;
        case r'pageSize':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.pageSize = valueDes;
          break;
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.total = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReportNamesListObjectReportNameLinks200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReportNamesListObjectReportNameLinks200ResponseBuilder();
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
