import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:lab_management_system_flutter/core/api/session_guard.dart';
import 'package:lab_management_system_flutter/core/auth/login_page.dart';
import 'package:lab_management_system_flutter/core/auth/providers.dart';
import 'package:lab_management_system_flutter/core/i18n/locale_controller.dart';
import 'package:lab_management_system_flutter/core/i18n/locale_store.dart';
import 'package:lab_management_system_flutter/core/i18n/messages.dart';

import '../../fakes/in_memory_backend_prefs.dart';
import '../../fakes/in_memory_locale_store.dart';
import '../../fakes/in_memory_token_store.dart';

Future<void> _pumpLogin(
  WidgetTester tester, {
  String initial = kDefaultLocale,
  InMemoryLocaleStore? store,
  List<Override> extra = const [],
}) async {
  final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5201'));
  DioAdapter(dio: dio, matcher: const UrlRequestMatcher());
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        dioProvider.overrideWithValue(dio),
        tokenStoreProvider.overrideWithValue(InMemoryTokenStore()),
        sessionGuardProvider.overrideWithValue(SessionGuard()),
        backendPrefsProvider.overrideWithValue(InMemoryBackendPrefs()),
        localeStoreProvider.overrideWithValue(store ?? InMemoryLocaleStore()),
        initialLocaleProvider.overrideWithValue(initial),
        ...extra,
      ],
      child: const MaterialApp(home: LoginPage()),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _pickLanguage(WidgetTester tester, String name) async {
  await tester.tap(find.byKey(const Key('language-switcher')));
  await tester.pumpAndSettle();
  await tester.tap(find.text(name).last);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('默认 zh-CN：标题/字段/按钮/后端切换器中文', (tester) async {
    await _pumpLogin(tester);
    expect(find.text('登录 — Lab 管理系统 Flutter 端'), findsOneWidget);
    expect(find.widgetWithText(TextField, '用户名'), findsOneWidget);
    expect(find.widgetWithText(TextField, '密码'), findsOneWidget);
    expect(find.text('登录'), findsOneWidget);
    expect(find.text('切换后端：Next.js API ▾'), findsOneWidget);
  });

  testWidgets('切 English：界面重译 + locale 持久化', (tester) async {
    final store = InMemoryLocaleStore();
    await _pumpLogin(tester, store: store);
    await _pickLanguage(tester, 'English');

    expect(find.text(translate('en', 'login.title')), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Username'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Switch backend: Next.js API ▾'), findsOneWidget);
    expect(store.map[LocaleStore.key], 'en');
    expect(tester.takeException(), isNull);
  });

  testWidgets('六语逐一切换：按钮均重译且无布局溢出异常', (tester) async {
    final store = InMemoryLocaleStore();
    await _pumpLogin(tester, store: store);
    for (final code in kLocales) {
      await _pickLanguage(tester, kLanguageNames[code]!);
      expect(find.text(translate(code, 'login.submit')), findsOneWidget);
      expect(store.map[LocaleStore.key], code);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('已持久化 locale 初始化即生效（ja）', (tester) async {
    await _pumpLogin(tester, initial: 'ja');
    expect(find.text(translate('ja', 'login.title')), findsOneWidget);
    expect(find.text('ログイン'), findsOneWidget);
  });
}
