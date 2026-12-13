import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/auth/auth_controller.dart';
import 'core/auth/auth_state.dart';
import 'core/auth/login_page.dart';
import 'core/auth/providers.dart';
import 'core/backend/backend_selector.dart';
import 'core/backend/known_backends.dart';
import 'core/config/app_config.dart';
import 'features/home/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppConfig.validate(); // fail-fast：域基址缺失不进 UI（suite 硬规则 §1）
  // 后端选择器 prefs 预载（API_BASE_URL dart-define 键退役，会话基址改
  // 选定项派生——main 同步装载后 override 挂进 provider 图）。
  final prefs = await SharedPreferences.getInstance();
  runApp(
    ProviderScope(
      overrides: [
        backendPrefsProvider.overrideWithValue(SharedPrefsBackendPrefs(prefs)),
      ],
      child: const LabFlutterApp(),
    ),
  );
}

class LabFlutterApp extends ConsumerWidget {
  const LabFlutterApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);
    final needsSetup = ref.watch(backendNeedsSetupProvider);
    return MaterialApp(
      title: '建筑工程实验室管理系统',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: switch (authState) {
        AuthRestoring() => const _Splash(),
        // 首跑未选定 → 配置页（android ConfigScreen 路由同构）。
        AuthAnonymous() ||
        AuthFailed() ||
        AuthSubmitting() when needsSetup => const BackendConfigPage(),
        AuthAnonymous() ||
        AuthFailed() ||
        AuthSubmitting() => const LoginPage(),
        Authed() => const HomePage(),
      },
    );
  }
}

/// 配置页（首跑未选定 → 注册表后端选择器，android ConfigScreen 同构）：
/// 注册表全项（当前高亮 ✓ 禁点）+ 保存即选定（选定落 prefs、真切换清会话
/// 语义在 BackendSelector）。默认高亮 = 归一真默认 nextjs（正典 1.C-4 同构）。
class BackendConfigPage extends ConsumerStatefulWidget {
  const BackendConfigPage({super.key});

  @override
  ConsumerState<BackendConfigPage> createState() => _BackendConfigPageState();
}

class _BackendConfigPageState extends ConsumerState<BackendConfigPage> {
  String? _picked;

  @override
  Widget build(BuildContext context) {
    final selectedKey = ref.watch(backendSelectionProvider);
    final isProd = ref.watch(backendSelectorProvider).isProd;
    final picked = _picked ?? selectedKey;
    return Scaffold(
      appBar: AppBar(title: const Text('配置')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: SizedBox(
            width: 480,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('选择后端', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                ...KnownBackends.all.map((b) {
                  final isCurrent = b.key == picked;
                  return TextButton(
                    onPressed: isCurrent
                        ? null
                        : () => setState(() => _picked = b.key),
                    child: Text(
                      '${b.label} · ${b.baseUrl(isProd)}${isCurrent ? ' ✓' : ''}',
                    ),
                  );
                }),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () async {
                    await ref
                        .read(backendSelectionProvider.notifier)
                        .select(picked);
                    ref
                        .read(backendNeedsSetupProvider.notifier)
                        .confirmConfigured();
                  },
                  child: const Text('保存'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Splash extends StatelessWidget {
  const _Splash();

  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: CircularProgressIndicator()));
}
