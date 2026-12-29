// 界面文案目录（六语：zh-CN / zh-TW / en / ja / de / es）。
//
// 2026-12-26 多语言镜像波（方案 A：只翻译 UI chrome，测试/演示数据保持中文）。
// 默认 zh-CN，保持既有测试断言与选择器不变；键集合由 i18n 测试钉住。

const List<String> kLocales = ['zh-CN', 'zh-TW', 'en', 'ja', 'de', 'es'];

const String kDefaultLocale = 'zh-CN';

const Map<String, String> kLanguageNames = {
  'zh-CN': '简体中文',
  'zh-TW': '繁體中文',
  'en': 'English',
  'ja': '日本語',
  'de': 'Deutsch',
  'es': 'Español',
};

const Map<String, Map<String, String>> _messages = {
  'zh-CN': {
    'language.switch': '界面语言',
    'app.title': '建筑工程实验室管理系统',
    'login.title': '登录 — Lab 管理系统 Flutter 端',
    'login.username': '用户名',
    'login.password': '密码',
    'login.submit': '登录',
    'login.submitting': '登录中…',
    'backend.switch': '切换后端',
    'backend.current': '切换后端：{label} ▾',
    'backend.option': '{label} · {baseUrl}{check}',
    'config.title': '配置',
    'config.pickBackend': '选择后端',
    'config.save': '保存',
  },
  'zh-TW': {
    'language.switch': '介面語言',
    'app.title': '建築工程實驗室管理系統',
    'login.title': '登入 — Lab 管理系統 Flutter 端',
    'login.username': '使用者名稱',
    'login.password': '密碼',
    'login.submit': '登入',
    'login.submitting': '登入中…',
    'backend.switch': '切換後端',
    'backend.current': '切換後端：{label} ▾',
    'backend.option': '{label} · {baseUrl}{check}',
    'config.title': '設定',
    'config.pickBackend': '選擇後端',
    'config.save': '儲存',
  },
  'en': {
    'language.switch': 'Language',
    'app.title': 'Construction Lab Management System',
    'login.title': 'Sign in — Lab Management System (Flutter)',
    'login.username': 'Username',
    'login.password': 'Password',
    'login.submit': 'Sign in',
    'login.submitting': 'Signing in…',
    'backend.switch': 'Switch backend',
    'backend.current': 'Switch backend: {label} ▾',
    'backend.option': '{label} · {baseUrl}{check}',
    'config.title': 'Configuration',
    'config.pickBackend': 'Choose backend',
    'config.save': 'Save',
  },
  'ja': {
    'language.switch': '表示言語',
    'app.title': '建築工学実験室管理システム',
    'login.title': 'ログイン — Lab 管理システム Flutter 版',
    'login.username': 'ユーザー名',
    'login.password': 'パスワード',
    'login.submit': 'ログイン',
    'login.submitting': 'ログイン中…',
    'backend.switch': 'バックエンドを切り替え',
    'backend.current': 'バックエンドを切り替え：{label} ▾',
    'backend.option': '{label} · {baseUrl}{check}',
    'config.title': '設定',
    'config.pickBackend': 'バックエンドを選択',
    'config.save': '保存',
  },
  'de': {
    'language.switch': 'Sprache',
    'app.title': 'Bauingenieur-Laborverwaltungssystem',
    'login.title': 'Anmelden — Lab-Managementsystem (Flutter)',
    'login.username': 'Benutzername',
    'login.password': 'Passwort',
    'login.submit': 'Anmelden',
    'login.submitting': 'Anmeldung läuft…',
    'backend.switch': 'Backend wechseln',
    'backend.current': 'Backend wechseln: {label} ▾',
    'backend.option': '{label} · {baseUrl}{check}',
    'config.title': 'Konfiguration',
    'config.pickBackend': 'Backend auswählen',
    'config.save': 'Speichern',
  },
  'es': {
    'language.switch': 'Idioma',
    'app.title': 'Sistema de gestión de laboratorio de ingeniería civil',
    'login.title':
        'Iniciar sesión — Sistema de gestión de laboratorio (Flutter)',
    'login.username': 'Usuario',
    'login.password': 'Contraseña',
    'login.submit': 'Iniciar sesión',
    'login.submitting': 'Iniciando sesión…',
    'backend.switch': 'Cambiar backend',
    'backend.current': 'Cambiar backend: {label} ▾',
    'backend.option': '{label} · {baseUrl}{check}',
    'config.title': 'Configuración',
    'config.pickBackend': 'Seleccionar backend',
    'config.save': 'Guardar',
  },
};

bool isLocale(String? value) => value != null && kLocales.contains(value);

/// 取 key 对应文案；未知语言回退 zh-CN，未知 key 回退 key 本身。
String translate(String locale, String key, [Map<String, String>? params]) {
  final table = _messages[locale] ?? _messages[kDefaultLocale]!;
  var text = table[key] ?? _messages[kDefaultLocale]![key] ?? key;
  if (params != null) {
    for (final entry in params.entries) {
      text = text.replaceAll('{${entry.key}}', entry.value);
    }
  }
  return text;
}
