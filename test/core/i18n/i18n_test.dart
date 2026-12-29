import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:lab_management_system_flutter/core/i18n/locale_store.dart';
import 'package:lab_management_system_flutter/core/i18n/messages.dart';

void main() {
  test('六语目录与原生语言名对齐', () {
    expect(kLocales, ['zh-CN', 'zh-TW', 'en', 'ja', 'de', 'es']);
    expect(kDefaultLocale, 'zh-CN');
    expect(kLanguageNames.keys.toSet(), kLocales.toSet());
    expect(kLanguageNames['zh-CN'], '简体中文');
    expect(kLanguageNames['zh-TW'], '繁體中文');
    expect(kLanguageNames['ja'], '日本語');
    expect(kLanguageNames['de'], 'Deutsch');
    expect(kLanguageNames['es'], 'Español');
  });

  test('isLocale 只认目录内 code', () {
    for (final code in kLocales) {
      expect(isLocale(code), isTrue);
    }
    expect(isLocale(null), isFalse);
    expect(isLocale(''), isFalse);
    expect(isLocale('fr'), isFalse);
    expect(isLocale('zh-cn'), isFalse);
  });

  test('六语 login.title 两两不同且非空', () {
    final titles = kLocales.map((c) => translate(c, 'login.title')).toSet();
    expect(titles.length, 6);
    expect(titles.any((t) => t.isEmpty), isFalse);
  });

  test('占位符替换 + 缺失 key 回退 key', () {
    expect(
      translate('zh-CN', 'backend.current', {'label': 'Next.js API'}),
      '切换后端：Next.js API ▾',
    );
    expect(
      translate('en', 'backend.current', {'label': 'Next.js API'}),
      contains('Next.js API'),
    );
    expect(translate('en', 'missing.key'), 'missing.key');
  });

  test('SharedPrefsLocaleStore 读写走 lab.locale 键', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({LocaleStore.key: 'en'});
    final prefs = await SharedPreferences.getInstance();
    final store = SharedPrefsLocaleStore(prefs);
    expect(await store.read(), 'en');
    await store.write('de');
    expect(prefs.getString(LocaleStore.key), 'de');
  });
}
