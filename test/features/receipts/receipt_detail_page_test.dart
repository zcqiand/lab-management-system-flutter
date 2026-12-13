import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:lab_management_system_flutter/core/api/session_guard.dart';
import 'package:lab_management_system_flutter/core/auth/providers.dart';
import 'package:lab_management_system_flutter/features/receipts/receipt_detail_page.dart';
import 'package:lab_management_system_flutter/features/receipts/receipt_form_page.dart';
import 'package:lab_management_system_flutter/features/receipts/receipt_providers.dart';

import '../../fakes/in_memory_token_store.dart';
import '../../fakes/throwing_adapter.dart';
import '../../support/receipt_fixtures.dart';

void main() {
  Future<void> pumpDetail(
    WidgetTester tester,
    Dio dio, {
    String receiptId = 'r-1',
  }) async {
    // 字段表 21 行 + 样品区 + 时间线总高超出默认 800x600 逻辑试面，ListView
    // 视口外子项不进树（sliver 懒装配）——拉高试面让全部区块一次进树。
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final adapter = DioAdapter(dio: dio, matcher: const UrlRequestMatcher());
    adapter.onGet(
      '/api/receipts/r-1',
      (server) => server.reply(200, receiptJson()),
    );
    adapter.onGet(
      '/api/receipts/r-1/history',
      (server) => server.reply(200, [
        historyJson(action: 'submit', at: '2026-10-01T10:00:00'),
        historyJson(
          action: 'withdraw',
          at: '2026-10-01T09:00:00',
          from: 'taskAssignment',
          to: 'receiving',
        ),
      ]),
    );
    adapter.onGet(
      '/api/samples',
      (server) => server.reply(200, samplesListJson([sampleJson()])),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [dioProvider.overrideWithValue(dio)],
        child: MaterialApp(home: ReceiptDetailPage(receiptId: receiptId)),
      ),
    );
  }

  testWidgets('详情字段表 + 样品区渲染（// fn: M03.F09.I01，双挂 M03.F01.I02）', (
    tester,
  ) async {
    // fn: M03.F09.I01
    // fn: M03.F01.I02
    final dio = Dio();
    await pumpDetail(tester, dio);
    await tester.pumpAndSettle();
    expect(find.text('WT-2026-001'), findsOneWidget);
    expect(find.text('示例工程'), findsOneWidget);
    expect(find.text('—'), findsWidgets); // 缺席字段显示 —
    expect(find.text('S-001'), findsOneWidget); // 样品区
  });

  testWidgets('时间线按 at 倒序 + 动作中文标签（// fn: M03.F01.I06，双挂 M03.F09.I02）', (
    tester,
  ) async {
    // fn: M03.F01.I06
    // fn: M03.F09.I02
    final dio = Dio();
    await pumpDetail(tester, dio);
    await tester.pumpAndSettle();
    // 10:00 的 submit 在 09:00 的 withdraw 之前（倒序）。T7 起详情页新增
    // act 按钮组（receiving 阶段渲染「提交/退回/撤回」FilledButton），裸
    // find.text 与时间线同名词撞车（一找多必炸 getTopLeft）——只认时间线
    // ListTile 内的文本。
    final submitTop = tester
        .getTopLeft(
          find.descendant(of: find.byType(ListTile), matching: find.text('提交')),
        )
        .dy;
    final withdrawTop = tester
        .getTopLeft(
          find.descendant(of: find.byType(ListTile), matching: find.text('撤回')),
        )
        .dy;
    expect(submitTop, lessThan(withdrawTop));
    // 页面副标题含操作人（接样中 → 分配中 · alice），用 textContaining 断言
    expect(find.textContaining('接样中 → 分配中'), findsOneWidget);
  });

  testWidgets('加载失败 → 错误态 + 重试（// fn: M03.F01.I06 错误分支）', (tester) async {
    // fn: M03.F01.I06
    // pumpDetail 会挂 DioAdapter 盖掉预装的 ThrowingAdapter，错误分支直接
    // 装配（同 receipts_list_page_test 错误用例形态）。
    final dio = Dio()..httpClientAdapter = ThrowingAdapter();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [dioProvider.overrideWithValue(dio)],
        child: const MaterialApp(home: ReceiptDetailPage(receiptId: 'r-1')),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('无法连接服务器'), findsOneWidget);
    expect(find.text('重试'), findsOneWidget);
  });

  // 「编辑保存成功 → 详情重载」旧回归钉随 receipt_form_controller 退役
  //（表单镜像批 Task 5）：新表单 create/update 成功同屏切 EDIT 不 pop
  //（android 正典）。表单关闭回详情的重载缝已由 Task 6 收口——见下测。
  testWidgets('编辑表单 pop 回详情：详情重载（// fn: M03.F01.I04）', (tester) async {
    // fn: M03.F01.I04
    // Task 6 重载缝收口：编辑表单（existing 进）手动返回时详情按 id 重载
    //（拿到更新后的本体），旧 controller 的 Success-pop 重载链形状回归。
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final dio = Dio();
    final adapter = DioAdapter(dio: dio, matcher: const UrlRequestMatcher());
    final detailGets = <int>[];
    adapter.onGet('/api/receipts/r-1', (server) {
      server.reply(200, (RequestOptions options) {
        detailGets.add(1);
        return receiptJson();
      });
    });
    adapter.onGet(
      '/api/receipts/r-1/history',
      (server) => server.reply(200, [historyJson()]),
    );
    adapter.onGet(
      '/api/samples',
      (server) => server.reply(200, samplesListJson([])),
    );
    // rules 域 dio（表单 sources 装载走独立基址）——无注册路由=匹配即抛，
    // 表单启动装载软失败吞掉（本测只钉 pop 重载缝，不驱动表单流程）。
    final rulesDio = Dio(BaseOptions(baseUrl: 'http://localhost:5214'));
    DioAdapter(dio: rulesDio, matcher: const UrlRequestMatcher());

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dioProvider.overrideWithValue(dio),
          rulesDioProvider.overrideWithValue(rulesDio),
          tokenStoreProvider.overrideWithValue(InMemoryTokenStore()),
          sessionGuardProvider.overrideWithValue(SessionGuard()),
        ],
        child: MaterialApp(home: ReceiptDetailPage(receiptId: 'r-1')),
      ),
    );
    await tester.pumpAndSettle();
    expect(detailGets.length, 1);

    await tester.tap(find.widgetWithText(FilledButton, '编辑接样单'));
    await tester.pumpAndSettle();
    // 表单 EDIT 态推入（existing 进，标题「编辑接样单」）；EDIT 补拉 receipt
    // 本体也打 GET /api/receipts/r-1——pop 重载断言锚推入后的基线计数。
    expect(find.byType(ReceiptFormPage), findsOneWidget, reason: '表单已推入');
    final getsAfterPush = detailGets.length;

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(detailGets.length, getsAfterPush + 1, reason: 'pop 回详情触发按 id 重载');
    expect(find.byType(ReceiptFormPage), findsNothing);
  });
}
