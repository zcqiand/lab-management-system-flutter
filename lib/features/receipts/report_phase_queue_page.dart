// @entry M03.F05.I01
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lab_management_system_flutter/core/auth/auth_state.dart';
import 'package:lab_management_system_flutter/core/auth/auth_controller.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart'
    hide AuthState;

import 'report_phase_queue_controller.dart';
import 'flow_status_label.dart';

/// operator 解析链（F02/F03 同款）：displayName 非空优先，否则 userId；
/// 双空 = 无操作人身份 → act 按钮全禁（ADR-0019）。
String? _resolveOperator(AuthState auth) => switch (auth) {
  Authed(:final userId, :final displayName) =>
    (displayName?.isNotEmpty ?? false) ? displayName : userId,
  _ => null,
};

/// 阶段页 UI 文案表（树 M03.F05/F06 I01/I02）：标题 + act 按钮文案 + 三态
/// 过滤选项文案（2026-12-13 用户令 WP-E 逐字：审核中/已审核、批准中/已批准；
/// android 正典=未审核/已审核、未批准/已批准，覆令差异挂账）。
/// F07/F08 发放/归档臂已废弃（ADR-0059 镜像，2026-12-11）。
class _PhaseUi {
  const _PhaseUi(
    this.title,
    this.submitLabel,
    this.returnLabel,
    this.notYetLabel,
    this.submittedLabel,
  );
  final String title;
  final String submitLabel;
  final String returnLabel;

  /// 三态过滤的 not_yet / submitted 两态展示文案（'全部' 同文共用）。
  final String notYetLabel;
  final String submittedLabel;
}

_PhaseUi _phaseUi(FlowStatus phase) => switch (phase) {
  FlowStatus.review => const _PhaseUi('报告审核', '审核通过', '退回数据录入', '审核中', '已审核'),
  FlowStatus.approval => const _PhaseUi('报告批准', '批准', '退回审核', '批准中', '已批准'),
  _ => const _PhaseUi('报告流程', '提交', '退回', '进行中', '已完成'),
};

/// 报告阶段队列页（M03.F05/F06 I01 通用：审核/批准两入口共用）。keyword
/// 过滤 + 多选 act 三动作（I02 提交/退回 + I05·I07 撤回）+ 行上呈现
/// reportCode 与环节中文（2026-12-11 android 界面批镜像）。
class ReportPhaseQueuePage extends ConsumerStatefulWidget {
  const ReportPhaseQueuePage({super.key, required this.phase});

  /// 本队列固定阶段。
  final FlowStatus phase;

  @override
  ConsumerState<ReportPhaseQueuePage> createState() =>
      _ReportPhaseQueuePageState();
}

class _ReportPhaseQueuePageState extends ConsumerState<ReportPhaseQueuePage> {
  final _keywordCtrl = TextEditingController();

  /// 三态粗过滤（2026-12-13 用户令 WP-E）：null=全部 / 'not_yet' /
  /// 'submitted'；队列钉死阶段不变，filter 叠加。
  String? _filter;

