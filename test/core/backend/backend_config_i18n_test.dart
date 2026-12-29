import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lab_management_system_flutter/core/auth/providers.dart';
import 'package:lab_management_system_flutter/core/i18n/locale_controller.dart';
import 'package:lab_management_system_flutter/main.dart';

import '../../fakes/in_memory_backend_prefs.dart';
import '../../fakes/in_memory_locale_store.dart';
import '../../fakes/in_memory_token_store.dart';

void main() {
  testWidgets('配置页六语切换英文：标题/说明/保存重译', (tester) async {
    final container = ProviderContainer(
      overrides: [
        backendPrefsProvider.overrideWithValue(InMemoryBackendPrefs()),
        tokenStoreProvider.overrideWithValue(InMemoryTokenStore()),
        localeStoreProvider.overrideWithValue(InMemoryLocaleStore()),
        initialLocaleProvider.overrideWithValue('en'),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: BackendConfigPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Configuration'), findsOneWidget);
    expect(find.text('Choose backend'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
