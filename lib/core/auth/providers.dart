import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lab_management_system_flutter/core/backend/backend_selector.dart';
import 'package:lab_management_system_flutter/core/backend/known_backends.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart';

import '../api/api_client.dart';
import '../api/auth_interceptor.dart';
import '../api/session_guard.dart';
import 'auth_controller.dart';
import 'secure_token_store.dart';
import 'sso_flow.dart';
import 'sso_redirect.dart';
import 'sso_state_store.dart';
import 'token_store.dart';

/// provider 图：测试经 ProviderScope(overrides:[...]) 整体替换
/// （dioProvider/tokenStoreProvider/backendPrefsProvider 必 override）。

final sessionGuardProvider = Provider<SessionGuard>((ref) => SessionGuard());

final tokenStoreProvider = Provider<TokenStore>((ref) => SecureTokenStore());

// —— 登录态后端选择器 provider 面（android BackendSelector 装配同构）——

/// 选定 key 存储挂载点：main() 预载 SharedPreferences 实例后
/// overrideWithValue（fail-fast：未挂载即读抛 StateError，禁静默兜底，
/// suite 硬规则 §1）。
final backendPrefsProvider = Provider<BackendPrefs>((ref) {
  throw StateError(
    'backendPrefsProvider 未挂载：main() 须预载 SharedPreferences 后 overrideWithValue',
  );
});

final backendSelectorProvider = Provider<BackendSelector>((ref) {
  return BackendSelector(
    prefsStore: ref.watch(backendPrefsProvider),
    tokenStore: ref.watch(tokenStoreProvider),
    isProdBuild: kReleaseMode,
    onSessionReset: () =>
        ref.read(authControllerProvider.notifier).sessionExpired(),
  );
});

/// 选定 key 响应式面：selector.selectedKey 是普通 getter 非 riverpod state
/// （android loginBackendKey 展示态同构）——切换经此 state 前进，驱动
/// 会话基址（dioProvider）与下拉高亮重建。build 直读 prefs（不 watch
/// backendSelectorProvider：selector 的真切换回调会惰性读 AuthController，
/// 经 dio 链绕回本 provider 即成环，riverpod CircularDependencyError）。
class BackendSelection extends Notifier<String> {
  @override
  String build() => KnownBackends.resolveKey(
    ref.watch(backendPrefsProvider).getString(BackendSelector.keySelected),
  );

  Future<void> select(String key) async {
    await ref.read(backendSelectorProvider).select(key);
    state = KnownBackends.resolveKey(
      ref.read(backendPrefsProvider).getString(BackendSelector.keySelected),
    );
  }
}

final backendSelectionProvider = NotifierProvider<BackendSelection, String>(
  BackendSelection.new,
);

/// 会话基址（dioProvider 唯一来源）：API_BASE_URL dart-define 键已退役
/// （2026-12-13 登录页后端选择器批），改由选定项派生——prod 构建落家族
/// 域名表（kReleaseMode，与 selector.isProdBuild 同源常量），dev 落 localhost
/// 表。直用 kReleaseMode 常量不 watch selector：selector 真切换回调惰性读
/// AuthController，经 dio 链绕回本 provider 即成环（riverpod
/// CircularDependencyError，config 页保存路径实测）。
final backendBaseUrlProvider = Provider<String>(
  (ref) => KnownBackends.baseUrlFor(
    ref.watch(backendSelectionProvider),
    kReleaseMode,
  ),
);

/// 首跑未选定（prefs 无存储值）→ 配置页路由（android ConfigScreen 同构）。
class BackendNeedsSetup extends Notifier<bool> {
  @override
  bool build() =>
      ref.watch(backendPrefsProvider).getString(BackendSelector.keySelected) ==
      null;

  /// 配置页保存收尾：选定已落 prefs，翻路由进登录页。
  void confirmConfigured() => state = false;
}

final backendNeedsSetupProvider = NotifierProvider<BackendNeedsSetup, bool>(
  BackendNeedsSetup.new,
);

// —— 会话 dio（基址=后端选择器选定项派生）——

final dioProvider = Provider<Dio>((ref) {
  return buildDio(
    baseUrl: ref.watch(backendBaseUrlProvider),
    interceptor: AuthInterceptor(
      readAccessToken: ref.watch(tokenStoreProvider).readAccessToken,
      guard: ref.watch(sessionGuardProvider),
    ),
  );
});

final authApiProvider = Provider<AuthApi>(
  (ref) => AuthApi(ref.watch(dioProvider), standardSerializers),
);

final ssoStateStoreProvider = Provider<SsoStateStore>(
  (ref) => SecureSsoStateStore(),
);

/// SSO 授权码流（REQ-2026-015）：换发收口直采 AuthController（token 对落
/// store + Authed），跳转 web=location.assign（测试 VM 自动落 stub）。
final ssoFlowProvider = Provider<SsoFlow>((ref) {
  return SsoFlow(
    api: ref.watch(authApiProvider),
    stateStore: ref.watch(ssoStateStoreProvider),
    onAdopt: (body) =>
        ref.read(authControllerProvider.notifier).adoptSsoLogin(body),
    navigate: redirectTo,
  );
});
