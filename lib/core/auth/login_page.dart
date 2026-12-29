// @entry M01.F05.I06
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../backend/known_backends.dart';
import '../i18n/language_switcher.dart';
import '../i18n/locale_controller.dart';
import '../i18n/messages.dart';
import 'providers.dart' show backendSelectionProvider, backendSelectorProvider;
import 'auth_controller.dart';
import 'auth_state.dart';

/// 密码登录页（M01.F05.I06）。submitting 禁用按钮；failed 展示文案。
/// SSO 授权码流入口已退役（2026-12-13 用户令①）：「SSO 登录」按钮、
/// initState 回跳分流分支均撤——流程代码 sso_flow.dart 及其测试保留
/// （树面废弃挂账另批），登录面只走 native 密码链。
/// 2026-12-13 用户令：「切换后端」下拉挂载（android BackendSwitcherSection
/// 同构）——busy 期禁点（并发切换保护）、等值项禁点、真切换清会话回登录。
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
  bool _backendMenuExpanded = false;

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  /// 「切换后端」下拉（android BackendSwitcherSection 同构）：入口显示当前
  /// 项 label；展开列注册表全项（label · baseUrl，当前项 ✓ 禁点）；busy 期
  /// 整段禁点（防 in-flight 登录被打断后旧 token 落新基址）；真切换经
  /// BackendSelection.select（清 token + 会话复位回登录页）。
  Widget _buildBackendSwitcher(bool busy, String locale) {
    final selectedKey = ref.watch(backendSelectionProvider);
    final isProd = ref.watch(backendSelectorProvider).isProd;
    final active = KnownBackends.entryFor(selectedKey)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextButton(
          onPressed: busy
              ? null
              : () => setState(
                  () => _backendMenuExpanded = !_backendMenuExpanded,
                ),
          child: Text(
            translate(locale, 'backend.current', {'label': active.label}),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (_backendMenuExpanded)
          ...KnownBackends.all.map((b) {
            final isCurrent = b.key == selectedKey;
            return TextButton(
              onPressed: (!busy && !isCurrent)
                  ? () async {
                      setState(() => _backendMenuExpanded = false);
                      await ref
                          .read(backendSelectionProvider.notifier)
                          .select(b.key);
                    }
                  : null,
              child: Text(
                translate(locale, 'backend.option', {
                  'label': b.label,
                  'baseUrl': b.baseUrl(isProd),
                  'check': isCurrent ? ' ✓' : '',
                }),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            );
          }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final submitting = authState is AuthSubmitting;
    final locale = ref.watch(localeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          translate(locale, 'login.title'),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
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
                  decoration: InputDecoration(
                    labelText: translate(locale, 'login.username'),
                    border: const OutlineInputBorder(),
                  ),
                  enabled: !submitting,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _password,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: translate(locale, 'login.password'),
                    border: const OutlineInputBorder(),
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
                  child: Text(
                    translate(
                      locale,
                      submitting ? 'login.submitting' : 'login.submit',
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 8),
                _buildBackendSwitcher(submitting, locale),
                const SizedBox(height: 16),
                const LanguageSwitcher(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
