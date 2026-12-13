// @entry M03.F01.I01
// @entry M03.F01.I11
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'flow_status_label.dart';
import 'receipt_detail_page.dart';
import 'receipt_form_page.dart';
import 'receipt_list_controller.dart';

/// 接样单列表（M03.F01.I01）。
class ReceiptsListPage extends ConsumerStatefulWidget {
  const ReceiptsListPage({super.key});

  @override
  ConsumerState<ReceiptsListPage> createState() => _ReceiptsListPageState();
}

class _ReceiptsListPageState extends ConsumerState<ReceiptsListPage> {
  // 过滤值留页侧（I-1，spec §3）：文本未提交不算过滤，提交/下拉改动才
  // 触发 load；刷新从同一来源取参，保证「所见即所刷」。
  final _keywordCtrl = TextEditingController();

  /// 三态粗过滤（2026-12-13 用户令④，android ReceiptFilter 同语义）：
  /// null=全部 / 'not_yet'（接样中）/ 'submitted'（已接样）。
  String? _filter;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(receiptListControllerProvider.notifier).load(),
    );
  }

  @override
  void dispose() {
    _keywordCtrl.dispose();
    super.dispose();
  }

  ({String? filter, String? keyword}) get _filters => (
    filter: _filter,
    keyword: _keywordCtrl.text.trim().isEmpty ? null : _keywordCtrl.text.trim(),
  );

  void _applyFilters() {
    final f = _filters;
    ref
        .read(receiptListControllerProvider.notifier)
        .load(filter: f.filter, keyword: f.keyword);
  }

  /// 下拉刷新（保过滤器，终审 T5a 收口）：以过滤区当前值 silent 刷新，
  /// 不闪 Loading（T2a）。
  Future<void> _refresh() {
    final f = _filters;
    return ref
        .read(receiptListControllerProvider.notifier)
        .load(filter: f.filter, keyword: f.keyword, silent: true);
  }

  @override
  Widget build(BuildContext context) {
    final listState = ref.watch(receiptListControllerProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('接样单'),
        actions: [
          // 新建入口回归（M03.F01.I03 入口面，2026-12-13 用户令对齐 android
          // 正典——2026-12-11 列表只读面退役翻转）：文案「新建」（android 扫尾
          // 批 WP-A 定短文案），filled 实心与表单保存条提交钮同款；AppBar
          // actions 即头部区行尾右对齐的 idiomatic 落。
          FilledButton(
            // create 成功同屏切 EDIT 不 pop（android 正典）——用户手动返回时
            // silent 刷新（保过滤器，终审 T5a 链），列表刷到含新单（Task 6
            // 重载缝收口：旧 controller Success-pop 重载链退役后的承接）。
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => const ReceiptFormPage(),
                ),
              );
              if (mounted) _refresh();
            },
            child: const Text('新建'),
          ),
          // 2026-12-13 用户令②：任务分配/报告审核/报告批准/账户/登出五个
          // IconButton 退役——顶栏只留「新建」；导航由首页工作台四入口卡
          // + 退出登录承接（home_page.dart）。
        ],
      ),
      // 新建 FAB 退役（2026-12-11 用户令）已于 2026-12-13 翻转——入口回归至
      // AppBar actions（见上方 actions 首件注）；表单屏同时服务新建与详情编辑。
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            // 搜索只留关键字（2026-12-13 用户令③）：「合同 ID」框退役，
            // wire 上不再带 contractId（controller 参数本批不动，另批再清）。
            child: TextField(
              controller: _keywordCtrl,
              decoration: const InputDecoration(
                labelText: '关键词',
                isDense: true,
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _applyFilters(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: DropdownButtonFormField<String?>(
                // 三态粗过滤（2026-12-13 用户令④，android ReceiptFilter 同
                // 语义）：全部/接样中/已接样（文案按用户令逐字，覆令差异
                // vs android/web 正典「未提交/已提交」挂账）；8 值环节下拉
                // 退役。value: 已废弃（v3.33 后）——initialValue 同义替换；
                // onChanged 后字段自管内部态。
                initialValue: _filter,
                decoration: const InputDecoration(
                  labelText: '状态',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem<String?>(value: null, child: Text('全部')),
                  DropdownMenuItem<String?>(
                    value: 'not_yet',
                    child: Text('接样中'),
                  ),
                  DropdownMenuItem<String?>(
                    value: 'submitted',
                    child: Text('已接样'),
                  ),
                ],
                onChanged: (v) {
                  setState(() => _filter = v);
                  _applyFilters();
                },
              ),
            ),
          ),
          Expanded(
            child: switch (listState) {
              ReceiptListLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
              ReceiptListEmpty() => const Center(child: Text('暂无接样单')),
              ReceiptListError(:final message) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(message),
                    const SizedBox(height: 8),
                    FilledButton(
                      onPressed: _applyFilters,
                      child: const Text('重试'),
                    ),
                  ],
                ),
              ),
              ReceiptListLoaded(:final items) => RefreshIndicator(
                onRefresh: _refresh,
                child: ListView.separated(
                  // T3b：列表短于视口（演示数据常态）也能拉动触发下拉刷新。
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: items.length,
                  itemBuilder: (context, i) {
                    final r = items[i];
                    return ListTile(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => ReceiptDetailPage(receiptId: r.id),
                        ),
                      ),
                      title: Text(
                        '${r.commissionCode}（${r.projectName ?? '未填项目名'}）',
                      ),
                      subtitle: Text(
                        '${r.categoryCode} · ${flowStatusLabel(r.flowStatus)} · ${r.receivedBy}',
                      ),
                      trailing: Text(r.commissionDate),
                    );
                  },
                  separatorBuilder: (_, _) => const Divider(height: 1),
                ),
              ),
            },
          ),
        ],
      ),
    );
  }
}
