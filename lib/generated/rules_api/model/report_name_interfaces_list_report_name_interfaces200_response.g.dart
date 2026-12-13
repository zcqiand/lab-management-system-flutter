// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_name_interfaces_list_report_name_interfaces200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReportNameInterfacesListReportNameInterfaces200Response
    extends ReportNameInterfacesListReportNameInterfaces200Response {
  @override
  final BuiltList<ReportNameInterface> items;
  @override
  final int page;
  @override
  final int pageSize;
  @override
  final int total;

  factory _$ReportNameInterfacesListReportNameInterfaces200Response([
    void Function(
      ReportNameInterfacesListReportNameInterfaces200ResponseBuilder,
    )?
    updates,
  ]) =>
      (ReportNameInterfacesListReportNameInterfaces200ResponseBuilder()
            ..update(updates))
          ._build();

  _$ReportNameInterfacesListReportNameInterfaces200Response._({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.total,
  }) : super._();
  @override
  ReportNameInterfacesListReportNameInterfaces200Response rebuild(
    void Function(
      ReportNameInterfacesListReportNameInterfaces200ResponseBuilder,
    )
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReportNameInterfacesListReportNameInterfaces200ResponseBuilder toBuilder() =>
      ReportNameInterfacesListReportNameInterfaces200ResponseBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReportNameInterfacesListReportNameInterfaces200Response &&
        items == other.items &&
        page == other.page &&
        pageSize == other.pageSize &&
        total == other.total;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jc(_$hash, page.hashCode);
    _$hash = $jc(_$hash, pageSize.hashCode);
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'ReportNameInterfacesListReportNameInterfaces200Response',
          )
          ..add('items', items)
          ..add('page', page)
          ..add('pageSize', pageSize)
          ..add('total', total))
        .toString();
  }
}

class ReportNameInterfacesListReportNameInterfaces200ResponseBuilder
    implements
        Builder<
          ReportNameInterfacesListReportNameInterfaces200Response,
          ReportNameInterfacesListReportNameInterfaces200ResponseBuilder
        > {
  _$ReportNameInterfacesListReportNameInterfaces200Response? _$v;

  ListBuilder<ReportNameInterface>? _items;
  ListBuilder<ReportNameInterface> get items =>
      _$this._items ??= ListBuilder<ReportNameInterface>();
  set items(ListBuilder<ReportNameInterface>? items) => _$this._items = items;

  int? _page;
  int? get page => _$this._page;
  set page(int? page) => _$this._page = page;

  int? _pageSize;
  int? get pageSize => _$this._pageSize;
  set pageSize(int? pageSize) => _$this._pageSize = pageSize;

  int? _total;
  int? get total => _$this._total;
  set total(int? total) => _$this._total = total;

  ReportNameInterfacesListReportNameInterfaces200ResponseBuilder() {
    ReportNameInterfacesListReportNameInterfaces200Response._defaults(this);
  }

  ReportNameInterfacesListReportNameInterfaces200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _items = $v.items.toBuilder();
      _page = $v.page;
      _pageSize = $v.pageSize;
      _total = $v.total;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReportNameInterfacesListReportNameInterfaces200Response other) {
    _$v = other as _$ReportNameInterfacesListReportNameInterfaces200Response;
  }

  @override
  void update(
    void Function(
      ReportNameInterfacesListReportNameInterfaces200ResponseBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  ReportNameInterfacesListReportNameInterfaces200Response build() => _build();

  _$ReportNameInterfacesListReportNameInterfaces200Response _build() {
    _$ReportNameInterfacesListReportNameInterfaces200Response _$result;
    try {
      _$result =
          _$v ??
          _$ReportNameInterfacesListReportNameInterfaces200Response._(
            items: items.build(),
            page: BuiltValueNullFieldError.checkNotNull(
              page,
              r'ReportNameInterfacesListReportNameInterfaces200Response',
              'page',
            ),
            pageSize: BuiltValueNullFieldError.checkNotNull(
              pageSize,
              r'ReportNameInterfacesListReportNameInterfaces200Response',
              'pageSize',
            ),
            total: BuiltValueNullFieldError.checkNotNull(
              total,
              r'ReportNameInterfacesListReportNameInterfaces200Response',
              'total',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReportNameInterfacesListReportNameInterfaces200Response',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
