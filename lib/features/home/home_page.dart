// @entry M00.F01
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lab_management_system_flutter/core/auth/auth_controller.dart';
import 'package:lab_management_system_flutter/core/auth/providers.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart';
import 'package:lab_management_system_flutter/features/receipts/receipts_list_page.dart';
import 'package:lab_management_system_flutter/features/receipts/report_phase_queue_page.dart';
import 'package:lab_management_system_flutter/features/receipts/task_queue_page.dart';

/// 首页工作台（android HomeDashboard 同构镜像，2026-12-11 用户令「首页界面
/// 太简单单调」家族落地）：顶栏（标题+退出登录）+ 用户资料卡（头像首字符+
/// 主名+租户 chip）+ 租户条（点弹「切换租户」对话框，android 同款）+
/// 2×2 入口卡（接样列表/任务分配/报告审核/报告批准——ADR-0059 四钮形态）。
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  CurrentUserSession? _session;
  String? _error;
  bool _switching = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
  }

  Future<void> _load() async {
    try {
      final resp = await ref.read(authApiProvider).authGetCurrentUser();
      if (!mounted) return;
      setState(() {
        _session = resp.data!;
        _error = null;
      });
    } on Exception {
      if (!mounted) return;
      setState(() => _error = '无法连接服务器');
    }
  }

  /// 切换（M00.F02.I01，android 弹窗同款）：成功后重取会话；失败 SnackBar。
  Future<void> _switch(MyTenant t) async {
    final scaffold = ScaffoldMessenger.of(context);
    setState(() => _switching = true);
    final ok = await ref
        .read(authControllerProvider.notifier)
        .switchTenant(t.tenantId);
    if (!mounted) return;
    setState(() => _switching = false);
    if (!ok) {
      scaffold.showSnackBar(const SnackBar(content: Text('切换失败，请重试')));
      return;
    }
    scaffold.showSnackBar(SnackBar(content: Text('已切换到 ${t.name}')));
    await _load();
  }

  void _open(Widget page) {
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final s = _session;
    final currentTenant = s?.tenants
        .where((t) => t.tenantId == s.currentTenantId)
        .firstOrNull;
    final others =
        s?.tenants.where((t) => t.tenantId != s.currentTenantId).toList() ??
        const <MyTenant>[];
    final displayName = (s?.user.displayName?.isNotEmpty ?? false)
        ? s!.user.displayName!
        : s?.user.username ?? '';
    return Scaffold(
      appBar: AppBar(
        title: const Text('实验室管理'),
        actions: [
          TextButton(
            onPressed: () => ref.read(authControllerProvider.notifier).logout(),
            child: const Text('退出登录'),
          ),
        ],
      ),
      body: _error != null
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_error!),
                  TextButton(onPressed: _load, child: const Text('重试')),
                ],
              ),
            )
          : s == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // 用户资料卡（android 同款：头像首字符+主名一行+租户 chip）。
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          child: Text(
                            displayName.isNotEmpty
                                ? displayName.characters.first
                                : '?',
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            displayName,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        if (currentTenant != null)
                          Chip(label: Text(currentTenant.name)),
                      ],
                    ),
                  ),
                ),
                // 租户条（android 同款：平时只显「租户 x」，点整条弹切换对话框；
                // 无可切换租户时不可点）。
                if (currentTenant != null) ...[
                  const SizedBox(height: 8),
                  Card(
                    child: ListTile(
                      enabled: !_switching && others.isNotEmpty,
                      onTap: () => _showSwitchDialog(others),
                      leading: const Icon(Icons.business_outlined),
                      title: Text('租户 ${currentTenant.name}'),
                      subtitle: others.isEmpty ? null : const Text('点击切换租户'),
                      trailing: _switching
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : others.isEmpty
                          ? null
                          : const Icon(Icons.chevron_right),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Text('工作台', style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 8),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.6,
                  children: [
                    _EntryCard(
                      icon: '接',
                      title: '接样列表',
                      onTap: () => _open(const ReceiptsListPage()),
                    ),
                    _EntryCard(
                      icon: '派',
                      title: '任务分配',
                      onTap: () => _open(const TaskQueuePage()),
                    ),
                    _EntryCard(
                      icon: '审',
                      title: '报告审核',
                      onTap: () => _open(
                        const ReportPhaseQueuePage(phase: FlowStatus.review),
                      ),
                    ),
                    _EntryCard(
                      icon: '批',
                      title: '报告批准',
                      onTap: () => _open(
                        const ReportPhaseQueuePage(phase: FlowStatus.approval),
                      ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }

  void _showSwitchDialog(List<MyTenant> others) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('切换租户'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final t in others)
              TextButton(
                onPressed: () {
                  Navigator.of(dialogContext).pop();
                  _switch(t);
                },
                child: Text('切换到 ${t.name}'),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('取消'),
          ),
        ],
      ),
    );
  }
}

/// 入口卡（android 字符图标 tonal 方块同款：接/派/审/批）。
class _EntryCard extends StatelessWidget {
  const _EntryCard({required this.icon, required this.title, this.onTap});

  final String icon;
  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  icon,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSecondaryContainer,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(title, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}
