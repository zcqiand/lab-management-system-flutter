import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'locale_store.dart';
import 'messages.dart';

/// 启动时装载的初始 locale（main() 读存储后 override；测试直接 override）。
final initialLocaleProvider = Provider<String>((ref) => kDefaultLocale);

/// locale 存储挂载点：main() 预载 SharedPreferences 后 overrideWithValue；
/// 未挂载即读抛（fail-fast，suite 硬规则 §1）。
final localeStoreProvider = Provider<LocaleStore>((ref) {
  throw StateError(
    'localeStoreProvider 未挂载：main() 须预载 SharedPreferences 后 overrideWithValue',
  );
});

class LocaleController extends Notifier<String> {
  @override
  String build() => ref.watch(initialLocaleProvider);

  Future<void> setLocale(String locale) async {
    if (!isLocale(locale)) return;
    state = locale;
    await ref.read(localeStoreProvider).write(locale);
  }
}

final localeProvider = NotifierProvider<LocaleController, String>(
  LocaleController.new,
);
