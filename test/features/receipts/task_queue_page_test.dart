import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/misc.dart' show Override;

import 'package:lab_management_system_flutter/core/api/session_guard.dart';
import 'package:lab_management_system_flutter/core/auth/providers.dart';
import 'package:lab_management_system_flutter/features/receipts/receipts_list_page.dart';
import 'package:lab_management_system_flutter/features/receipts/task_assign_dialog.dart';
import 'package:lab_management_system_flutter/features/receipts/task_queue_page.dart';

import '../../fakes/in_memory_token_store.dart';
import '../../fakes/throwing_adapter.dart';
import '../../support/receipt_fixtures.dart';
import '../../support/task_assignment_fixtures.dart';

void main() {
  Future<void> pumpQueue(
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
        child: const MaterialApp(home: TaskQueuePage()),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('队列加载渲染：已安排/未安排行 + 状态徽标（@entry I01 证明）', (tester) async {
    // fn: M03.F02.I01
    final (dio, adapter) = receiptRig();
    adapter.onGet(
      '/api/receipts',
      (server) => server.reply(
        200,
        taskQueueJson([
          receiptInTaskAssignmentJson(id: 'r-1'),
          receiptInTaskAssignmentJson(
            id: 'r-2',
            assignee: null,
            overrides: {'commissionCode': 'WT-2026-002'},
          ),
        ]),
      ),
    );
    await pumpQueue(tester, dio);
    // 已安排行：检测人员 + 计划日期上屏
    expect(find.textContaining('WT-2026-001'), findsOneWidget);
    expect(find.text('张检测 · 2026-10-10 · 分配中'), findsOneWidget);
    // 未安排行：徽标文案
    expect(find.text('未安排'), findsOneWidget);
    expect(find.text('待安排检测人员 · 分配中'), findsOneWidget);
  });

  testWidgets('keyword 提交：query 携带 flowStatus=taskAssignment + keyword', (
    tester,
  ) async {
    final (dio, adapter) = receiptRig();
    final queries = <Map<String, String>>[];
    adapter.onGet('/api/receipts', (server) {
      server.reply(200, (RequestOptions options) {
        queries.add(options.uri.queryParameters);
        return taskQueueJson([receiptInTaskAssignmentJson()]);
      });
    });
    await pumpQueue(tester, dio);
    // query 编码走 wireName 蛇形（body 解码实证驼峰亦收——枚举双面序列化）
    expect(queries.single['flowStatus'], 'task_assignment'); // 固定阶段过滤

    await tester.enterText(find.widgetWithText(TextField, '关键词'), '示例');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(queries.length, 2);
    expect(queries.last['flowStatus'], 'task_assignment');
    expect(queries.last['keyword'], '示例');
  });

  testWidgets('keyword 服务端过滤：提交后第二轮 GET 只回匹配行', (tester) async {
    final (dio, adapter) = receiptRig();
    // 单 handler 按 query 条件回包（同路径多次注册是 LIFO 消费，不做队列）
    adapter.onGet('/api/receipts', (server) {
      server.reply(200, (RequestOptions options) {
        final filtered = options.uri.queryParameters['keyword'] == '示例';
        return taskQueueJson([
          receiptInTaskAssignmentJson(
            id: 'r-1',
            overrides: {'projectName': '示例大厦'},
          ),
          if (!filtered)
            receiptInTaskAssignmentJson(
              id: 'r-2',
              assignee: null,
              overrides: {'projectName': '无关工程'},
            ),
        ]);
      });
    });
    await pumpQueue(tester, dio);
    expect(find.textContaining('无关工程'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, '关键词'), '示例');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.textContaining('示例大厦'), findsOneWidget);
    expect(find.textContaining('无关工程'), findsNothing);
  });

  testWidgets('empty 态渲染', (tester) async {
    final (dio, adapter) = receiptRig();
    adapter.onGet(
      '/api/receipts',
      (server) => server.reply(200, taskQueueJson(const [])),
    );
    await pumpQueue(tester, dio);
    expect(find.text('暂无待分配任务'), findsOneWidget);
  });

  testWidgets('网络不可达 → 「无法连接服务器」+ 重试', (tester) async {
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5201'));
    dio.httpClientAdapter = ThrowingAdapter();
    await pumpQueue(tester, dio);
    expect(find.text('无法连接服务器'), findsOneWidget);
    expect(find.text('重试'), findsOneWidget);
  });

  testWidgets('行「安排」按钮 → 安排弹窗开（I02 入口接线）', (tester) async {
    final (dio, adapter) = receiptRig();
    adapter.onGet('/api/receipts', (server) {
      server.reply(200, (RequestOptions options) {
        final isQueue =
            options.uri.queryParameters['flowStatus'] == 'task_assignment';
        return isQueue
            ? taskQueueJson([
                receiptInTaskAssignmentJson(id: 'r-1', assignee: null),
              ])
            : receiptListJson(const []);
      });
    });
    await pumpQueue(tester, dio);
    expect(find.byType(TaskAssignDialog), findsNothing);
    await tester.tap(find.byTooltip('安排'));
    await tester.pumpAndSettle();
    expect(find.byType(TaskAssignDialog), findsOneWidget);
    expect(find.text('安排检测'), findsOneWidget);
  });

  testWidgets(
    '三态过滤：选「分配中」filter=not_yet，「已分配」filter=submitted（2026-12-13 用户令④）',
    (tester) async {
      // fn: M03.F02.I01
      // 队列钉死 flowStatus=task_assignment 不变；三态粗过滤走 filter 参数
      // （同端点生成 API 已支持）。文案按用户令逐字：全部/分配中/已分配
      // （android 正典=全部/未分配/已分配，覆令差异挂账）。
      final (dio, adapter) = receiptRig();
      final queries = <Map<String, String>>[];
      adapter.onGet('/api/receipts', (server) {
        server.reply(200, (RequestOptions options) {
          queries.add(options.uri.queryParameters);
          return taskQueueJson([receiptInTaskAssignmentJson()]);
        });
      });
      await pumpQueue(tester, dio);
      expect(queries.single['flowStatus'], 'task_assignment');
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
      expect(optionTexts, {'全部', '分配中', '已分配'});

      await tester.tap(find.text('分配中').last);
      await tester.pumpAndSettle();
      expect(queries.length, 2);
      expect(queries.last['filter'], 'not_yet');
      expect(queries.last['flowStatus'], 'task_assignment');

      await tester.tap(find.byType(DropdownButtonFormField<String?>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('已分配').last);
      await tester.pumpAndSettle();
      expect(queries.length, 3);
      expect(queries.last['filter'], 'submitted');
      expect(queries.last['flowStatus'], 'task_assignment');
    },
  );

  testWidgets('接样列表 appbar 入口已退役：顶栏无「任务分配」（2026-12-13 用户令②，翻转）', (
    tester,
  ) async {
    final (dio, adapter) = receiptRig();
    adapter.onGet(
      '/api/receipts',
      (server) => server.reply(200, receiptListJson([receiptJson(id: 'r-1')])),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dioProvider.overrideWithValue(dio),
          tokenStoreProvider.overrideWithValue(InMemoryTokenStore()),
          sessionGuardProvider.overrideWithValue(SessionGuard()),
        ],
        child: const MaterialApp(home: ReceiptsListPage()),
      ),
    );
    await tester.pumpAndSettle();
    // 顶栏 IconButton 全撤（WP-B）：列表不再承载队列入口——导航由首页
    // 工作台「任务分配」入口卡承接。
    expect(find.byTooltip('任务分配'), findsNothing);
    expect(find.byType(TaskQueuePage), findsNothing);
  });
}
