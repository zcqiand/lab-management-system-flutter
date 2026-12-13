// grid manifest 29 assets 注册表（Task 10）：
// - 注册表 29 名与 assets 盘面文件集全等（防注册表/盘面两处漂移）
// - parseGridManifest 钉数（101 真件 dump）+ 未知键忽略 + 类型错抛（fail-fast）
// - loadGridManifests 注入 loader 全量 1981 cells + loader miss 抛
// - rootBundle 真 assets 全量装载（pubspec 登记证明）
// - gridManifestBasenameFor stem 全等反查（禁数字前缀推导——ADR-0019）
// - templatePathFor 命中/miss
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab_management_system_flutter/features/report_preview/report_template_data.dart';
import 'package:lab_management_system_flutter/features/report_preview/template_registry.dart';

const String kRnc101 = 'RN-101';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// assets 盘面真件文本（零手抄：测试直接读拷贝面）。
  Future<String> assetText(String basename) =>
      File('assets/templates/$basename.inject.json').readAsString();

  Future<List<String>> diskBasenames() async {
    final dir = Directory('assets/templates');
    final names = <String>[];
    await for (final e in dir.list()) {
      final n = e.uri.pathSegments.last;
      if (n.endsWith('.inject.json')) {
        names.add(n.substring(0, n.length - '.inject.json'.length));
      }
    }
    names.sort();
    return names;
  }

  test('注册表 29 名与 assets 盘面文件集全等且无重复（// fn: M03.F09.I03）', () async {
    // fn: M03.F09.I03
    final disk = await diskBasenames();
    expect(gridManifestBasenames.length, 29);
    expect(gridManifestBasenames.toSet().length, 29);
    expect(gridManifestBasenames.toSet(), disk.toSet());
  });

  test('parseGridManifest 101 真件钉数：mode/reportNameCode/cells/首格（// fn: M03.F09.I03）', () async {
    // fn: M03.F09.I03
    final m = parseGridManifest(await assetText('101_水泥检测报告'));
    expect(m.mode, 'grid');
    expect(m.reportNameCode, kRnc101);
    expect(m.comment, startsWith('水泥检测报告 grid manifest。'));
    expect(m.cells.length, 92);
    expect(m.cells.first.table, 0);
    expect(m.cells.first.row, 0);
    expect(m.cells.first.col, 4);
    expect(m.cells.first.tag, 'c_ypbh');
    expect(m.cells.first.source, 'sample.sampleCode');
  });

  test('parseGridManifest：未知键忽略（ApiGlue.json ignoreUnknownKeys 同构）+ 类型错抛（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    final text = jsonEncode({
      'mode': 'grid',
      'reportNameCode': 'RN-101',
      'generatorUnused': '未来生成器附加键面',
      'cells': [
        {'table': 0, 'row': 1, 'col': 2, 'tag': 'c_x', 'source': null},
      ],
    });
    final m = parseGridManifest(text);
    expect(m.mode, 'grid');
    expect(m.cells.single.tag, 'c_x');
    expect(m.cells.single.source, isNull);

    // 类型错（table 非整数）→ 抛（无静默兜底）
    expect(
      () => parseGridManifest(
        jsonEncode({
          'cells': [
            {'table': '0', 'row': 1, 'col': 2, 'tag': 'c_x'},
          ],
        }),
      ),
      throwsA(isA<Object>()),
    );
  });

  test(
    'loadGridManifests 注入 loader：全 29 份 1981 cells + 键集全等（// fn: M03.F09.I03）',
    () async {
      // fn: M03.F09.I03
      final manifests = await loadGridManifests(
        (path) async => File(path).readAsString(),
      );
      expect(manifests.length, 29);
      expect(manifests.keys.toSet(), gridManifestBasenames.toSet());
      final total = manifests.values.fold<int>(0, (n, m) => n + m.cells.length);
      expect(total, 1981);
      expect(manifests['101_水泥检测报告']!.reportNameCode, kRnc101);
    },
  );

  test(
    'loadGridManifests：loader miss 抛（注册表枚举漏项无静默兜底）（// fn: M03.F09.I03）',
    () async {
      // fn: M03.F09.I03
      await expectLater(
        loadGridManifests(
          (path) async => path.endsWith('101_水泥检测报告.inject.json')
              ? throw StateError('open fail: $path')
              : File(path).readAsString(),
        ),
        throwsA(isA<Object>()),
      );
    },
  );

  test('rootBundle 真 assets 全量装载（pubspec 登记证明）（// fn: M03.F09.I03）', () async {
    // fn: M03.F09.I03
    final manifests = await loadGridManifests(rootBundle.loadString);
    expect(manifests.length, 29);
    final total = manifests.values.fold<int>(0, (n, m) => n + m.cells.length);
    expect(total, 1981);
    // 首件内容钉：与盘面真件逐字段同源（assets 逐字节同源的面）
    final m = manifests['101_水泥检测报告']!;
    expect(m.cells.length, 92);
    expect(m.cells.first.source, 'sample.sampleCode');
  });

  test(
    'gridManifestBasenameFor：stem 全等命中/未登记 null/前缀推导红（// fn: M03.F09.I03）',
    () async {
      // fn: M03.F09.I03
      expect(gridManifestBasenameFor('101_水泥检测报告.docx'), '101_水泥检测报告');
      // 非 .docx 后缀面（android removeSuffix 语义：无后缀原样，再注册表全等反查）
      expect(gridManifestBasenameFor('101_水泥检测报告'), '101_水泥检测报告');
      // 未登记 stem（loop/specimen 无 manifest 面）
      expect(gridManifestBasenameFor('111_某未登记报告.docx'), isNull);
      // 前缀推导红：999 非注册表键，禁数字前缀兜底（ADR-0019）
      expect(gridManifestBasenameFor('999_水泥检测报告.docx'), isNull);
    },
  );

  test('templatePathFor 命中返回模板文件名 / miss null（// fn: M03.F09.I03）', () {
    // fn: M03.F09.I03
    initReportTemplateData(
      reportNames: const [
        ReportNameRow(
          kRnc101,
          fullName: '水泥检测报告',
          templatePath: '101_水泥检测报告.docx',
        ),
        ReportNameRow('RN-105'),
      ],
      links: const [],
    );
    expect(templatePathFor(kRnc101), '101_水泥检测报告.docx');
    expect(templatePathFor('RN-105'), isNull);
    expect(templatePathFor('RN-999'), isNull);
  });
}
