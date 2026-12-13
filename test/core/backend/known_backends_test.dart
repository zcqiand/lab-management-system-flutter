import 'package:flutter_test/flutter_test.dart';

import 'package:lab_management_system_flutter/core/backend/known_backends.dart';

/// 注册表对拍（android BackendSelectorTest `registry mirrors web canon seven
/// backends` 抄值镜像）：key/label/dev 端口/prod 域名逐字对齐 android 盘面。
/// 唯一差异 = dev host（flutter dev=localhost / android 模拟器=10.0.2.2），
/// 端口与 prod 域名逐字同。
void main() {
  group('KnownBackends 注册表（android 正典逐条对拍）', () {
    test('七栈 key 序与 android KnownBackends.ALL 一致', () {
      // trace: backend-registry-keys
      expect(KnownBackends.all.map((b) => b.key).toList(), <String>[
        'nextjs',
        'aspnetcore',
        'springboot',
        'rails',
        'fastapi',
        'laravel',
        'go',
      ]);
    });

    test('dev 表：localhost + 5200 段端口照抄 android', () {
      // trace: backend-registry-dev
      final devByKeys = <String, String>{
        for (final b in KnownBackends.all) b.key: b.devUrl,
      };
      expect(devByKeys['nextjs'], 'http://localhost:5201');
      expect(devByKeys['aspnetcore'], 'http://localhost:5204');
      expect(devByKeys['springboot'], 'http://localhost:5205');
      expect(devByKeys['rails'], 'http://localhost:5206');
      expect(devByKeys['fastapi'], 'http://localhost:5207');
      expect(devByKeys['laravel'], 'http://localhost:5210');
      expect(devByKeys['go'], 'http://localhost:5211');
    });

    test('prod 表：家族域名 lab-<key>.xiangru.uk，禁 localhost', () {
      // trace: backend-registry-prod
      for (final b in KnownBackends.all) {
        expect(b.prodUrl, 'https://lab-${b.key}.xiangru.uk');
        expect(b.prodUrl.contains('localhost'), isFalse, reason: b.key);
      }
    });

    test('label 正典逐字（android BACKEND_LABELS 抄值）', () {
      // trace: backend-registry-labels
      final labels = <String, String>{
        for (final b in KnownBackends.all) b.key: b.label,
      };
      expect(labels, <String, String>{
        'nextjs': 'Next.js API',
        'aspnetcore': 'ASP.NET Core',
        'springboot': 'Spring Boot',
        'rails': 'Rails API',
        'fastapi': 'FastAPI',
        'laravel': 'Laravel',
        'go': 'Go API',
      });
    });

    test('entryFor 注册表外返 null；resolveKey 遗留脏值归一默认 nextjs', () {
      // trace: backend-registry-resolve
      expect(KnownBackends.entryFor('nope'), isNull);
      expect(KnownBackends.resolveKey(null), 'nextjs');
      expect(KnownBackends.resolveKey(''), 'nextjs');
      expect(KnownBackends.resolveKey('msw'), 'nextjs'); // msw 仓已删遗留脏值
      expect(KnownBackends.resolveKey('ktor'), 'nextjs'); // 契约缺面不入列
      expect(KnownBackends.resolveKey('django'), 'nextjs'); // 未进 deploy 链不入列
      expect(KnownBackends.resolveKey('rails'), 'rails'); // 合法 key 原样保留
    });

    test('baseUrlFor dev/prod 两档；归一默认落 nextjs 5201/家族域名', () {
      // trace: backend-registry-baseurl
      expect(KnownBackends.baseUrlFor('rails', false), 'http://localhost:5206');
      expect(
        KnownBackends.baseUrlFor('rails', true),
        'https://lab-rails.xiangru.uk',
      );
      expect(KnownBackends.baseUrlFor('msw', false), 'http://localhost:5201');
      expect(
        KnownBackends.baseUrlFor('msw', true),
        'https://lab-nextjs.xiangru.uk',
      );
    });

    test('entry.baseUrl(isProd)：dev 档端口 / prod 档域名', () {
      // trace: backend-registry-entry
      final nextjs = KnownBackends.entryFor('nextjs')!;
      expect(nextjs.baseUrl(false), 'http://localhost:5201');
      expect(nextjs.baseUrl(true), 'https://lab-nextjs.xiangru.uk');
    });
  });
}
