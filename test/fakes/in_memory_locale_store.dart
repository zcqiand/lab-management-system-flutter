import 'package:lab_management_system_flutter/core/i18n/locale_store.dart';

/// 测试专用内存 fake：LocaleStore 契约的确定性实现（键名语义同生产）。
class InMemoryLocaleStore implements LocaleStore {
  final Map<String, String> map = <String, String>{};

  @override
  Future<String?> read() async => map[LocaleStore.key];

  @override
  Future<void> write(String locale) async {
    map[LocaleStore.key] = locale;
  }
}
