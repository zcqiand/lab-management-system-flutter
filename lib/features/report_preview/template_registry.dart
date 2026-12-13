// grid manifest 装载/解析注册表（报告 PDF 预览链 Task 10 产物，Task 11 VM 消费）。
//
// 正典同构：
// - android `GridManifestStore`（GridManifests.kt）：BASENAMES 29 名注册表 + parse（无静默
//   兜底，解析失败即抛）+ loadAll(open)「按名开流」注入语义。
// - react `MANIFEST_BY_BASENAME`（src/data/templates/manifests.ts，gen-template-index.mjs
//   预生成 basename → inject manifest）。
// assets 29 份照 android 先例逐字节拷自 react `src/data/templates/`（来源 commit 见
// `_work/2026-12-13-task10-template-assets-source.md`）；解析走 `parseGridManifest` 单源，
// 禁旁路手写第二解析面。
library;

import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import 'report_template_data.dart';

/// manifest 资源目录与文件后缀（android GridManifestStore.SUFFIX 同值）。
const String gridManifestAssetDir = 'assets/templates';
const String gridManifestFileSuffix = '.inject.json';

/// manifest basename 注册表（29 份，键=文件名去 `.inject.json` 后缀，与 react canonical
/// 生成件 manifests.ts 的 MANIFEST_BY_BASENAME 键集同源）。flutter assets 可经 AssetManifest
/// 自举名单，但 android 正典是显式注册表（增删 manifest 资源两处同批防漂移），照单镜像。
const List<String> gridManifestBasenames = [
  '101_水泥检测报告',
  '102_钢筋力学性能、工艺性能、重量偏差检测报告',
  '102_钢筋机械连接接头检测报告',
  '102_钢筋焊接接头检测报告',
  '103_建设用砂检测报告',
  '103_建设用碎（卵）石检测报告',
  '103_普通混凝土用砂检测报告',
  '103_普通混凝土用碎（卵）石检测报告',
  '103_轻集料检测报告',
  '104_墙板检测报告',
  '104_混凝土瓦检测报告',
  '104_烧结瓦检测报告',
  '104_砖检测报告',
  '104_蒸压加气混凝土砌块检测报告',
  '105_混凝土抗压强度检测报告',
  '105_混凝土抗渗性能检测报告',
  '105_混凝土拌合用水检测报告',
  '106_混凝土外加剂检测报告',
  '106_混凝土膨胀剂检测报告',
  '107_矿粉检测报告',
  '107_粉煤灰检测报告',
  '108_建筑砂浆检测报告',
  '109_土工击实检测报告',
  '109_土工压实度检测报告（灌砂法）',
  '109_土工压实度检测报告（环刀法）',
  '110_防水卷材检测报告',
  '110_防水密封材料检测报告',
  '110_防水材料检测报告',
  '110_防水涂料检测报告',
];

/// 解析一份 manifest JSON 文本（android GridManifestStore.parse 同构：无静默兜底，
/// 解析失败即抛；ApiGlue.json ignoreUnknownKeys 同构 = 未消费附加键直接忽略，
/// 字段类型错抛——kotlinx 序列化 strict 类型面同形）。
GridManifest parseGridManifest(String json) {
  final Object? decoded = jsonDecode(json);
  if (decoded is! Map<String, dynamic>) {
    throw FormatException('grid manifest 顶层非对象');
  }
  final rawCells = decoded['cells'];
  final cells = <GridManifestCell>[];
  if (rawCells is List) {
    for (final c in rawCells) {
      if (c is! Map<String, dynamic>) {
        throw FormatException('grid manifest cell 项非对象');
      }
      cells.add(
        GridManifestCell(
          c['table'] as int,
          c['row'] as int,
          c['col'] as int,
          c['tag'] as String,
          c['source'] as String?,
        ),
      );
    }
  } else if (rawCells != null) {
    throw FormatException('grid manifest cells 非数组');
  }
  return GridManifest(
    mode: decoded['mode'] as String?,
    reportNameCode: decoded['reportNameCode'] as String?,
    comment: decoded['comment'] as String?,
    cells: List.unmodifiable(cells),
  );
}

/// typedef：按 asset 路径开文本流（android loadAll 的 open: (String) -> InputStream
/// 同位；rootBundle.loadString 直型兼容）。
typedef ManifestTextOpener = Future<String> Function(String assetPath);

/// 逐份装载 [gridManifestBasenames] 注册表所列 manifest；键=basename（文件名去
/// `.inject.json` 后缀）。open 语义是「按路径开文本」，注入面供测试替换与调用方
/// 自定来源；任一份 open/解析失败即抛（无静默兜底）。返回 unmodifiable。
Future<Map<String, GridManifest>> loadGridManifests(
  ManifestTextOpener open,
) async {
  final out = <String, GridManifest>{};
  for (final name in gridManifestBasenames) {
    out[name] = parseGridManifest(
      await open('$gridManifestAssetDir/$name$gridManifestFileSuffix'),
    );
  }
  return Map.unmodifiable(out);
}

/// 生产装载臂：assets 读（rootBundle.loadString）。
Future<Map<String, GridManifest>> loadGridManifestsFromAssets() =>
    loadGridManifests(rootBundle.loadString);

/// 模板文件名 → manifest basename：`.docx` 后缀剥离（android VM
/// `removeSuffix(".docx")` 同构——react registeredBasename 同面）+ 注册表键集全等反查。
/// 未登记（loop/specimen 无 manifest 面）→ null；禁数字前缀推导兜底（ADR-0019）。
String? gridManifestBasenameFor(String templatePath) {
  final stem = templatePath.endsWith('.docx')
      ? templatePath.substring(0, templatePath.length - '.docx'.length)
      : templatePath;
  return gridManifestBasenames.contains(stem) ? stem : null;
}
