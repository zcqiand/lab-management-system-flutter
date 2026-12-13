//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'report_name_interface_link.g.dart';

/// 报告名称↔界面关联行
///
/// Properties:
/// * [reportNameCode] - 报告名称 code
/// * [reportNameInterfaceCode] - 报告名称界面 code
@BuiltValue()
abstract class ReportNameInterfaceLink
    implements Built<ReportNameInterfaceLink, ReportNameInterfaceLinkBuilder> {
  /// 报告名称 code
  @BuiltValueField(wireName: r'reportNameCode')
  String get reportNameCode;

  /// 报告名称界面 code
  @BuiltValueField(wireName: r'reportNameInterfaceCode')
  String get reportNameInterfaceCode;

  ReportNameInterfaceLink._();

  factory ReportNameInterfaceLink([
    void updates(ReportNameInterfaceLinkBuilder b),
  ]) = _$ReportNameInterfaceLink;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReportNameInterfaceLinkBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReportNameInterfaceLink> get serializer =>
      _$ReportNameInterfaceLinkSerializer();
}

class _$ReportNameInterfaceLinkSerializer
    implements PrimitiveSerializer<ReportNameInterfaceLink> {
  @override
  final Iterable<Type> types = const [
    ReportNameInterfaceLink,
    _$ReportNameInterfaceLink,
  ];

  @override
  final String wireName = r'ReportNameInterfaceLink';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReportNameInterfaceLink object, {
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
    ReportNameInterfaceLink object, {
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
    required ReportNameInterfaceLinkBuilder result,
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
  ReportNameInterfaceLink deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReportNameInterfaceLinkBuilder();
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
