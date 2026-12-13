import 'package:flutter/foundation.dart' show kReleaseMode;

import 'package:shared_preferences/shared_preferences.dart';

import '../auth/token_store.dart';
import 'known_backends.dart';

/// 选定后端 key 的非机密配置存储缝（android PreferencesStore 同构）：
/// 生产绑 SharedPreferences（main() 预载实例后 override 挂载），测试绑
/// 内存 fake——mock-friendly 铁律的存储面落地。
abstract class BackendPrefs {
  String? getString(String key);
  Future<void> setString(String key, String value);
}

/// 生产实现：SharedPreferences（Web=localStorage 级，Android=XML prefs 级）。
class SharedPrefsBackendPrefs implements BackendPrefs {
  SharedPrefsBackendPrefs(SharedPreferences prefs) : _prefs = prefs;

  final SharedPreferences _prefs;

  @override
  String? getString(String key) => _prefs.getString(key);

  @override
  Future<void> setString(String key, String value) =>
      _prefs.setString(key, value);
}

/// 登录态后端选择器（android BackendSelector 同构，语义对齐正典 react
/// backend-config.ts + BackendSwitcher）：
/// - 选中 key 持久化 BackendPrefs（`backend.selected`），读取走
///   KnownBackends.resolveKey 归一（无覆盖/遗留脏值 → 真默认 nextjs）；
/// - 生效 baseUrl 由 provider 面从选定项派生（dioProvider 每次（重）构建取
///   baseUrl——正典 getApiBaseUrl 每调解析同构）；
/// - 真切换（key 变化）清 token 存储并回调会话复位（跨后端 token 不通用、
///   换验签方，正典 clearPersistedSession 语义）；同值重选不清（正典 onPick
///   同值 return 同构）。
class BackendSelector {
  BackendSelector({
    required BackendPrefs prefsStore,
    required TokenStore tokenStore,
    this.isProdBuild = kReleaseMode,
    this.onSessionReset,
  }) : _prefs = prefsStore,
       _tokens = tokenStore;

  final BackendPrefs _prefs;
  final TokenStore _tokens;

  /// prod 构建判定（android BUILD_TYPE == 'release' 的 flutter 对应物）：
  /// prod 档落家族域名表，dev 档落 localhost 表。
  final bool isProdBuild;

  /// 真切换收尾回调（清 token 后触发）：接线 AuthController.sessionExpired
  /// ——会话复位回登录页。
  final void Function()? onSessionReset;

  /// 选中 key 存储键（android BackendSelector.KEY_SELECTED 同名）。
  static const String keySelected = 'backend.selected';

  /// 当前选中后端 key（持久值经注册表归一，永不返回注册表外 key）。
  String get selectedKey =>
      KnownBackends.resolveKey(_prefs.getString(keySelected));

  KnownBackend get activeBackend => KnownBackends.entryFor(selectedKey)!;

  /// 当前生效 baseUrl（prod 构建落家族域名表，dev 落 localhost 表）。
  String baseUrl() => KnownBackends.baseUrlFor(selectedKey, isProdBuild);

  /// prod 构建档（UI 展示域名表用）。
  bool get isProd => isProdBuild;

  /// 选定后端：key 变化 → 落覆盖 + 清 token 存储 + 会话复位；未配置态
  /// （prefs 无存储值，首跑/重配）同 key 也落覆盖（正典 select 同构——否则
  /// 选默认项保存永不持久化，重启回配置页死循环）；已配置态同值 → no-op
  /// 不清（正典 onPick 同值 return 同构）。注册表外 key 直接抛（正典
  /// setBackendOverride throw 同构，防脏值静默失效）。
  Future<void> select(String key) async {
    final entry = KnownBackends.entryFor(key);
    if (entry == null) {
      throw ArgumentError('unknown backend mode: $key');
    }
    final raw = _prefs.getString(keySelected);
    final configured = raw != null;
    final changed = key != KnownBackends.resolveKey(raw);
    if (!changed && configured) {
      return;
    }
    await _prefs.setString(keySelected, key);
    if (changed) {
      // 真切换收尾：清 token 存储 + 会话复位回登录（跨后端 token 不通用）。
      await _tokens.clear();
      onSessionReset?.call();
    }
  }
}
