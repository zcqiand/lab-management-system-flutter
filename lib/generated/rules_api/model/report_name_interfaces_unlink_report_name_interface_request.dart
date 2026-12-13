//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'report_name_interfaces_unlink_report_name_interface_request.g.dart';

/// ReportNameInterfacesUnlinkReportNameInterfaceRequest
///
/// Properties:
/// * [reportNameCode]
/// * [reportNameInterfaceCode]
@BuiltValue()
abstract class ReportNameInterfacesUnlinkReportNameInterfaceRequest
    implements
        Built<
          ReportNameInterfacesUnlinkReportNameInterfaceRequest,
          ReportNameInterfacesUnlinkReportNameInterfaceRequestBuilder
        > {
  @BuiltValueField(wireName: r'reportNameCode')
  String get reportNameCode;

  @BuiltValueField(wireName: r'reportNameInterfaceCode')
  String get reportNameInterfaceCode;

  ReportNameInterfacesUnlinkReportNameInterfaceRequest._();

  factory ReportNameInterfacesUnlinkReportNameInterfaceRequest([
    void updates(ReportNameInterfacesUnlinkReportNameInterfaceRequestBuilder b),
  ]) = _$ReportNameInterfacesUnlinkReportNameInterfaceRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(
    ReportNameInterfacesUnlinkReportNameInterfaceRequestBuilder b,
  ) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReportNameInterfacesUnlinkReportNameInterfaceRequest>
  get serializer =>
      _$ReportNameInterfacesUnlinkReportNameInterfaceRequestSerializer();
}

class _$ReportNameInterfacesUnlinkReportNameInterfaceRequestSerializer
    implements
        PrimitiveSerializer<
          ReportNameInterfacesUnlinkReportNameInterfaceRequest
        > {
  @override
  final Iterable<Type> types = const [
    ReportNameInterfacesUnlinkReportNameInterfaceRequest,
    _$ReportNameInterfacesUnlinkReportNameInterfaceRequest,
  ];

  @override
  final String wireName =
      r'ReportNameInterfacesUnlinkReportNameInterfaceRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReportNameInterfacesUnlinkReportNameInterfaceRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'reportNameCode';
    yield serializers.serialize(
      object.reportNameCode,
      specifiedType: const FullType(String),
    );
    yield r'reportNameInterfaceCode';
    yield serializers.serialize(
      object.reportNameInterfaceCode,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReportNameInterfacesUnlinkReportNameInterfaceRequest object, {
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
    required ReportNameInterfacesUnlinkReportNameInterfaceRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'reportNameCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reportNameCode = valueDes;
          break;
        case r'reportNameInterfaceCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reportNameInterfaceCode = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReportNameInterfacesUnlinkReportNameInterfaceRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result =
        ReportNameInterfacesUnlinkReportNameInterfaceRequestBuilder();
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
