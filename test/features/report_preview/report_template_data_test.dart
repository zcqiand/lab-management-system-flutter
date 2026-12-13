import 'package:flutter_test/flutter_test.dart';
import 'package:lab_management_system_flutter/features/report_preview/report_template_data.dart';
import 'package:lab_management_system_flutter/features/report_preview/report_template_seed.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart'
    hide AuthState;

import '../../support/receipt_fixtures.dart';

/// 模板数据位级移植测试（报告 PDF 预览 T2/T3，Task 9）。
///
/// 期望值全部为正典实跑 dump 钉数，禁止自算：
/// - mockResult/requirement/inferUnit/concrete row/flatten/parameter axis/
///   record path 九组 = android 仓 ReportTemplateSeedTest/ReportTemplateTest
///   的 2026-12-11 正典 dump 钉数逐条照抄；
/// - stableHash/toFixed/displayWidth 三组 = 2026-12-13 对 react canonical
///   实跑 node dump 钉数（android dump 未覆盖的直接钉面）。
void main() {
  setUp(() {
    // 与 android T2/T3 dump 同数据（react _work/report-template-fixtures.test.ts 同源）。
    ReportTemplateSeed.init(
      parameters: const [
        TemplateParameter('IP-0055', '混凝土抗压强度'),
        TemplateParameter('IP-0002', '抗压强度'),
        TemplateParameter('IP-0001', '细度'),
      ],
      techReqs: const [
        TechReq(
          inspectionParameterCode: 'IP-0002',
          valueType: 'number',
          minValue: 32.5,
          maxValue: 50.0,
          comparison: '≥',
        ),
        TechReq(
          inspectionParameterCode: 'IP-0001',
          valueType: 'number',
          maxValue: 10.0,
          comparison: '≤',
        ),
        TechReq(
          inspectionParameterCode: 'IP-0055',
          valueType: 'number',
          grade: '1区',
          sieve: '4.75mm',
          minValue: 0.0,
          maxValue: 10.0,
        ),
      ],
    );
    initReportTemplateData(
      reportNames: const [
        ReportNameRow(
          'RN-105-1',
          fullName: '混凝土抗压强度检测报告',
          templatePath: '105_混凝土抗压强度检测报告.docx',
        ),
        ReportNameRow(
          'RN-101',
          fullName: '水泥检测报告',
          templatePath: '101_水泥检测报告.docx',
        ),
      ],
      links: const [
        RnParamLink('RN-101', 'IP-0001'),
        RnParamLink('RN-101', 'IP-0002'),
      ],
    );
  });

  // fixture 本体与缓存无关，解一次复用（各 test 里按需 rebuild 差异字段）。
  late final SampleReceipt receipt = standardSerializers.deserializeWith(
    SampleReceipt.serializer,
    receiptJson(
      overrides: {
        'categoryCode': 'RN-105-1',
        'commissionDate': '2026-12-01',
        'clientUnit': '建设单位A',
        'projectName': '某工程',
        'reportCode': 'BG-2026-001',
        'sampleSource': '施工现场',
        'testCategory': '常规检测',
        'receivedBy': 'alice',
      },
    ),
  )!;

  late final Sample sample = standardSerializers.deserializeWith(
    Sample.serializer,
    sampleJson(
      id: 's-1',
      overrides: {
        'sampleCode': 'YP-001',
        'sampleName': '混凝土试块',
        'model': 'C30',
      },
    ),
  )!;

  TestRecord record(String result) =>
      standardSerializers.deserializeWith(TestRecord.serializer, {
        'id': 'tr-1',
        'tenantId': 't-1',
        'sampleId': 's-1',
        'parameterCode': 'IP-0055',
        'ext': <String, dynamic>{},
        'requirement': '',
        'result': result,
        'createdAt': '',
        'updatedAt': '',
      })!;

  test('stableHash 位级钉数：`(h*31+charCodeAt)>>>0`（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    expect(stableHash('IP-0055'), 2696627590);
    expect(stableHash('IP-0002'), 2696627432);
    expect(stableHash('IP-0001'), 2696627431);
    expect(stableHash('k1'), 3366);
    expect(stableHash('中文键'), 20076404);
    expect(stableHash('abc'), 96354);
    expect(stableHash(''), 0);
    expect(stableHash('x'), 120);
  });

  test('toFixed HALF_UP 边界钉数：精确 double 十进制展开+半进（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    expect(toFixed(0.5, 0), '1');
    expect(toFixed(0.5, 1), '0.5');
    expect(toFixed(1.005, 2), '1.00'); // 1.0049999... → 不进位
    expect(toFixed(0.145, 2), '0.14');
    expect(toFixed(2.675, 2), '2.67');
    expect(toFixed(35.855, 2), '35.85');
    expect(toFixed(1.45, 1), '1.4');
    expect(toFixed(0.45, 0), '0');
    expect(toFixed(-1.005, 2), '-1.00');
    expect(toFixed(8.795, 2), '8.79');
    expect(toFixed(61.5, 1), '61.5');
    expect(toFixed(39.75, 1), '39.8'); // 精确 .5 → HALF_UP 进位
  });

  test('displayWidth CJK/全角=2、ASCII=1 钉数（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    expect(displayWidth('建设单位A'), 9);
    expect(displayWidth('混凝土试块'), 10);
    expect(displayWidth('ABC abc'), 7);
    expect(displayWidth('全角　混排A'), 11);
    expect(displayWidth('士'), 2);
  });

  test('unit rules 钉数（android T2 dump）（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    expect(inferUnit('混凝土抗压强度'), 'MPa');
    expect(inferUnit('细度'), '');
    expect(inferUnit('含泥量'), '%');
  });

  test('mockResult pins dump values（android T2 dump）（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    expect(mockResult('IP-0055'), const MockResult('39.8', 'MPa', '合格'));
    expect(mockResult('IP-0002'), const MockResult('40.1', 'MPa', '合格'));
    expect(mockResult('IP-0001'), const MockResult('7.85', '', '合格'));
    expect(mockResult('IP-NOPE'), const MockResult('—', '', '合格'));
  });

  test('requirement pins（android T2 dump）（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    expect(ReportTemplateSeed.requirementFor('IP-0002').jz, '≥ 32.5');
    expect(ReportTemplateSeed.requirementFor('IP-XXXX').jz, '符合相应标准要求');
    expect(ReportTemplateSeed.requirementsByGrade('IP-0002'), const [
      '',
      '',
      '',
    ]);
    expect(
      ReportTemplateSeed.requirementByZoneAndSieve('IP-0055', '1区', '4.75mm'),
      '0~10',
    );
    expect(
      ReportTemplateSeed.requirementByZoneAndSieve('IP-0055', '2区', '4.75mm'),
      isNull,
    );
  });

  test('resolveTemplateCode basename 全等反查 pins（android T3 dump）（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    expect(
      resolveTemplateCode('105_混凝土抗压强度检测报告.docx', const [
        PrintTemplateItem('105', '105_混凝土抗压强度检测报告.pdf'),
      ]),
      '105',
    );
    expect(
      resolveTemplateCode('999_无此模板.docx', const [
        PrintTemplateItem('105', '105_混凝土抗压强度检测报告.pdf'),
      ]),
      isNull,
    );
  });

  test('concrete specimen row pins：padLine 全角补位 + 三试件 + 15 行钉死（android T3 dump）（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    final rec = record(
      '{"loads":[100,120,110],"strengths":[35.2,36.8,34.1],"representative":35.2}',
    );
    final d = assembleConcreteReport(
      TemplateAssembleInput(
        receipt: receipt,
        samples: [sample],
        records: [rec],
      ),
    );
    // 正典钉串逐字：值 + 14 个全角空格 + 1 半角空格
    expect(d.common.wtdw, '建设单位A${'　' * 14} ');
    expect(d.rows[0].ybbh, 'YP-001');
    expect(d.rows[0].sjdj, 'C30');
    expect(d.rows[0].kyqd0, '35.2');
    expect(d.rows[0].kyqd1, '36.8');
    expect(d.rows[0].kyqd2, '34.1');
    expect(d.rows[0].kyqd, '35.2\n36.8\n34.1');
    expect(d.rows[0].dbz, '35.2');
    expect(d.rows, hasLength(15));
  });

  test('非 JSON result 回退原始串（android T3 dump）（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    final rec = record('原始文本结果');
    final d = assembleConcreteReport(
      TemplateAssembleInput(
        receipt: receipt,
        samples: [sample],
        records: [rec],
      ),
    );
    expect(d.rows[0].kyqd0, '原始文本结果');
    expect(d.rows[0].dbz, '原始文本结果');
  });

  test('flatten pins：strip 尾填充 / 空值「—」/ 多样品 sample:1: 定位 / mock:<key> 钉值（android T3 dump + node dump）（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    // 手构 mini manifest（android T3 dump 同数据）：mock:/ext:/sample:N: 三源
    const mini = GridManifest(
      cells: [
        GridManifestCell(0, 0, 0, 't_mock', 'mock:k1'),
        GridManifestCell(0, 0, 1, 't_cjk', 'mock:中文键'),
        GridManifestCell(0, 0, 2, 't_ext', 'ext:nope'),
        GridManifestCell(0, 0, 3, 't_s2', 'sample:1:sampleCode'),
        GridManifestCell(0, 0, 4, 't_wtdw', 'common.wtdw'),
      ],
    );
    final samples = [
      sample.rebuild(
        (b) => b
          ..id = 's0'
          ..sampleCode = 'YP-0',
      ),
      sample.rebuild(
        (b) => b
          ..id = 's1'
          ..sampleCode = 'YP-1',
      ),
    ];
    final structured = assembleReport(
      TemplateAssembleInput(
        receipt: receipt.rebuild((b) => b..categoryCode = 'RN-101'),
        samples: samples,
        records: const [],
      ),
    );
    final flat = flattenForDocx(
      'RN-101',
      '101_水泥检测报告',
      structured,
      samples,
      const [],
      const {'101_水泥检测报告': mini},
    );
    expect(flat['t_mock'], '43.6');
    expect(flat['t_cjk'], '13.4');
    expect(flat['t_ext'], '—');
    expect(flat['t_s2'], 'YP-1');

    // common 尾部 padLine 填充被 strip + 样品摘要三键钉值（android T3 dump 同钉面：
    // 该组钉值出自单样品投影 flat101，此处同姿势单样品再投影一次）
    final flatSingle = flattenForDocx(
      'RN-101',
      '101_水泥检测报告',
      assembleReport(
        TemplateAssembleInput(
          receipt: receipt.rebuild((b) => b..categoryCode = 'RN-101'),
          samples: [sample],
          records: const [],
        ),
      ),
      [sample],
      const [],
      const {'101_水泥检测报告': mini},
    );
    expect(flatSingle['wtdw'], '建设单位A');
    expect(flatSingle['ypbh'], 'YP-001');
    expect(flatSingle['ypmc'], '混凝土试块');
  });

  test('parameter axis pins：pickResultDisplay 取 mean / mock dw / PARAM_NAME 反查（android T3 dump）（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    final rec2 = record('{"mean": 42.5}').rebuild(
      (b) => b
        ..id = 'tr-2'
        ..parameterCode = 'IP-0002',
    );
    final a = assembleReport(
      TemplateAssembleInput(
        receipt: receipt.rebuild((b) => b..categoryCode = 'RN-101'),
        samples: [sample],
        records: [rec2],
      ),
    );
    expect(a.items, hasLength(2));
    expect(a.items[1].jcz, '42.5'); // pickResultDisplay 取 mean
    expect(a.items[1].dw, 'MPa'); // mockResult.dw
    expect(a.items[0].mc, '细度'); // PARAM_NAME 反查
  });

  test('record path 数组 JS join 渲染 pins（android T3 dump）（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    // JS String([1,[2,null,3]]) === "1,2,,3"（null→空段，嵌套递归）；对象→"[object Object]"
    final rec =
        record('{"strengths":[35.2,36.8],"nested":{"arr":[1,[2,null,3]]}}')
            .rebuild(
              (b) => b
                ..id = 'tr-3'
                ..parameterCode = 'IP-0555',
            );
    const manifest = GridManifest(
      cells: [
        GridManifestCell(0, 0, 0, 't_arr', 'record:IP-0555:strengths'),
        GridManifestCell(0, 0, 1, 't_nested_arr', 'record:IP-0555:nested.arr'),
        GridManifestCell(0, 0, 2, 't_obj', 'record:IP-0555:nested'),
      ],
    );
    final flat = flattenForDocx(
      'RN-105-1',
      '105_混凝土抗压强度检测报告',
      assembleReport(
        TemplateAssembleInput(
          receipt: receipt,
          samples: [sample],
          records: [rec],
        ),
      ),
      [sample],
      [rec],
      const {'105_混凝土抗压强度检测报告': manifest},
    );
    expect(flat['t_arr'], '35.2,36.8');
    expect(flat['t_nested_arr'], '1,2,,3');
    expect(flat['t_obj'], '[object Object]');
  });
}
