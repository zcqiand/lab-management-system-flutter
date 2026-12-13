import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:lab_management_system_flutter/generated/rules_api/lab_rules_generated.dart'
    hide standardSerializers;
// rules 模型只在 rules 包 serializers 注册，构造须传本包（shared 的解码即空）。
import 'package:lab_management_system_flutter/generated/rules_api/serializers.dart'
    as rules_serializers;
import 'package:lab_management_system_flutter/features/receipts/receipt_providers.dart';
import 'package:lab_management_system_flutter/features/receipts/sample_editor_sheet.dart';
import 'package:lab_management_system_flutter/features/receipts/sample_manager_section.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart'
    hide AuthState;

import '../../support/receipt_fixtures.dart';

/// Task 8 EDIT 态样品管理分区 + SampleEditorSheet（android SampleEditorSheet.kt
/// + SampleManagerSection.kt + SampleManagerViewModel.kt 镜像钉面）：
/// ①样品编号空→禁保存+「样品编号必填」；②create 预填序号规则
/// `${commissionCode}-S(n+1)`；③四码表「——」清值=写空串、未知值追加呈现、
/// loading 门控；④保存失败弹窗内红字+分区红条双可视且弹窗不关；⑤ext 空
/// schema 不渲染面板。样品正典原样发（空值=显式 ""，不省键）。
///
/// rig：samples 走会话 dio；四码表/object links/报告名称走 rules dio
///（android T7 live 实修同姿势——rules 域直连，会话基址是死路径）。
const _now = '2026-12-13T00:00:00Z';

Map<String, dynamic> _listBody(List<Map<String, dynamic>> items) =>
    <String, dynamic>{
      'items': items,
      'page': 1,
      'pageSize': 200,
      'total': items.length,
    };

/// 码表行最小 JSON（四码表 models/specs/grades/brands 同形状；tenantId 摘键
/// 后生成模型无该字段；objCode=null 缺键不落 "null" 伪影）。
Map<String, dynamic> _catalogItem(String code, String name, String? objCode) =>
    <String, dynamic>{
      'code': code,
      'name': name,
      'sortOrder': 1,
      'inspectionObjectCode': ?objCode,
      'createdAt': _now,
      'updatedAt': _now,
    };

Map<String, dynamic> _nameItem(String code, String name) => <String, dynamic>{
  'code': code,
  'name': name,
  'sortOrder': 1,
  'createdAt': _now,
  'updatedAt': _now,
};

SampleReceipt _receipt() => standardSerializers.deserializeWith(
  SampleReceipt.serializer,
  receiptJson(),
)!;

class _Rig {
  _Rig({
    this.existingSamples = const <Map<String, dynamic>>[],
    this.saveOk = true,
    this.dictDelay = Duration.zero,
  });

  /// 预置样品列表（reload 回包）。
  final List<Map<String, dynamic>> existingSamples;

  /// false=POST /api/samples 回 500（失败双可视钉面）。
  final bool saveOk;

  /// 四码表回包延迟（loading 门控窗态钉面）。
  final Duration dictDelay;

  final sessionDio = Dio(BaseOptions(baseUrl: 'http://localhost:5201'));
  final rulesDio = Dio(BaseOptions(baseUrl: 'http://localhost:5214'));
  late final DioAdapter sessionAdapter;
  late final DioAdapter rulesAdapter;

  /// 逐请求记 method/path（零请求断言）；body 逐笔捕获（原样发钉面）。
  final List<({String method, String path, String? body})> captured = [];

  int _samplesGets = 0;

