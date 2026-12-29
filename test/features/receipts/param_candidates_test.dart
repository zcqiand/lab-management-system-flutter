import 'package:flutter_test/flutter_test.dart';

import 'package:lab_management_system_flutter/generated/rules_api/lab_rules_generated.dart'
    hide standardSerializers;
import 'package:lab_management_system_flutter/features/receipts/param_candidates.dart';

/// 纯函数引擎夹具（不碰 API）：标准/参数最小构造。
InspectionStandard std(String code, String name, {int sortOrder = 1}) =>
    InspectionStandard(
      (b) => b
        ..code = code
        ..name = name
        ..status = InspectionStandardStatus.active
        ..sortOrder = sortOrder
        ..createdAt = '2026-12-12T00:00:00Z'
        ..updatedAt = '2026-12-12T00:00:00Z',
    );

InspectionParameter param(String code, String name, {String? unit}) =>
    InspectionParameter(
      (b) => b
        ..code = code
        ..name = name
        ..unit = unit
        ..sourceType = InspectionParameterSourceType.official
        ..sortOrder = 1
        ..createdAt = '2026-12-12T00:00:00Z'
        ..updatedAt = '2026-12-12T00:00:00Z',
    );

void main() {
  group('candidatesForRole 依据候选（纯过滤保 all 原序）', () {
    final all = <InspectionStandard>[
      std('GB-1', 'GB/T 50081'),
      std('GB-2', 'GB/T 17671'),
      std('GB-3', 'JGJ/T 70'),
    ];

    test('按 linkedCodes 过滤且保 all 原序（// fn: M03.F01.I03）', () {
      // fn: M03.F01.I03
      final got = candidatesForRole(all, <String>{'GB-3', 'GB-1'});
      expect(got.map((s) => s.code), <String>[
        'GB-1',
        'GB-3',
      ], reason: '顺序随 all，不随 linkedCodes');
    });

    test('linkedCodes 空（未选报告名称/关联空/失败三路同形）→ 空候选（// fn: M03.F01.I03）', () {
      // fn: M03.F01.I03
      expect(candidatesForRole(all, <String>{}), isEmpty);
    });

    test('linkedCodes 含 all 外 code → 忽略不炸（// fn: M03.F01.I03）', () {
      // fn: M03.F01.I03
      final got = candidatesForRole(all, <String>{'GB-2', 'GB-X'});
      expect(got.map((s) => s.code), <String>['GB-2']);
    });
  });

  group('unionParamCodes 并集去重', () {
    test('多组跨组去重（同一参数勾两条标准只出现一次）（// fn: M03.F01.I03）', () {
      // fn: M03.F01.I03
      final union = unionParamCodes(<Set<String>>[
        <String>{'P-1', 'P-2'},
        <String>{'P-2', 'P-3'},
        <String>{},
      ]);
      expect(union, <String>{'P-1', 'P-2', 'P-3'});
    });

    test('全组空 → 空集（// fn: M03.F01.I03）', () {
      // fn: M03.F01.I03
      expect(unionParamCodes(<Set<String>>[<String>{}, <String>{}]), isEmpty);
    });
  });

  group('parameterCandidates 三级塌缩（并集 > 报告关联 > 全部）', () {
    final all = <InspectionParameter>[
      param('P-1', '抗压强度'),
      param('P-2', '坍落度', unit: 'mm'),
      param('P-3', '含气量', unit: '%'),
    ];

    test('一级：并集非空→按并集过滤（// fn: M03.F01.I03）', () {
      // fn: M03.F01.I03
      final got = parameterCandidates(all, <String>{'P-2'}, <String>{'P-1'});
      expect(got.map((p) => p.code), <String>['P-2'], reason: '一级优先级压过报告关联');
    });

    test('二级：并集空+报告关联非空→按报告关联过滤（// fn: M03.F01.I03）', () {
      // fn: M03.F01.I03
      final got = parameterCandidates(all, <String>{}, <String>{'P-3'});
      expect(got.map((p) => p.code), <String>['P-3']);
    });

    test('三级：两面全空→全部参数（// fn: M03.F01.I03）', () {
      // fn: M03.F01.I03
      expect(
        parameterCandidates(all, <String>{}, <String>{}).map((p) => p.code),
        <String>['P-1', 'P-2', 'P-3'],
      );
    });
  });

  group('parameterLabel chip 文案', () {
    test('unit 非空→「name（unit）」全角括号（// fn: M03.F01.I03）', () {
      // fn: M03.F01.I03
      expect(
        parameterLabel(param('P-2', '坍落度', unit: 'mm'), 'zh-CN'),
        '坍落度（mm）',
      );
    });

    test('unit null→裸 name（// fn: M03.F01.I03）', () {
      // fn: M03.F01.I03
      expect(parameterLabel(param('P-1', '抗压强度'), 'zh-CN'), '抗压强度');
    });
  });
}
