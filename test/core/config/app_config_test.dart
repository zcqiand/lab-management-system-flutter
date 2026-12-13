import 'package:flutter_test/flutter_test.dart';

import 'package:lab_management_system_flutter/core/config/app_config.dart';

/// AppConfig fail-fast 校验（suite 硬规则 §1：env 缺失禁默认值兜底）。
/// dart-define 是编译期常量，测试无法注入——校验逻辑纯函数化
/// （validateRulesBaseUrl/validatePrintBaseUrl），对任意环境下行为确定。
/// 会话基址不吃 dart-define（API_BASE_URL 键 2026-12-13 退役，改后端
/// 选择器落 prefs 派生），无对应 validator。
void main() {
  group('AppConfig validate', () {
    test('缺 RULES_API_BASE_URL → validateRulesBaseUrl throw', () {
      // trace: rules-base
      expect(() => AppConfig.validateRulesBaseUrl(''), throwsStateError);
    });

    test('缺 PRINT_API_BASE_URL → validatePrintBaseUrl throw', () {
      // trace: print-base
      expect(() => AppConfig.validatePrintBaseUrl(''), throwsStateError);
    });

    test('非空 URL 两 validator 均不 throw', () {
      // trace: base-ok
      expect(
        () => AppConfig.validateRulesBaseUrl('http://localhost:5214'),
        returnsNormally,
      );
      expect(
        () => AppConfig.validatePrintBaseUrl('http://localhost:5215'),
        returnsNormally,
      );
    });
  });
}
