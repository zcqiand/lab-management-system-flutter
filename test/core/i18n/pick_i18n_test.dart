// pickI18n 纯函数契约钉面（refdata-i18n Task 13，镜像 react 正典 pick-i18n 回退语义）。
// 工程设施测试，不挂业务 fn ID。
import 'package:flutter_test/flutter_test.dart';
import 'package:lab_management_system_flutter/core/i18n/pick_i18n.dart';

void main() {
  const i18n = {'en': 'Concrete compressive strength', 'ja': 'コンクリート強度'};
  test('locale 键命中返回译文', () {
    expect(pickI18n('混凝土抗压强度', i18n, 'en'), 'Concrete compressive strength');
    expect(pickI18n('混凝土抗压强度', i18n, 'ja'), 'コンクリート強度');
  });
  test('缺键回退基列不跨语言', () {
    // zh-CN 不在孪生键内 → 基列；de 未灌译文 → 基列（不回退 en）
    expect(pickI18n('混凝土抗压强度', i18n, 'zh-CN'), '混凝土抗压强度');
    expect(pickI18n('混凝土抗压强度', i18n, 'de'), '混凝土抗压强度');
  });
  test('null 孪生表/未知 locale 回退基列', () {
    expect(pickI18n('基列值', null, 'en'), '基列值');
    expect(pickI18n('基列值', i18n, 'es'), '基列值');
  });
  test('空孪生表回退基列', () {
    expect(pickI18n('基列值', const {}, 'en'), '基列值');
  });
}
