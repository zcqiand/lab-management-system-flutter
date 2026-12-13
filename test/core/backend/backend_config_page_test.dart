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
}
