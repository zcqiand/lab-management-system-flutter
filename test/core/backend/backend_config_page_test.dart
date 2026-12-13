import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lab_management_system_flutter/core/auth/providers.dart';
import 'package:lab_management_system_flutter/core/backend/backend_selector.dart';
import 'package:lab_management_system_flutter/main.dart';

import '../../fakes/in_memory_backend_prefs.dart';
import '../../fakes/in_memory_token_store.dart';

/// 配置页（首跑未选定 → 注册表后端选择器，android ConfigScreen 同构）：
/// 注册表全项渲染 + 当前高亮禁点 + 保存即选定（落 prefs + needsSetup 翻 false）。
Future<ProviderContainer> _pumpConfig(
  WidgetTester tester,
  InMemoryBackendPrefs prefs,
) async {
  final container = ProviderContainer(
    overrides: [
      backendPrefsProvider.overrideWithValue(prefs),
      tokenStoreProvider.overrideWithValue(InMemoryTokenStore()),
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: const MaterialApp(home: BackendConfigPage()),
    ),
  );
  return container;
}

void main() {
  testWidgets('首跑配置页：注册表全项渲染，默认 nextjs 高亮（✓ 且禁点）', (tester) async {
    // trace: config-page-render
    final container = await _pumpConfig(tester, InMemoryBackendPrefs());
    await tester.pumpAndSettle();

    expect(find.text('配置'), findsOneWidget);
    expect(find.text('保存'), findsOneWidget);
    // 七项全渲染（label · url 形状）
    expect(find.text('Next.js API · http://localhost:5201 ✓'), findsOneWidget);
    expect(find.text('Rails API · http://localhost:5206'), findsOneWidget);
    expect(find.text('Go API · http://localhost:5211'), findsOneWidget);
    // 当前项禁点（正典同值禁点同构）
    final current = tester.widget<TextButton>(
      find.ancestor(
        of: find.text('Next.js API · http://localhost:5201 ✓'),
        matching: find.byType(TextButton),
      ),
    );
    expect(current.onPressed, isNull);
    // 首跑未选定 prefs 未写
    expect(
      container
          .read(backendPrefsProvider)
          .getString(BackendSelector.keySelected),
      isNull,
    );
  });

  testWidgets('选 rails + 保存：prefs 落 key + needsSetup 翻 false + 选中前进', (
    tester,
  ) async {
    // trace: config-page-save
    final prefs = InMemoryBackendPrefs();
    final container = await _pumpConfig(tester, prefs);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Rails API · http://localhost:5206'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(prefs.map[BackendSelector.keySelected], 'rails');
    expect(container.read(backendSelectionProvider), 'rails');
    expect(container.read(backendNeedsSetupProvider), isFalse);
    // 高亮前进：rails 带 ✓ 禁点，nextjs 摘 ✓ 可点
    expect(find.text('Rails API · http://localhost:5206 ✓'), findsOneWidget);
    expect(find.text('Next.js API · http://localhost:5201'), findsOneWidget);
  });

  testWidgets('首跑不选直接保存默认项：prefs 落 key，重启模拟不回配置页', (tester) async {
    // trace: config-page-default-save
    // 评审 Round 1 Important（2026-12-13）：默认 nextjs 行禁点→直接保存曾是
    // no-op，prefs 永不落值，重启 needsSetup 恒真=配置页死循环。行为钉死：
    // 未配置态同值保存也持久化，跨重启不再回配置页。
    final prefs = InMemoryBackendPrefs();
    final container = await _pumpConfig(tester, prefs);
    await tester.pumpAndSettle();

    // 不点任何后端项，直接保存默认（nextjs 高亮禁点）
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(prefs.map[BackendSelector.keySelected], 'nextjs');
    expect(container.read(backendSelectionProvider), 'nextjs');
    expect(container.read(backendNeedsSetupProvider), isFalse);

    // 重启模拟：同一 prefs 实例新建 provider 图（prefs 无跨实例传递，
    // SharedPreferences 生产语义=同存储重读），壳路由不得回配置页
    final fresh = ProviderContainer(
      overrides: [
        dioProvider.overrideWithValue(
          Dio(BaseOptions(baseUrl: 'http://localhost:5201')),
        ),
        tokenStoreProvider.overrideWithValue(InMemoryTokenStore()),
        backendPrefsProvider.overrideWithValue(prefs),
      ],
    );
    addTearDown(fresh.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(container: fresh, child: const LabFlutterApp()),
    );
    await tester.pumpAndSettle();
    expect(find.text('配置'), findsNothing);
    expect(find.text('登录 — Lab 管理系统 Flutter 端'), findsOneWidget);
  });
}
