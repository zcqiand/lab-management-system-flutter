/// 家族后端注册表（android core/KnownBackends.kt 同构，正典 react
/// backend-config.ts KNOWN_BACKENDS 镜像）：七栈全契约管理面。
/// 入列判据同正典：CT TARGETS 注册的全契约管理后端 + prod 域名探活通过；
/// 不入列（挂账）：ktor（契约端点 404）、django（骨架未进 deploy 链）、
/// rules（非整站后端）、print（独立渲染器）。
///
/// 与 android 正典唯一差异：dev 表 host 用 `localhost`（flutter dev 面是
/// web/桌面直连宿主；android 模拟器宿主回环是 10.0.2.2）——端口与 prod
/// 域名逐字照抄 android 盘面。dev 端口 SSOT = multi-repo-family.md §6 5200 段。
/// prod 判定由调用方传（selector 用 kReleaseMode，对应 android BUILD_TYPE）。
library;

/// 注册表条目（key/label/devUrl/prodUrl；正典 react BackendEntry 同构）。
class KnownBackend {
  const KnownBackend({
    required this.key,
    required this.label,
    required this.devUrl,
    required this.prodUrl,
  });

  final String key;
  final String label;
  final String devUrl;
  final String prodUrl;

  /// prod 构建走域名表，dev 走 localhost 表（正典 knownBackendsFor 纯函数同构）。
  String baseUrl(bool isProd) => isProd ? prodUrl : devUrl;
}

class KnownBackends {
  KnownBackends._();

  /// 真默认后端（正典 DEFAULT_BACKEND_KEY = nextjs）：无效/遗留 key 一律归一到它。
  static const String defaultKey = 'nextjs';

  /// 注册表（顺序 = android KnownBackends.ALL 序；key/label/dev 端口/prod 域名逐字）。
  static const List<KnownBackend> all = [
    KnownBackend(
      key: 'nextjs',
      label: 'Next.js API',
      devUrl: 'http://localhost:5201',
      prodUrl: 'https://lab-nextjs.xiangru.uk',
    ),
    KnownBackend(
      key: 'aspnetcore',
      label: 'ASP.NET Core',
      devUrl: 'http://localhost:5204',
      prodUrl: 'https://lab-aspnetcore.xiangru.uk',
    ),
    KnownBackend(
      key: 'springboot',
      label: 'Spring Boot',
      devUrl: 'http://localhost:5205',
      prodUrl: 'https://lab-springboot.xiangru.uk',
    ),
    KnownBackend(
      key: 'rails',
      label: 'Rails API',
      devUrl: 'http://localhost:5206',
      prodUrl: 'https://lab-rails.xiangru.uk',
    ),
    KnownBackend(
      key: 'fastapi',
      label: 'FastAPI',
      devUrl: 'http://localhost:5207',
      prodUrl: 'https://lab-fastapi.xiangru.uk',
    ),
    KnownBackend(
      key: 'laravel',
      label: 'Laravel',
      devUrl: 'http://localhost:5210',
      prodUrl: 'https://lab-laravel.xiangru.uk',
    ),
    KnownBackend(
      key: 'go',
      label: 'Go API',
      devUrl: 'http://localhost:5211',
      prodUrl: 'https://lab-go.xiangru.uk',
    ),
  ];

  /// 注册表外 key 返回 null（调用方 fail-fast，防脏值静默失效）。
  static KnownBackend? entryFor(String key) {
    for (final b in all) {
      if (b.key == key) return b;
    }
    return null;
  }

  /// 选中 key 归一（正典 readOverride 过滤语义同构）：无覆盖/非法/遗留 key
  /// 一律归一真默认 nextjs。
  static String resolveKey(String? raw) {
    if (raw == null) return defaultKey;
    return entryFor(raw)?.key ?? defaultKey;
  }

  static String baseUrlFor(String key, bool isProd) =>
      entryFor(resolveKey(key))!.baseUrl(isProd);
}
