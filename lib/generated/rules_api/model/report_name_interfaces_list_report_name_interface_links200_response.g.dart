// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_name_interfaces_list_report_name_interface_links200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReportNameInterfacesListReportNameInterfaceLinks200Response
    extends ReportNameInterfacesListReportNameInterfaceLinks200Response {
  @override
  final BuiltList<ReportNameInterfaceLink> items;
  @override
  final int page;
  @override
  final int pageSize;
  @override
  final int total;

  factory _$ReportNameInterfacesListReportNameInterfaceLinks200Response([
    void Function(
      ReportNameInterfacesListReportNameInterfaceLinks200ResponseBuilder,
    )?
    updates,
  ]) =>
      (ReportNameInterfacesListReportNameInterfaceLinks200ResponseBuilder()
            ..update(updates))
          ._build();

  _$ReportNameInterfacesListReportNameInterfaceLinks200Response._({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.total,
  }) : super._();
  @override
  ReportNameInterfacesListReportNameInterfaceLinks200Response rebuild(
    void Function(
      ReportNameInterfacesListReportNameInterfaceLinks200ResponseBuilder,
    )
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReportNameInterfacesListReportNameInterfaceLinks200ResponseBuilder
  toBuilder() =>
      ReportNameInterfacesListReportNameInterfaceLinks200ResponseBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is ReportNameInterfacesListReportNameInterfaceLinks200Response &&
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
            r'ReportNameInterfacesListReportNameInterfaceLinks200Response',
          )
          ..add('items', items)
          ..add('page', page)
          ..add('pageSize', pageSize)
          ..add('total', total))
        .toString();
  }
}

class ReportNameInterfacesListReportNameInterfaceLinks200ResponseBuilder
    implements
        Builder<
          ReportNameInterfacesListReportNameInterfaceLinks200Response,
          ReportNameInterfacesListReportNameInterfaceLinks200ResponseBuilder
        > {
  _$ReportNameInterfacesListReportNameInterfaceLinks200Response? _$v;

  ListBuilder<ReportNameInterfaceLink>? _items;
  ListBuilder<ReportNameInterfaceLink> get items =>
      _$this._items ??= ListBuilder<ReportNameInterfaceLink>();
  set items(ListBuilder<ReportNameInterfaceLink>? items) =>
      _$this._items = items;

  int? _page;
  int? get page => _$this._page;
  set page(int? page) => _$this._page = page;

  int? _pageSize;
  int? get pageSize => _$this._pageSize;
  set pageSize(int? pageSize) => _$this._pageSize = pageSize;

  int? _total;
  int? get total => _$this._total;
  set total(int? total) => _$this._total = total;

  ReportNameInterfacesListReportNameInterfaceLinks200ResponseBuilder() {
    ReportNameInterfacesListReportNameInterfaceLinks200Response._defaults(this);
  }

  ReportNameInterfacesListReportNameInterfaceLinks200ResponseBuilder
  get _$this {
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
  void replace(
    ReportNameInterfacesListReportNameInterfaceLinks200Response other,
  ) {
    _$v =
        other as _$ReportNameInterfacesListReportNameInterfaceLinks200Response;
  }

  @override
  void update(
    void Function(
      ReportNameInterfacesListReportNameInterfaceLinks200ResponseBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  ReportNameInterfacesListReportNameInterfaceLinks200Response build() =>
      _build();

  _$ReportNameInterfacesListReportNameInterfaceLinks200Response _build() {
    _$ReportNameInterfacesListReportNameInterfaceLinks200Response _$result;
    try {
      _$result =
          _$v ??
          _$ReportNameInterfacesListReportNameInterfaceLinks200Response._(
            items: items.build(),
            page: BuiltValueNullFieldError.checkNotNull(
              page,
              r'ReportNameInterfacesListReportNameInterfaceLinks200Response',
              'page',
            ),
            pageSize: BuiltValueNullFieldError.checkNotNull(
              pageSize,
              r'ReportNameInterfacesListReportNameInterfaceLinks200Response',
              'pageSize',
            ),
            total: BuiltValueNullFieldError.checkNotNull(
              total,
              r'ReportNameInterfacesListReportNameInterfaceLinks200Response',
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
          r'ReportNameInterfacesListReportNameInterfaceLinks200Response',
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