  /// 报告 PDF 预览目标（设计 D1，android ReportPhaseQueueScreen 同构）：行
  /// 「预览」钮置整行 receipt（id+categoryCode），非空即预览屏早退路由
  /// （M03.F09.I03；正式渲染屏随预览链批 Task 12 落地）。
  SampleReceipt? _previewTarget;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref
          .read(reportPhaseQueueControllerProvider(widget.phase).notifier)
          .load(),
    );
  }

  @override
  void dispose() {
    _keywordCtrl.dispose();
    super.dispose();
  }

  void _submitKeyword() {
    final kw = _keywordCtrl.text.trim();
    ref
        .read(reportPhaseQueueControllerProvider(widget.phase).notifier)
        .load(keyword: kw.isEmpty ? null : kw, filter: _filter);
  }

  @override
  Widget build(BuildContext context) {
    // 报告 PDF 预览全屏早退路由（android previewTarget != null 早退同构）。
    final preview = _previewTarget;
    if (preview != null) {
      return _PdfPreviewPlaceholder(
        target: preview,
        onClose: () => setState(() => _previewTarget = null),
      );
    }
    final ui = _phaseUi(widget.phase);
    final queueState = ref.watch(
      reportPhaseQueueControllerProvider(widget.phase),
    );
    // act 批量反馈：Acting→Loaded 过渡携 actFeedback 转 SnackBar 上屏（F03 同款）。
    ref.listen<ReportPhaseQueueState>(
      reportPhaseQueueControllerProvider(widget.phase),
      (prev, next) {
        if (prev is ReportPhaseQueueActing &&
            next is ReportPhaseQueueLoaded &&
            next.actFeedback != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(next.actFeedback!)));
        }
      },
    );
    final operator = _resolveOperator(ref.watch(authControllerProvider));
    final acting = queueState is ReportPhaseQueueActing;
    final hasSelection =
        queueState is ReportPhaseQueueLoaded &&
        queueState.selectedIds.isNotEmpty;
    final actEnabled = hasSelection && !acting && operator != null;
    void runAct(FlowAction action) => ref
        .read(reportPhaseQueueControllerProvider(widget.phase).notifier)
        .runAct(action);
    return Scaffold(
      appBar: AppBar(title: Text(ui.title)),
      // act 操作条（I02 + I05·I07 撤回语义）：仅 Loaded/Acting 态上屏；
      // 零勾选/acting/无身份全禁。
      bottomNavigationBar: queueState is ReportPhaseQueueLoaded
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    TextButton(
                      onPressed: actEnabled
                          ? () => runAct(FlowAction.submit)
                          : null,
                      child: Text(ui.submitLabel),
                    ),
                    TextButton(
                      onPressed: actEnabled
                          ? () => runAct(FlowAction.return_)
                          : null,
                      child: Text(ui.returnLabel),
                    ),
                    TextButton(
                      onPressed: actEnabled
                          ? () => runAct(FlowAction.withdraw)
                          : null,
                      child: const Text('撤回'),
                    ),
                  ],
                ),
              ),
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: TextField(
              controller: _keywordCtrl,
              decoration: const InputDecoration(
                labelText: '关键词',
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onSubmitted: (_) => _submitKeyword(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: DropdownButtonFormField<String?>(
                // 三态过滤（2026-12-13 用户令 WP-E）：全部/not_yet/submitted，
                // 两态文案随阶段（审核中/已审核、批准中/已批准）；initialValue
                // 同义替换废弃 value（sample_ext_page 同注）。
                initialValue: _filter,
                decoration: const InputDecoration(
                  labelText: '状态',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem<String?>(
                    value: null,
                    child: Text('全部'),
                  ),
                  DropdownMenuItem<String?>(
                    value: 'not_yet',
                    child: Text(ui.notYetLabel),
                  ),
                  DropdownMenuItem<String?>(
                    value: 'submitted',
                    child: Text(ui.submittedLabel),
                  ),
                ],
                onChanged: (v) {
                  setState(() => _filter = v);
                  _submitKeyword();
                },
              ),
            ),
          ),
          Expanded(
            child: switch (queueState) {
              ReportPhaseQueueLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
              ReportPhaseQueueEmpty() => const Center(child: Text('暂无待办任务')),
              ReportPhaseQueueError(:final message) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(message),
                    const SizedBox(height: 8),
                    FilledButton(
                      onPressed: _submitKeyword,
                      child: const Text('重试'),
                    ),
                  ],
                ),
              ),
              ReportPhaseQueueLoaded(:final items, :final selectedIds) =>
                RefreshIndicator(
                  onRefresh: () {
                    final kw = _keywordCtrl.text.trim();
                    return ref
                        .read(
                          reportPhaseQueueControllerProvider(widget.phase)
                              .notifier,
                        )
                        .load(
                          keyword: kw.isEmpty ? null : kw,
                          filter: _filter,
                          silent: true,
                        );
                  },
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: items.length,
                    itemBuilder: (context, i) {
                      final r = items[i];
                      // ListTile + leading Checkbox（非 CheckboxListTile）：
                      // 后者内层 InkWell 吞整行点击（F03 实证）——本页虽无
                      // 行点开动作，结构保持同构。
                      return ListTile(
                        leading: Checkbox(
                          value: selectedIds.contains(r.id),
                          onChanged: (_) => ref
                              .read(
                                reportPhaseQueueControllerProvider(widget.phase)
                                    .notifier,
                              )
                              .toggleSelect(r.id),
                        ),
                        title: Text(
                          '${r.commissionCode}（${r.projectName ?? '未填项目名'}）',
                        ),
                        subtitle: Text(
                          '${flowStatusLabel(r.flowStatus)} · ${r.receivedBy} · ${r.commissionDate}',
                        ),
                        // 报告编号行上呈现（F07.I02）；行内动作预览首位
                        // （设计 D1，android ReportScreens.kt 行同构）。
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextButton(
                              onPressed: () =>
                                  setState(() => _previewTarget = r),
                              child: const Text('预览'),
                            ),
                            if (r.reportCode != null) ...[
                              const SizedBox(width: 4),
                              Text(r.reportCode!),
                            ],
                          ],
                        ),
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

/// 报告 PDF 预览占位屏（Task 11 队列入口路由面）：正式 syncfusion 渲染屏
/// （pdf_preview_page.dart，消费 pdf_preview_vm PdfPreviewVm Ready(bytes)）
/// 随预览链批 Task 12 落地后整体替换——占位只钉路由形状与关闭回路，
/// 不预写渲染面。
class _PdfPreviewPlaceholder extends StatelessWidget {
  const _PdfPreviewPlaceholder({required this.target, required this.onClose});

  final SampleReceipt target;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('报告预览'),
        actions: [TextButton(onPressed: onClose, child: const Text('关闭'))],
      ),
      body: Center(
        child: Text(
          '报告 PDF 渲染屏接入中（${target.commissionCode}）',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
