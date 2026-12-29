import 'package:shared_preferences/shared_preferences.dart';

/// locale 选择持久化缝（测试绑内存 fake；生产绑 SharedPreferences，
/// Web=localStorage 级，Android=XML prefs 级）。
abstract class LocaleStore {
  static const String key = 'lab.locale';

  Future<String?> read();

  Future<void> write(String locale);
}

/// 生产实现：单键落 SharedPreferences。
class SharedPrefsLocaleStore implements LocaleStore {
  SharedPrefsLocaleStore(SharedPreferences prefs) : _prefs = prefs;

  final SharedPreferences _prefs;

  @override
  Future<String?> read() async => _prefs.getString(LocaleStore.key);

  @override
  Future<void> write(String locale) async {
    await _prefs.setString(LocaleStore.key, locale);
  }
}
