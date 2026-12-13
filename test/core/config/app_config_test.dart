import 'package:flutter_test/flutter_test.dart';

import 'package:lab_management_system_flutter/core/config/app_config.dart';

/// AppConfig fail-fast 校验（suite 硬规则 §1：env 缺失禁默认值兜底）。
/// dart-define 是编译期常量，测试无法注入——校验逻辑纯函数化
/// （validateBaseUrl/validateRulesBaseUrl/validatePrintBaseUrl），
/// 对任意环境下行为确定（app_config.dart 头注同款理由）。
void main() {
  group('AppConfig validate', () {
    test('缺 API_BASE_URL → validateBaseUrl throw', () {
      // trace: base
      expect(() => AppConfig.validateBaseUrl(''), throwsStateError);
    });

    test('缺 RULES_API_BASE_URL → validateRulesBaseUrl throw', () {
      // trace: rules-base
      expect(() => AppConfig.validateRulesBaseUrl(''), throwsStateError);
    });

    test('缺 PRINT_API_BASE_URL → validatePrintBaseUrl throw', () {
      // trace: print-base
      expect(() => AppConfig.validatePrintBaseUrl(''), throwsStateError);
    });

    test('非空 URL 三 validator 均不 throw', () {
      // trace: base-ok
      expect(
        () => AppConfig.validateBaseUrl('http://localhost:5201'),
        returnsNormally,
      );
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
