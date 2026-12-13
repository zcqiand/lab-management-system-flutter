import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:lab_management_system_flutter/core/auth/providers.dart';
import 'package:lab_management_system_flutter/core/backend/backend_selector.dart';
import 'package:lab_management_system_flutter/main.dart';

import 'fakes/in_memory_backend_prefs.dart';
import 'fakes/in_memory_token_store.dart';

void main() {
  testWidgets('App 壳可构建（首跑未选定 → 配置页，android ConfigScreen 路由同构）', (
    tester,
  ) async {
    // trace: app-shell-firstrun-config
    // 裸 adapter 兜底防真实网络：壳用例零请求（restore 空存储→anonymous +
    // prefs 无选定→配置页；受保护请求的拦截器接线归业务用例，R8①）。
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5201'));
    DioAdapter(dio: dio, matcher: const UrlRequestMatcher());
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dioProvider.overrideWithValue(dio),
          tokenStoreProvider.overrideWithValue(InMemoryTokenStore()),
          backendPrefsProvider.overrideWithValue(InMemoryBackendPrefs()),
        ],
        child: const LabFlutterApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('配置'), findsOneWidget);
    expect(find.text('保存'), findsOneWidget);
  });

  testWidgets('App 壳可构建（已选定 → LoginPage，anon + prefs 有 key）', (tester) async {
    // trace: app-shell-login
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5201'));
    DioAdapter(dio: dio, matcher: const UrlRequestMatcher());
    final prefs = InMemoryBackendPrefs();
    await prefs.setString(BackendSelector.keySelected, 'rails');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dioProvider.overrideWithValue(dio),
          tokenStoreProvider.overrideWithValue(InMemoryTokenStore()),
          backendPrefsProvider.overrideWithValue(prefs),
        ],
        child: const LabFlutterApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('登录 — Lab 管理系统 Flutter 端'), findsOneWidget);
  });
}
