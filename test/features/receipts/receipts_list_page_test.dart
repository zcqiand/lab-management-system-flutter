import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
// riverpod 3 把 Override 挪到 misc 导出面（flutter_riverpod.dart 不再带它）。
import 'package:flutter_riverpod/misc.dart' show Override;

import 'package:lab_management_system_flutter/core/api/session_guard.dart';
import 'package:lab_management_system_flutter/core/auth/providers.dart';
import 'package:lab_management_system_flutter/features/receipts/receipt_form_page.dart';
import 'package:lab_management_system_flutter/features/receipts/receipts_list_page.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart'
    hide AuthState;

import '../../fakes/in_memory_token_store.dart';
import '../../fakes/throwing_adapter.dart';
import '../../support/receipt_fixtures.dart';

void main() {
  Future<void> pumpList(
    WidgetTester tester,
    Dio dio, [
    List<Override> extraOverrides = const [],
  ]) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dioProvider.overrideWithValue(dio),
          tokenStoreProvider.overrideWithValue(InMemoryTokenStore()),
          sessionGuardProvider.overrideWithValue(SessionGuard()),
          ...extraOverrides,
        ],
        child: const MaterialApp(home: ReceiptsListPage()),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('I01 列表加载渲染（@entry I01 证明）', (tester) async {
    // fn: M03.F01.I01
    final (dio, adapter) = receiptRig();
    adapter.onGet(
      '/api/receipts',
      (server) => server.reply(200, receiptListJson([receiptJson(id: 'r-1')])),
    );
    await pumpList(tester, dio);
    expect(find.text('WT-2026-001（示例工程）'), findsOneWidget);
    expect(find.text('xkkz · 接样中 · 王接收'), findsOneWidget);
  });

  testWidgets('empty 态渲染（T3a 更名：原「三态渲染」实只驱动 empty）', (tester) async {
    final (dio, adapter) = receiptRig();
    adapter.onGet(
      '/api/receipts',
      (server) => server.reply(200, receiptListJson(const [])),
    );
    await pumpList(tester, dio);
    expect(find.text('暂无接样单'), findsOneWidget);
  });

  testWidgets('error 态渲染 + 重试按钮', (tester) async {
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5201'))
      ..httpClientAdapter = ThrowingAdapter();
    await pumpList(tester, dio);
    expect(find.text('无法连接服务器'), findsOneWidget);
    expect(find.text('重试'), findsOneWidget);
  });

  testWidgets(
    '搜索只留关键字：无「合同 ID」框，关键字回车触发 load（2026-12-13 用户令③）',
    (tester) async {
      // fn: M03.F01.I01
      // query 捕获断言走 wire 形状（T5 配方）；合同 ID 框退役后 wire 上
      // 不应再出现 contractId。
      final (dio, adapter) = receiptRig();
      final queries = <Map<String, String>>[];
      adapter.onGet('/api/receipts', (server) {
        server.reply(200, (RequestOptions options) {
          queries.add(options.uri.queryParameters);
          return receiptListJson([receiptJson(id: 'r-1')]);
        });
      });
      await pumpList(tester, dio);
      expect(queries.single.isEmpty, isTrue); // 初载无过滤参数
      expect(find.widgetWithText(TextField, '合同 ID'), findsNothing);

      await tester.enterText(find.widgetWithText(TextField, '关键词'), '示例');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(queries.length, 2);
      expect(queries.last['keyword'], '示例');
      expect(queries.last.containsKey('contractId'), isFalse);
    },
  );

  testWidgets('三态过滤收窄：恰三枚选项，选「已接样」wire 带 filter=submitted（2026-12-13 用户令④）', (
    tester,
  ) async {
    // fn: M03.F01.I01
    // 文案按用户令逐字：全部/接样中/已接样（android/web 正典=全部/未提交/
    // 已提交，覆令差异挂账）；8 值环节下拉退役，wire 上走 filter 粗过滤，
    // 不再带 flowStatus。
    final (dio, adapter) = receiptRig();
    final queries = <Map<String, String>>[];
    adapter.onGet('/api/receipts', (server) {
      server.reply(200, (RequestOptions options) {
        queries.add(options.uri.queryParameters);
        return receiptListJson([receiptJson(id: 'r-1')]);
      });
    });
    await pumpList(tester, dio);
    expect(queries.single.containsKey('filter'), isFalse); // 初载=全部

    await tester.tap(find.byType(DropdownButtonFormField<String?>));
    await tester.pumpAndSettle();
    final optionTexts = tester
        .widgetList<Text>(
          find.descendant(
            of: find.byType(DropdownMenuItem<String?>),
            matching: find.byType(Text),
          ),
        )
        .map((t) => t.data)
        .toSet();
    // 恰三枚（set 去重：关闭态按钮自显的选中项也匹配 DropdownMenuItem）。
    expect(optionTexts, {'全部', '接样中', '已接样'});

    await tester.tap(find.text('接样中').last); // 菜单项（.last 跳过选中文本）
    await tester.pumpAndSettle();
    expect(queries.length, 2);
    expect(queries.last['filter'], 'not_yet');
    expect(queries.last.containsKey('flowStatus'), isFalse);

    await tester.tap(find.byType(DropdownButtonFormField<String?>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('已接样').last);
    await tester.pumpAndSettle();
    expect(queries.length, 3);
    expect(queries.last['filter'], 'submitted');
    expect(queries.last.containsKey('flowStatus'), isFalse);
  });

  testWidgets('过滤后下拉刷新保参 + 静默不闪 Loading（// fn: M03.F01.I01）', (tester) async {
    // fn: M03.F01.I01
    // T2a/T5a 收口：RefreshIndicator 走 silent 链——过滤态下刷新仍带参（T5a）
    // 且不置 Loading（T2a，飞行中列表原样在树）；T3b 同刀验证：单条短列表
    // （缺 AlwaysScrollableScrollPhysics 时拉不动、刷新不触发 → 计数必红）。
    final (dio, adapter) = receiptRig();
    final queries = <Map<String, String>>[];
    adapter.onGet('/api/receipts', (server) {
      server.reply(200, (RequestOptions options) {
        queries.add(options.uri.queryParameters);
        return receiptListJson([receiptJson(id: 'r-1')]);
      }, delay: const Duration(milliseconds: 200));
    });
    await pumpList(tester, dio);

    await tester.enterText(find.widgetWithText(TextField, '关键词'), '示例');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownButtonFormField<String?>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('已接样').last);
    await tester.pumpAndSettle();
    expect(queries.length, 3);
    expect(queries.last['filter'], 'submitted');

    // fling 而非 drag：实测本 Flutter 版 RefreshIndicator 只认 fling 的
    // 惯性越界（drag 不触发，探针已证）；短列表能拉出越界本身即 T3b 证明。
    // onRefresh 在 ballistic 动画中后段才触发（时刻不定）——逐帧推进到 GET
    // 发出即停，此时回包（delay 200ms）未落地，在途窗口稳定可断言。
    await tester.fling(find.byType(ListView), const Offset(0, 300), 1000);
    var guard = 0;
    while (queries.length < 4 && guard < 60) {
      await tester.pump(const Duration(milliseconds: 20));
      guard++;
    }
    expect(queries.length, 4); // 刷新已触发（短列表拉得动，T3b）
    expect(queries.last['keyword'], '示例'); // 保参（T5a）
    expect(queries.last['filter'], 'submitted');
    // 静默（T2a）：飞行中列表不被 Loading 整页顶掉
    expect(find.text('WT-2026-001（示例工程）'), findsOneWidget);
    await tester.pumpAndSettle();
  });

  testWidgets('顶栏只留「新建」：队列/账户/登出 IconButton 退役（2026-12-13 用户令②）', (
    tester,
  ) async {
    // fn: M03.F01.I01
    final (dio, adapter) = receiptRig();
    adapter.onGet(
      '/api/receipts',
      (server) => server.reply(200, receiptListJson([receiptJson(id: 'r-1')])),
    );
    await pumpList(tester, dio);

    // 四 IconButton + 登出全撤；「新建」FilledButton 独留（导航不断头：
    // 队列/审核/批准入口由首页工作台四入口卡承接）。
    expect(find.byTooltip('任务分配'), findsNothing);
    expect(find.byTooltip('报告审核'), findsNothing);
    expect(find.byTooltip('报告批准'), findsNothing);
    expect(find.byTooltip('账户'), findsNothing);
    expect(find.byTooltip('登出'), findsNothing);
    expect(find.byType(IconButton), findsNothing);
    expect(find.widgetWithText(FilledButton, '新建'), findsOneWidget);
  });

  testWidgets('新建入口回归：头部行尾右对齐 filled「新建」→ 创建表单（// fn: M03.F01.I03）', (
    tester,
  ) async {
    // fn: M03.F01.I03
    // 2026-12-13 用户令对齐 android 正典（2026-12-11 列表只读面退役翻转）：
    // 文案「新建」（android 扫尾批 WP-A 定短文案）、filled 实心与表单保存条
    // 提交钮同款、位置=头部区行尾右对齐（AppBar actions 即 idiomatic 落）。
    final (dio, adapter) = receiptRig();
    adapter.onGet(
      '/api/receipts',
      (server) => server.reply(200, receiptListJson([receiptJson(id: 'r-1')])),
    );
    await pumpList(tester, dio);

    // 存在 + 文案「新建」+ filled 形态（FilledButton，非 TextButton 弱样式）
    final entry = find.widgetWithText(FilledButton, '新建');
    expect(entry, findsOneWidget);
    expect(find.widgetWithText(TextButton, '新建'), findsNothing);

    // 入口可用：tap 进创建表单（existing=null）
    await tester.tap(entry);
    await tester.pumpAndSettle();
    expect(find.byType(ReceiptFormPage), findsOneWidget);
  });
}
