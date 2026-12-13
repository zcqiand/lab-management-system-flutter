// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_name_interface_link.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReportNameInterfaceLink extends ReportNameInterfaceLink {
  @override
  final String reportNameCode;
  @override
  final String reportNameInterfaceCode;

  factory _$ReportNameInterfaceLink([
    void Function(ReportNameInterfaceLinkBuilder)? updates,
  ]) => (ReportNameInterfaceLinkBuilder()..update(updates))._build();

  _$ReportNameInterfaceLink._({
    required this.reportNameCode,
    required this.reportNameInterfaceCode,
  }) : super._();
  @override
  ReportNameInterfaceLink rebuild(
    void Function(ReportNameInterfaceLinkBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReportNameInterfaceLinkBuilder toBuilder() =>
      ReportNameInterfaceLinkBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReportNameInterfaceLink &&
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
    return (newBuiltValueToStringHelper(r'ReportNameInterfaceLink')
          ..add('reportNameCode', reportNameCode)
          ..add('reportNameInterfaceCode', reportNameInterfaceCode))
        .toString();
  }
}

class ReportNameInterfaceLinkBuilder
    implements
        Builder<ReportNameInterfaceLink, ReportNameInterfaceLinkBuilder> {
  _$ReportNameInterfaceLink? _$v;

  String? _reportNameCode;
  String? get reportNameCode => _$this._reportNameCode;
  set reportNameCode(String? reportNameCode) =>
      _$this._reportNameCode = reportNameCode;

  String? _reportNameInterfaceCode;
  String? get reportNameInterfaceCode => _$this._reportNameInterfaceCode;
  set reportNameInterfaceCode(String? reportNameInterfaceCode) =>
      _$this._reportNameInterfaceCode = reportNameInterfaceCode;

  ReportNameInterfaceLinkBuilder() {
    ReportNameInterfaceLink._defaults(this);
  }

  ReportNameInterfaceLinkBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reportNameCode = $v.reportNameCode;
      _reportNameInterfaceCode = $v.reportNameInterfaceCode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReportNameInterfaceLink other) {
    _$v = other as _$ReportNameInterfaceLink;
  }

  @override
  void update(void Function(ReportNameInterfaceLinkBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReportNameInterfaceLink build() => _build();

  _$ReportNameInterfaceLink _build() {
    final _$result =
        _$v ??
        _$ReportNameInterfaceLink._(
          reportNameCode: BuiltValueNullFieldError.checkNotNull(
            reportNameCode,
            r'ReportNameInterfaceLink',
            'reportNameCode',
          ),
          reportNameInterfaceCode: BuiltValueNullFieldError.checkNotNull(
            reportNameInterfaceCode,
            r'ReportNameInterfaceLink',
            'reportNameInterfaceCode',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
