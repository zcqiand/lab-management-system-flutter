import 'package:flutter_test/flutter_test.dart';

import 'package:lab_management_system_flutter/core/backend/backend_selector.dart';

import '../../fakes/in_memory_backend_prefs.dart';
import '../../fakes/in_memory_token_store.dart';

/// 登录态后端选择器单测（android BackendSelectorTest 语义镜像）：内存 prefs +
/// 内存 token 存，无平台依赖。
void main() {
  late InMemoryBackendPrefs prefs;
  late InMemoryTokenStore tokens;
  late BackendSelector selector;
  var sessionResets = 0;

  setUp(() {
    prefs = InMemoryBackendPrefs();
    tokens = InMemoryTokenStore();
    sessionResets = 0;
    selector = BackendSelector(
      prefsStore: prefs,
      tokenStore: tokens,
      isProdBuild: false,
      onSessionReset: () => sessionResets++,
    );
  });

  test('首跑未选定：selectedKey 归一默认 nextjs，baseUrl 落 dev 表，prefs 未写', () {
    // trace: selector-default
    expect(selector.selectedKey, 'nextjs');
    expect(selector.baseUrl(), 'http://localhost:5201');
    expect(prefs.map.containsKey(BackendSelector.keySelected), isFalse);
  });

  test('prod 档（isProdBuild=true）：baseUrl 落家族域名，禁 localhost', () {
    // trace: selector-prod
    final prod = BackendSelector(
      prefsStore: InMemoryBackendPrefs(),
      tokenStore: InMemoryTokenStore(),
      isProdBuild: true,
    );
    expect(prod.isProd, isTrue);
    expect(prod.baseUrl(), 'https://lab-nextjs.xiangru.uk');
    expect(prod.baseUrl().contains('localhost'), isFalse);
  });

  test('选定落 prefs：select(rails) 持久化 key + baseUrl/activeBackend 前进', () async {
    // trace: selector-persist
    await selector.select('rails');
    expect(prefs.map[BackendSelector.keySelected], 'rails');
    expect(selector.selectedKey, 'rails');
    expect(selector.baseUrl(), 'http://localhost:5206');
    expect(selector.activeBackend.key, 'rails');
  });

  test('首跑选默认 nextjs：未配置态同值也落 prefs（跨重启不回配置页），不清会话', () async {
    // trace: selector-default-persist
    // android 正典同构：未配置态（无覆盖）同 key select 落覆盖（无 token 可清）
    await tokens.save(accessToken: 'tok-1', refreshToken: 'ref-1');
    await selector.select('nextjs');
    expect(prefs.map[BackendSelector.keySelected], 'nextjs');
    expect(selector.selectedKey, 'nextjs');
    expect(selector.baseUrl(), 'http://localhost:5201');
    // changed=false：不清 token、不复位（正典 changed 才清同构）
    expect(await tokens.readAccessToken(), 'tok-1');
    expect(sessionResets, 0);
    // 已配置后同值重选：no-op 不重写不清（正典 onPick 同值 return 同构）
    prefs.map[BackendSelector.keySelected] = 'sentinel';
    await selector.select('nextjs');
    expect(prefs.map[BackendSelector.keySelected], 'sentinel');
    expect(sessionResets, 0);
  });

  test('真切换清会话 + 等值重选不清（android 正典三镜像）', () async {
    // trace: selector-switch-clears
    // 模拟已登录会话（先配置默认项——未配置态同值落 prefs）
    await tokens.save(accessToken: 'tok-1', refreshToken: 'ref-1');
    await selector.select('nextjs');
    expect(await tokens.readAccessToken(), 'tok-1');
    expect(await tokens.readRefreshToken(), 'ref-1');
    expect(sessionResets, 0);
    // 真切换：清 token 存储 + 会话复位 + prefs 落 key
    await selector.select('rails');
    expect(await tokens.readAccessToken(), isNull);
    expect(await tokens.readRefreshToken(), isNull);
    expect(sessionResets, 1);
    expect(prefs.map[BackendSelector.keySelected], 'rails');
    // 等值重选（已配置态）：不清不复位
    await tokens.save(accessToken: 'tok-2', refreshToken: 'ref-2');
    await selector.select('rails');
    expect(await tokens.readAccessToken(), 'tok-2');
    expect(sessionResets, 1);
  });

  test('注册表外 key select 抛 ArgumentError，prefs 不落脏值', () async {
    // trace: selector-unknown-key
    await expectLater(selector.select('msw'), throwsArgumentError);
    expect(prefs.map.containsKey(BackendSelector.keySelected), isFalse);
  });
}
