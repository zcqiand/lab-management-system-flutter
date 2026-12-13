/// 应用运行配置：域基址经 `--dart-define` 注入，缺一即 fail-fast（suite 硬规则 §1）。
///
/// 会话基址**不吃 dart-define**（`API_BASE_URL` 键 2026-12-13 退役）：改由
/// 登录页/配置页后端选择器落 prefs 派生（lib/core/backend/，android
/// BackendSelector 同构）。
/// `String.fromEnvironment` 在缺失时返回**空串**——不能当默认值用；
/// 这里显式断言拦截，启动即崩并给出修复提示。
class AppConfig {
  AppConfig._();

  /// rules 域独立基址（report-names/参数字典/技术要求三 client）：
  /// rules 域 2026-11-24 起浏览器直连 5214（nextjs 同名路由物理删除）。
  /// 与会话后端选择正交：域键固定 5214，不随后端选择切换。
  static const String rulesBaseUrl = String.fromEnvironment(
    'RULES_API_BASE_URL',
  );

  /// print 域独立基址（PDF 渲染 print 服务 5215，独立渲染器不入会话后端）。
  /// 与会话后端选择正交：域键固定 5215，不随后端选择切换。
  static const String printBaseUrl = String.fromEnvironment(
    'PRINT_API_BASE_URL',
  );

  /// SSO OAuth client_id（REQ-2026-015）：saas IdP 侧 oauth_client 注册值
  /// （家族接线 clientId=`lab-management`）。点按时 fail-fast（swift AC-3
  /// 同款 UX——缺失报配置缺失不发 authorize，不破坏既有 dev 启动；
  /// String.fromEnvironment 缺失返空串，与「显式设空」不可区分，故取点按拦截）。
  static const String saasClientId = String.fromEnvironment('SAAS_CLIENT_ID');

  /// 启动校验入口：main() 第一行调用。
  static void validate() {
    validateRulesBaseUrl(rulesBaseUrl);
    validatePrintBaseUrl(printBaseUrl);
  }

  /// 纯函数化便于测试（不依赖编译期常量，任何环境下行为确定）。
  static void validateRulesBaseUrl(String url) {
    if (url.isEmpty) {
      throw StateError(
        'RULES_API_BASE_URL 未注入：用 --dart-define=RULES_API_BASE_URL=<url> 传入。'
        '取值表见 docs/conventions/flutter-app.md'
        '（web: http://localhost:5214；Android 模拟器: http://10.0.2.2:5214）',
      );
    }
  }

  static void validatePrintBaseUrl(String url) {
    if (url.isEmpty) {
      throw StateError(
        'PRINT_API_BASE_URL 未注入：用 --dart-define=PRINT_API_BASE_URL=<url> 传入。'
        '取值表见 docs/conventions/flutter-app.md'
        '（web: http://localhost:5215；Android 模拟器: http://10.0.2.2:5215）',
      );
    }
  }
}
