import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart'
    hide AuthState;

import 'receipt_providers.dart';

/// 列表状态机（G-10 三分错误形态）。
sealed class ReceiptListState {
  // const 基构造：子态全是 const 构造（缺它编译红——Phase 1 AuthState 同款）。
  const ReceiptListState();
}

class ReceiptListLoading extends ReceiptListState {
  const ReceiptListLoading();
}

class ReceiptListLoaded extends ReceiptListState {
  const ReceiptListLoaded({
    required this.items,
    this.contractId,
    this.flowStatus,
    this.filter,
    this.keyword,
  });
  final BuiltList<SampleReceipt> items;
  final String? contractId;
  final FlowStatus? flowStatus;

  /// 三态粗过滤（2026-12-13 用户令④，android ReceiptFilter 同语义）：
  /// null=全部 / 'not_yet' / 'submitted'——生成 API `filter` 参数直通。
  final String? filter;
  final String? keyword;
}

class ReceiptListEmpty extends ReceiptListState {
  const ReceiptListEmpty({
    this.contractId,
    this.flowStatus,
    this.filter,
    this.keyword,
  });
  final String? contractId;
  final FlowStatus? flowStatus;
  final String? filter;
  final String? keyword;
}

class ReceiptListError extends ReceiptListState {
  const ReceiptListError({required this.message});
  final String message;
}

class ReceiptListController extends Notifier<ReceiptListState> {
  late final ReceiptsApi _api;

  @override
  ReceiptListState build() {
    _api = ref.watch(receiptsApiProvider);
    return const ReceiptListLoading();
  }

  /// silent=true 不闪 loading（下拉刷新复用）。
  /// autoDispose 后 await 间隙 provider 可能已 dispose（页面 pop/登出）——
  /// 醒来先查 ref.mounted，陈旧响应丢弃不写 state（riverpod UnmountedRefException）。
  Future<void> load({
    String? contractId,
    FlowStatus? flowStatus,
    String? filter,
    String? keyword,
    bool silent = false,
  }) async {
    if (!silent) state = const ReceiptListLoading();
    try {
      final response = await _api.receiptsListReceipts(
        contractId: contractId,
        flowStatus: flowStatus,
        filter: filter,
        keyword: keyword,
      );
      if (!ref.mounted) return;
      final items = response.data?.items ?? BuiltList<SampleReceipt>();
      if (items.isEmpty) {
        state = ReceiptListEmpty(
          contractId: contractId,
          flowStatus: flowStatus,
          filter: filter,
          keyword: keyword,
        );
      } else {
        state = ReceiptListLoaded(
          items: items,
          contractId: contractId,
          flowStatus: flowStatus,
          filter: filter,
          keyword: keyword,
        );
      }
    } on DioException catch (e) {
      if (!ref.mounted) return;
      state = ReceiptListError(message: _mapError(e));
    }
  }

  String _mapError(DioException e) {
    if (e.response == null) return '无法连接服务器';
    return '加载失败，请重试';
  }
}

/// Produces 契约：autoDispose（终审 C-1/I-3/T5d 收口）——页级业务 provider
/// 随页面 pop 即 dispose，杜绝 keepAlive 陈旧态跨页渗漏（列表→详情 r-1→
/// 返回→r-2 首帧闪错单、登出换账号闪前租户数据）；api 等无状态 provider 不动。
final receiptListControllerProvider =
    NotifierProvider.autoDispose<ReceiptListController, ReceiptListState>(
      ReceiptListController.new,
    );
