// @entry M01.F05.I06
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth_controller.dart';
import 'auth_state.dart';

/// 密码登录页（M01.F05.I06）。submitting 禁用按钮；failed 展示文案。
/// SSO 授权码流入口已退役（2026-12-13 用户令①）：「SSO 登录」按钮、
/// initState 回跳分流分支均撤——流程代码 sso_flow.dart 及其测试保留
/// （树面废弃挂账另批），登录面只走 native 密码链。
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key, this.initialUri});

  /// 保留构造兼容（sso_flow_test 注入假回跳 URL 用）；入口退役后页内
  /// 不再消费，仅为树面废弃批过渡。
  final Uri? initialUri;

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _username = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final submitting = authState is AuthSubmitting;

    return Scaffold(
      appBar: AppBar(title: const Text('登录 — Lab 管理系统 Flutter 端')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: SizedBox(
            width: 320,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (authState is AuthFailed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      authState.message,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                TextField(
                  controller: _username,
                  decoration: const InputDecoration(
                    labelText: '用户名',
                    border: OutlineInputBorder(),
                  ),
                  enabled: !submitting,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _password,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: '密码',
                    border: OutlineInputBorder(),
                  ),
                  enabled: !submitting,
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: submitting
                      ? null
                      : () => ref
                            .read(authControllerProvider.notifier)
                            .login(_username.text.trim(), _password.text),
                  child: Text(submitting ? '登录中…' : '登录'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
