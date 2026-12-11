// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_name_interfaces_unlink_report_name_interface_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReportNameInterfacesUnlinkReportNameInterfaceRequest
    extends ReportNameInterfacesUnlinkReportNameInterfaceRequest {
  @override
  final String reportNameCode;
  @override
  final String reportNameInterfaceCode;

  factory _$ReportNameInterfacesUnlinkReportNameInterfaceRequest([
    void Function(ReportNameInterfacesUnlinkReportNameInterfaceRequestBuilder)?
    updates,
  ]) =>
      (ReportNameInterfacesUnlinkReportNameInterfaceRequestBuilder()
            ..update(updates))
          ._build();

  _$ReportNameInterfacesUnlinkReportNameInterfaceRequest._({
    required this.reportNameCode,
    required this.reportNameInterfaceCode,
  }) : super._();
  @override
  ReportNameInterfacesUnlinkReportNameInterfaceRequest rebuild(
    void Function(ReportNameInterfacesUnlinkReportNameInterfaceRequestBuilder)
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReportNameInterfacesUnlinkReportNameInterfaceRequestBuilder toBuilder() =>
      ReportNameInterfacesUnlinkReportNameInterfaceRequestBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReportNameInterfacesUnlinkReportNameInterfaceRequest &&
        reportNameCode == other.reportNameCode &&
        reportNameInterfaceCode == other.reportNameInterfaceCode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reportNameCode.hashCode);
    _$hash = $jc(_$hash, reportNameInterfaceCode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'ReportNameInterfacesUnlinkReportNameInterfaceRequest',
          )
          ..add('reportNameCode', reportNameCode)
          ..add('reportNameInterfaceCode', reportNameInterfaceCode))
        .toString();
  }
}

class ReportNameInterfacesUnlinkReportNameInterfaceRequestBuilder
    implements
        Builder<
          ReportNameInterfacesUnlinkReportNameInterfaceRequest,
          ReportNameInterfacesUnlinkReportNameInterfaceRequestBuilder
        > {
  _$ReportNameInterfacesUnlinkReportNameInterfaceRequest? _$v;

  String? _reportNameCode;
  String? get reportNameCode => _$this._reportNameCode;
  set reportNameCode(String? reportNameCode) =>
      _$this._reportNameCode = reportNameCode;

  String? _reportNameInterfaceCode;
  String? get reportNameInterfaceCode => _$this._reportNameInterfaceCode;
  set reportNameInterfaceCode(String? reportNameInterfaceCode) =>
      _$this._reportNameInterfaceCode = reportNameInterfaceCode;

  ReportNameInterfacesUnlinkReportNameInterfaceRequestBuilder() {
    ReportNameInterfacesUnlinkReportNameInterfaceRequest._defaults(this);
  }

  ReportNameInterfacesUnlinkReportNameInterfaceRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reportNameCode = $v.reportNameCode;
      _reportNameInterfaceCode = $v.reportNameInterfaceCode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReportNameInterfacesUnlinkReportNameInterfaceRequest other) {
    _$v = other as _$ReportNameInterfacesUnlinkReportNameInterfaceRequest;
  }

  @override
  void update(
    void Function(ReportNameInterfacesUnlinkReportNameInterfaceRequestBuilder)?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  ReportNameInterfacesUnlinkReportNameInterfaceRequest build() => _build();

  _$ReportNameInterfacesUnlinkReportNameInterfaceRequest _build() {
    final _$result =
        _$v ??
        _$ReportNameInterfacesUnlinkReportNameInterfaceRequest._(
          reportNameCode: BuiltValueNullFieldError.checkNotNull(
            reportNameCode,
            r'ReportNameInterfacesUnlinkReportNameInterfaceRequest',
            'reportNameCode',
          ),
          reportNameInterfaceCode: BuiltValueNullFieldError.checkNotNull(
            reportNameInterfaceCode,
            r'ReportNameInterfacesUnlinkReportNameInterfaceRequest',
            'reportNameInterfaceCode',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