  void _init() {
    for (final d in [sessionDio, rulesDio]) {
      d.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            captured.add((
              method: options.method,
              path: options.uri.path,
              body: options.data is String
                  ? options.data as String
                  : jsonEncode(options.data),
            ));
            handler.next(options);
          },
        ),
      );
    }
    // matchMethod: true——UrlRequestMatcher 缺省不比 method，同路径 GET/POST
    // 并存时后注册者胜（receipt_form_page_test rig 注释同款坑），这里必开。
    sessionAdapter = DioAdapter(
      dio: sessionDio,
      matcher: const UrlRequestMatcher(matchMethod: true),
    );
    rulesAdapter = DioAdapter(
      dio: rulesDio,
      matcher: const UrlRequestMatcher(matchMethod: true),
    );
    // reload：首拉回预置列表；save/delete 成功后的刷新回追加新样的列表。
    sessionAdapter.onGet('/api/samples', (server) {
      _samplesGets++;
      final items = <Map<String, dynamic>>[...existingSamples];
      if (_samplesGets > 1) {
        items.add(sampleJson(id: 's-new', overrides: <String, dynamic>{}));
      }
      server.reply(200, _listBody(items));
    });
    sessionAdapter.onPost('/api/samples', (server) {
      if (saveOk) {
        server.reply(200, sampleJson(id: 's-new'));
      } else {
        server.reply(500, <String, dynamic>{'code': 'X', 'message': 'boom'});
      }
    });
    sessionAdapter
      ..onPut(
        '/api/samples/s-1',
        (server) => server.reply(200, sampleJson(id: 's-1')),
      )
      ..onDelete('/api/samples/s-1', (server) => server.reply(204, ''));
    rulesAdapter
      ..onGet(
        '/api/catalog/models',
        (server) => server.reply(
          200,
          _listBody([
            _catalogItem('M-1', 'C30', 'OBJ-A'),
            _catalogItem('M-2', 'C30', 'OBJ-B'),
            _catalogItem('M-3', 'C40', 'OBJ-B'),
          ]),
          delay: dictDelay,
        ),
      )
      ..onGet(
        '/api/catalog/specs',
        (server) => server.reply(
          200,
          _listBody([_catalogItem('SP-1', 'Φ25', 'OBJ-B')]),
          delay: dictDelay,
        ),
      )
      ..onGet(
        '/api/catalog/grades',
        (server) => server.reply(
          200,
          _listBody([_catalogItem('G-1', '二级', 'OBJ-B')]),
          delay: dictDelay,
        ),
      )
      ..onGet(
        '/api/catalog/brands',
        (server) => server.reply(
          200,
          _listBody([_catalogItem('B-1', '品牌甲', 'OBJ-B')]),
          delay: dictDelay,
        ),
      )
      // object links：OBJ-B 过滤集（models C30 跨对象重名去重保首现序钉面）。
      ..onGet(
        '/api/report-names/links/object',
        (server) => server.reply(
          200,
          _listBody([
            <String, dynamic>{
              'inspectionObjectCode': 'OBJ-B',
              'reportNameCode': 'xkkz',
            },
          ]),
        ),
      )
      // 报告类别副行解析（code→name；失败保持 code 回退）。
      ..onGet(
        '/api/report-names',
        (server) =>
            server.reply(200, _listBody([_nameItem('xkkz', '普通混凝土试块')])),
      );
  }

  Future<void> pump(WidgetTester tester, {bool settle = true}) async {
    _init();
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      // UniqueKey：同测试多 rig 逐个 pumpWidget 时强制换 scope 元素树——
      // 同型无 key 会被 Element 复用（容器/VM/分区 initState 全存活，
      // 第二 rig 不重新装载），与真实「每次进编辑页新挂载」不符。
      ProviderScope(
        key: UniqueKey(),
        overrides: [
          samplesApiProvider.overrideWithValue(
            SamplesApi(sessionDio, standardSerializers),
          ),
          inspectionCatalogApiProvider.overrideWithValue(
            InspectionCatalogApi(
              rulesDio,
              rules_serializers.standardSerializers,
            ),
          ),
          reportNamesApiProvider.overrideWithValue(
            ReportNamesApi(rulesDio, rules_serializers.standardSerializers),
          ),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: SampleManagerSection(receipt: _receipt()),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  int reqs(String method, String path) =>
      captured.where((r) => r.method == method && r.path == path).length;

  Map<String, dynamic> bodyOf(String method, String path) {
    final hits = captured
        .where((r) => r.method == method && r.path == path && r.body != null)
        .toList();
    return jsonDecode(hits.last.body!) as Map<String, dynamic>;
  }
}

/// 编辑样本（四码表回填面：model=HRB400 在/不在选项集两种钉法由 overrides 定）。
Map<String, dynamic> _richSample({String model = 'HRB400'}) => sampleJson(
  id: 's-1',
  overrides: <String, dynamic>{
    'sampleCode': 'WT-2026-001-S1',
    'sampleName': '螺纹钢',
    'model': model,
    'specification': 'Φ25',
    'grade': '二级',
    'brand': '品牌甲',
  },
);

void main() {
  testWidgets('①样品编号空→保存禁用+「样品编号必填」内联红字（// fn: M03.F01.I03）', (tester) async {
    // fn: M03.F01.I03
    final rig = _Rig();
    await rig.pump(tester);

    await tester.tap(find.widgetWithText(FilledButton, '新建样品'));
    await tester.pumpAndSettle();
    // 预填编号在手，改空即触发唯一必填门。
    await tester.enterText(find.widgetWithText(TextFormField, '样品编号 *'), '   ');
    await tester.pump();

    expect(find.text('样品编号必填'), findsOneWidget);
    final save = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, '保存'),
    );
    expect(save.onPressed, isNull, reason: '样品编号空白禁保存');
    expect(rig.reqs('POST', '/api/samples'), 0, reason: '禁用=零请求');
  });

  testWidgets('②create 预填序号规则：空列表=S1，已有 1 样=S2（// fn: M03.F01.I03）', (
    tester,
  ) async {
    // fn: M03.F01.I03
    final empty = _Rig();
    await empty.pump(tester);
    expect(find.text('暂无样品，请新建'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, '新建样品'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<TextFormField>(find.widgetWithText(TextFormField, '样品编号 *'))
          .controller!
          .text,
      'WT-2026-001-S1',
      reason: '编号=commissionCode-S(已有数+1)，空列表=S1',
    );
    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();

    final one = _Rig(
      existingSamples: [sampleJson(overrides: <String, dynamic>{})],
    );
    await one.pump(tester);
    await tester.tap(find.widgetWithText(FilledButton, '新建样品'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<TextFormField>(find.widgetWithText(TextFormField, '样品编号 *'))
          .controller!
          .text,
      'WT-2026-001-S2',
      reason: '已有数+1=S2',
    );
  });

  testWidgets(
    '③四码表纯下拉：「——」清值=写空串、未知值追加、loading 门控（// fn: M03.F01.I03，编辑态追加面双挂 M03.F01.I04）',
    (tester) async {
      // fn: M03.F01.I03
      // fn: M03.F01.I04
      // 纯函数锚（android dictSelectItems JVM 单测同构）。
      expect(dictSelectItems('', <String>['A']), <String>['——', 'A']);
      expect(dictSelectItems('OLD', <String>['A', 'B']), <String>[
        '——',
        'OLD',
        'A',
        'B',
      ]);
      expect(dictSelectItems('A', <String>['A', 'B']), <String>[
        '——',
        'A',
        'B',
      ]);

      final rig = _Rig(dictDelay: const Duration(seconds: 5));
      await rig.pump(tester, settle: false);
      await tester.pump(const Duration(milliseconds: 200));
      await tester.tap(find.widgetWithText(FilledButton, '新建样品'));
      await tester.pump(const Duration(milliseconds: 400));

      // loading 门控：字典源在途→行内「加载中…」，下拉区不渲染（禁静默空渲染）。
      expect(find.text('型号 加载中…'), findsOneWidget);

      // 四码表串行装载：4 码表各 delay 5s + links，一次 pump 灌足假时钟。
      await tester.pump(const Duration(seconds: 30));
      await tester.pumpAndSettle();
      expect(find.text('型号 加载中…'), findsNothing);

      // 选值：纯下拉菜单=「——」+links 过滤去重后选项。
      await tester.tap(find.byKey(const Key('sample_dict_select_型号')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('sample_dict_menu')), findsOneWidget);
      expect(find.text('C30'), findsOneWidget, reason: '跨对象重名去重保首现序');
      await tester.tap(find.text('C40'));
      await tester.pumpAndSettle();
      expect(find.text('C40'), findsOneWidget, reason: '选中回显');

      // 「——」清值=写空串（显示退空白）。
      await tester.tap(find.byKey(const Key('sample_dict_select_型号')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('——').last);
      await tester.pumpAndSettle();
      expect(find.text('C40'), findsNothing);

      // 既有值不在选项集→追加呈现（不静默丢值）。
      final edit = _Rig(existingSamples: [_richSample(model: 'HRB400-X')]);
      await edit.pump(tester);
      await tester.tap(find.text('WT-2026-001-S1'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('sample_dict_select_型号')));
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byKey(const Key('sample_dict_menu')),
          matching: find.text('HRB400-X'),
        ),
        findsOneWidget,
        reason: '未知值追加进菜单（显示行+菜单项各一）',
      );
    },
  );

  testWidgets('④保存失败：弹窗内红字+分区红条双可视且弹窗不关可重试（// fn: M03.F01.I03）', (
    tester,
  ) async {
    // fn: M03.F01.I03
    final rig = _Rig(saveOk: false);
    await rig.pump(tester);

    await tester.tap(find.widgetWithText(FilledButton, '新建样品'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, '保存'));
    await tester.pumpAndSettle();

    expect(
      find.byKey(const Key('sample_editor_sheet')),
      findsOneWidget,
      reason: '失败弹窗保持打开可重试',
    );
    expect(find.text('保存失败，请重试'), findsOneWidget);
    expect(find.text('样品保存失败，请检查网络后重试'), findsOneWidget, reason: '分区红条双可视');
  });

  testWidgets(
    '⑤ext 空 schema 不渲染扩展属性面板（2026-12-01 契约退役恒空）（// fn: M03.F01.I03）',
    (tester) async {
      // fn: M03.F01.I03
      final rig = _Rig();
      await rig.pump(tester);

      await tester.tap(find.widgetWithText(FilledButton, '新建样品'));
      await tester.pumpAndSettle();

      expect(find.text('扩展属性'), findsNothing);
    },
  );

  testWidgets('⑥取消/滑动关不算失败不挂红条；create 成功弹窗关+列表刷新（// fn: M03.F01.I03）', (
    tester,
  ) async {
    // fn: M03.F01.I03
    final rig = _Rig();
    await rig.pump(tester);

    // 取消路径：开→关，红条不得出现。
    await tester.tap(find.widgetWithText(FilledButton, '新建样品'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('sample_editor_sheet')), findsNothing);
    expect(find.text('样品保存失败，请检查网络后重试'), findsNothing);

    // create 成功：POST 原样发（receiptId/显式空串/ext 显式 {}）+弹窗关+列表刷新。
    await tester.tap(find.widgetWithText(FilledButton, '新建样品'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextFormField, '样品名称'), '螺纹钢');
    await tester.tap(find.widgetWithText(FilledButton, '保存'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('sample_editor_sheet')), findsNothing);
    final body = rig.bodyOf('POST', '/api/samples');
    expect(body['sampleCode'], 'WT-2026-001-S1', reason: '预填编号原样上 wire');
    expect(body['receiptId'], 'r-1');
    expect(body['supplyUnit'], '', reason: '样品正典空值=显式 "" 不省键');
    expect(body.containsKey('ext'), isTrue, reason: 'ext 空 map 显式上 wire');
    expect(
      rig.reqs('GET', '/api/samples'),
      greaterThanOrEqualTo(2),
      reason: 'save 成功后样品列表刷新',
    );
    expect(find.text('样品管理 — WT-2026-001'), findsOneWidget);
  });

  testWidgets('⑦edit 回填现值→PUT 同形状原样发（receiptId 照带）（// fn: M03.F01.I04）', (
    tester,
  ) async {
    // fn: M03.F01.I04
    final rig = _Rig(existingSamples: [_richSample()]);
    await rig.pump(tester);

    await tester.tap(find.text('WT-2026-001-S1'));
    await tester.pumpAndSettle();
    expect(find.text('编辑样品'), findsOneWidget);
    expect(
      tester
          .widget<TextFormField>(find.widgetWithText(TextFormField, '样品名称'))
          .controller!
          .text,
      '螺纹钢',
      reason: 'edit=现值回填',
    );
    expect(find.text('HRB400'), findsOneWidget, reason: '四码表既有值回显');

    await tester.tap(find.widgetWithText(FilledButton, '保存'));
    await tester.pumpAndSettle();

    final body = rig.bodyOf('PUT', '/api/samples/s-1');
    expect(body['sampleCode'], 'WT-2026-001-S1');
    expect(body['receiptId'], 'r-1', reason: 'update payload 同样含 receiptId');
    expect(body['model'], 'HRB400');
  });

  testWidgets('⑧样品卡片摘要+删除确认→DELETE 204→列表刷新空态（// fn: M03.F01.I05）', (
    tester,
  ) async {
    // fn: M03.F01.I05
    final rig = _Rig(
      existingSamples: [
        _richSample(),
        sampleJson(
          id: 's-2',
          overrides: <String, dynamic>{'sampleCode': 'WT-2026-001-S2'},
        ),
      ],
    );
    await rig.pump(tester);

    expect(find.text('样品管理 — WT-2026-001'), findsOneWidget);
    expect(find.text('报告类别：普通混凝土试块'), findsOneWidget);
    // 摘要副行 join " / "。
    expect(find.text('螺纹钢 / HRB400 / Φ25 / 二级 / 品牌甲'), findsOneWidget);

    await tester.tap(find.text('删除').first);
    await tester.pumpAndSettle();
    expect(find.text('确定删除样品「WT-2026-001-S1」？其下检测记录将一并删除。'), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, '确认'));
    await tester.pumpAndSettle();

    expect(rig.reqs('DELETE', '/api/samples/s-1'), 1);
    expect(find.text('暂无样品，请新建'), findsNothing, reason: '刷新回包仍含 s-2');
    expect(find.text('WT-2026-001-S2'), findsOneWidget);
  });
}
