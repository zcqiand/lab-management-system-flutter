import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:lab_management_system_flutter/core/api/session_guard.dart';
import 'package:lab_management_system_flutter/core/auth/auth_controller.dart';
import 'package:lab_management_system_flutter/core/auth/auth_state.dart';
import 'package:lab_management_system_flutter/core/auth/providers.dart';
import 'package:lab_management_system_flutter/features/receipts/receipts_list_page.dart';
import 'package:lab_management_system_flutter/features/receipts/report_phase_queue_controller.dart';
import 'package:lab_management_system_flutter/features/receipts/report_phase_queue_page.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart'
    hide AuthState;

import '../../fakes/in_memory_token_store.dart';
import '../../support/receipt_fixtures.dart';
import '../../support/task_assignment_fixtures.dart';

/// 固定认证态桩（F03 同款）：有会话身份。
class _AuthedNamedController extends AuthController {
  @override
  AuthState build() => const Authed(userId: 'u-1', displayName: '测试用户');
}

/// 两阶段规格表（树 M03.F05/F06；F07/F08 已废弃——ADR-0059 镜像 2026-12-11）：flowStatus wire 值 / 页标题 / act 端点 /
/// 按钮文案。实现侧查同一形状的表（lib/features/receipts/report_phase_queue_page.dart）。
class _PhaseSpec {
  const _PhaseSpec(
    this.status,
    this.wire,
    this.title,
    this.actPath,
    this.submitLabel,
    this.returnLabel,
  );

  final FlowStatus status;
  final String wire;
  final String title;
  final String actPath;
  final String submitLabel;
  final String returnLabel;
}

const _specs = [
  _PhaseSpec(
    FlowStatus.review,
    'review',
    '报告审核',
    '/api/receipts/review/act',
    '审核通过',
    '退回数据录入',
  ),
  _PhaseSpec(
    FlowStatus.approval,
    'approval',
    '报告批准',
    '/api/receipts/approve/act',
    '批准',
    '退回审核',
  ),
];

void main() {
  Future<void> pumpPhase(
    WidgetTester tester,
    Dio dio,
    _PhaseSpec spec, [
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
        child: MaterialApp(home: ReportPhaseQueuePage(phase: spec.status)),
      ),
    );
    await tester.pumpAndSettle();
  }

  // ---- I01 ×4：各阶段队列固定 flowStatus 查询 + 行渲染 ----

  testWidgets('审核队列固定 flowStatus=review 查询 + 标题（@entry I01 证明）', (
    tester,
  ) async {
    // fn: M03.F05.I01
    final spec = _specs[0];
    String? capturedFlowStatus;
    final (dio, adapter) = receiptRig();
    adapter.onGet('/api/receipts', (server) {
      server.reply(200, (RequestOptions options) {
        capturedFlowStatus = options.uri.queryParameters['flowStatus'];
        return receiptListJson([receiptJson(id: 'r-1', flowStatus: spec.wire)]);
      });
    });
    await pumpPhase(tester, dio, spec);
    expect(capturedFlowStatus, 'review');
    expect(find.text('报告审核'), findsOneWidget);
    expect(find.textContaining('WT-2026-001'), findsOneWidget);
  });

  testWidgets('批准队列固定 flowStatus=approval 查询 + 标题', (tester) async {
    // fn: M03.F06.I01
    final spec = _specs[1];
    String? capturedFlowStatus;
    final (dio, adapter) = receiptRig();
    adapter.onGet('/api/receipts', (server) {
      server.reply(200, (RequestOptions options) {
        capturedFlowStatus = options.uri.queryParameters['flowStatus'];
        return receiptListJson([receiptJson(id: 'r-1', flowStatus: spec.wire)]);
      });
    });
    await pumpPhase(tester, dio, spec);
    expect(capturedFlowStatus, 'approval');
    expect(find.text('报告批准'), findsOneWidget);
    expect(find.textContaining('WT-2026-001'), findsOneWidget);
  });

  testWidgets('审核勾选一行提交：POST review/act body ids/action/operator（I07 证明）', (
    tester,
  ) async {
    // fn: M03.F05.I07
    final spec = _specs[0];
    FlowActionRequest? captured;
    final (dio, adapter) = receiptRig();
    adapter.onGet('/api/receipts', (server) {
      server.reply(
        200,
        receiptListJson([receiptJson(id: 'r-1', flowStatus: spec.wire)]),
      );
    });
    // 只注册本阶段端点：实现若打到别的阶段 act 路径，未注册路由即抛错。
    adapter.onPost(spec.actPath, (server) {
      server.reply(200, (RequestOptions options) {
        captured = standardSerializers.deserializeWith(
          FlowActionRequest.serializer,
          options.data as Map<String, dynamic>,
        )!;
        return [flowActionResultJson('r-1', flowStatus: 'approval')];
      });
    });
    await pumpPhase(tester, dio, spec, [
      authControllerProvider.overrideWith(_AuthedNamedController.new),
    ]);
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, spec.submitLabel));
    await tester.pumpAndSettle();
    expect(captured, isNotNull);
    expect(captured!.ids.toList(), ['r-1']);
    expect(captured!.action, FlowAction.submit);
    expect(captured!.operator_, '测试用户');
  });

  testWidgets('批准勾选一行提交：POST approve/act body ids/action/operator（I05 证明）', (
    tester,
  ) async {
    // fn: M03.F06.I05
    final spec = _specs[1];
    FlowActionRequest? captured;
    final (dio, adapter) = receiptRig();
    adapter.onGet('/api/receipts', (server) {
      server.reply(
        200,
        receiptListJson([receiptJson(id: 'r-1', flowStatus: spec.wire)]),
      );
    });
    adapter.onPost(spec.actPath, (server) {
      server.reply(200, (RequestOptions options) {
        captured = standardSerializers.deserializeWith(
          FlowActionRequest.serializer,
          options.data as Map<String, dynamic>,
        )!;
        return [flowActionResultJson('r-1', flowStatus: 'issuance')];
      });
    });
    await pumpPhase(tester, dio, spec, [
      authControllerProvider.overrideWith(_AuthedNamedController.new),
    ]);
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, spec.submitLabel));
    await tester.pumpAndSettle();
    expect(captured, isNotNull);
    expect(captured!.ids.toList(), ['r-1']);
    expect(captured!.action, FlowAction.submit);
    expect(captured!.operator_, '测试用户');
  });

  // ---- act 行按钮半边 ×2——return 动作打到本阶段端点（2026-12-13 树重排：
  // 旧 I02 错位语义并入 act 行：F05=I07 / F06=I05）----

  testWidgets('审核退回：按钮 return → POST review/act action=return（I07 证明）', (
    tester,
  ) async {
    // fn: M03.F05.I07
    final spec = _specs[0];
    FlowActionRequest? captured;
    final (dio, adapter) = receiptRig();
    adapter.onGet('/api/receipts', (server) {
      server.reply(
        200,
        receiptListJson([receiptJson(id: 'r-1', flowStatus: spec.wire)]),
      );
    });
    adapter.onPost(spec.actPath, (server) {
      server.reply(200, (RequestOptions options) {
        captured = standardSerializers.deserializeWith(
          FlowActionRequest.serializer,
          options.data as Map<String, dynamic>,
        )!;
        return [flowActionResultJson('r-1', flowStatus: 'data_entry')];
      });
    });
    await pumpPhase(tester, dio, spec, [
      authControllerProvider.overrideWith(_AuthedNamedController.new),
    ]);
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, spec.returnLabel));
    await tester.pumpAndSettle();
    expect(captured, isNotNull);
    expect(captured!.ids.toList(), ['r-1']);
    expect(captured!.action, FlowAction.return_);
    expect(captured!.operator_, '测试用户');
  });

  testWidgets('批准驳回：按钮 return → POST approve/act action=return（I05 证明）', (
    tester,
  ) async {
    // fn: M03.F06.I05
    final spec = _specs[1];
    FlowActionRequest? captured;
    final (dio, adapter) = receiptRig();
    adapter.onGet('/api/receipts', (server) {
      server.reply(
        200,
        receiptListJson([receiptJson(id: 'r-1', flowStatus: spec.wire)]),
      );
    });
    adapter.onPost(spec.actPath, (server) {
      server.reply(200, (RequestOptions options) {
        captured = standardSerializers.deserializeWith(
          FlowActionRequest.serializer,
          options.data as Map<String, dynamic>,
        )!;
        return [flowActionResultJson('r-1', flowStatus: 'review')];
      });
    });
    await pumpPhase(tester, dio, spec, [
      authControllerProvider.overrideWith(_AuthedNamedController.new),
    ]);
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, spec.returnLabel));
    await tester.pumpAndSettle();
    expect(captured, isNotNull);
    expect(captured!.ids.toList(), ['r-1']);
    expect(captured!.action, FlowAction.return_);
    expect(captured!.operator_, '测试用户');
  });

  // ---- 横切佐证（不挂 ID）：零勾选全禁 / 422 / acting no-op / appbar 入口 ----

  testWidgets('零勾选：三 act 钮全禁（onPressed==null），不发网络', (tester) async {
    var actCalls = 0;
    final spec = _specs[0];
    final (dio, adapter) = receiptRig();
    adapter.onGet('/api/receipts', (server) {
      server.reply(
        200,
        receiptListJson([receiptJson(id: 'r-1', flowStatus: spec.wire)]),
      );
    });
    adapter.onPost(spec.actPath, (server) {
      server.reply(200, (RequestOptions options) {
        actCalls++;
        return [flowActionResultJson('r-1')];
      });
    });
    await pumpPhase(tester, dio, spec, [
      authControllerProvider.overrideWith(_AuthedNamedController.new),
    ]);
    expect(
      tester
          .widget<TextButton>(find.widgetWithText(TextButton, spec.submitLabel))
          .onPressed,
      isNull,
    );
    expect(
      tester
          .widget<TextButton>(find.widgetWithText(TextButton, spec.returnLabel))
          .onPressed,
      isNull,
    );
    expect(
      tester
          .widget<TextButton>(find.widgetWithText(TextButton, '撤回'))
          .onPressed,
      isNull,
    );
    expect(actCalls, 0);
  });

  testWidgets('422（退回到无前置）→ SnackBar「当前阶段不可退回」，选择保留可重试', (tester) async {
    final spec = _specs[0];
    final (dio, adapter) = receiptRig();
    adapter.onGet('/api/receipts', (server) {
      server.reply(
        200,
        receiptListJson([receiptJson(id: 'r-1', flowStatus: spec.wire)]),
      );
    });
    adapter.onPost(
      spec.actPath,
      (server) => server.reply(422, <String, dynamic>{'message': 'bad'}),
    );
    await pumpPhase(tester, dio, spec, [
      authControllerProvider.overrideWith(_AuthedNamedController.new),
    ]);
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, spec.returnLabel));
    await tester.pumpAndSettle();
    expect(find.text('当前阶段不可退回'), findsOneWidget);
    expect(find.byType(Checkbox), findsOneWidget);
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);
  });

  test('acting 期再调 runAct 是 no-op，网络侧 calls==1', () async {
    var actCalls = 0;
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5201'));
    final adapter = DioAdapter(dio: dio, matcher: const UrlRequestMatcher());
    adapter.onGet('/api/receipts', (server) {
      server.reply(
        200,
        receiptListJson([receiptJson(id: 'r-1', flowStatus: 'review')]),
      );
    });
    adapter.onPost('/api/receipts/review/act', (server) {
      server.reply(200, (RequestOptions options) {
        actCalls++;
        return [flowActionResultJson('r-1')];
      });
    });
    final container = ProviderContainer(
      overrides: [
        dioProvider.overrideWithValue(dio),
        tokenStoreProvider.overrideWithValue(InMemoryTokenStore()),
        sessionGuardProvider.overrideWithValue(SessionGuard()),
        authControllerProvider.overrideWith(_AuthedNamedController.new),
      ],
    );
    addTearDown(container.dispose);
    // autoDispose 无监听即焚（G-4）：listen 挂载保活
    container.listen(
      reportPhaseQueueControllerProvider(FlowStatus.review),
      (_, _) {},
    );
    final c = container.read(
      reportPhaseQueueControllerProvider(FlowStatus.review).notifier,
    );
    await c.load();
    c.toggleSelect('r-1');
    // 不 await 第一个：Acting 同步置位，第二个调用必被拦
    final f1 = c.runAct(FlowAction.submit);
    await c.runAct(FlowAction.submit);
    await f1;
    expect(actCalls, 1);
  });

  testWidgets(
    '审核队列三态过滤：恰三枚（全部/审核中/已审核），选「已审核」filter=submitted（2026-12-13 用户令 WP-E）',
    (tester) async {
      // fn: M03.F05.I04
      // 文案按用户令逐字（android 正典=未审核/已审核，覆令差异挂账）；wire 走
      // 生成 API `filter` 参数，队列钉死 flowStatus=review 不变。
      final spec = _specs[0];
      final (dio, adapter) = receiptRig();
      final queries = <Map<String, String>>[];
      adapter.onGet('/api/receipts', (server) {
        server.reply(200, (RequestOptions options) {
          queries.add(options.uri.queryParameters);
          return receiptListJson([
            receiptJson(id: 'r-1', flowStatus: spec.wire),
          ]);
        });
      });
      await pumpPhase(tester, dio, spec);
      expect(queries.single['flowStatus'], 'review');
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
      expect(optionTexts, {'全部', '审核中', '已审核'});

      await tester.tap(find.text('已审核').last);
      await tester.pumpAndSettle();
      expect(queries.last['filter'], 'submitted');
      expect(queries.last['flowStatus'], 'review');
    },
  );

  testWidgets(
    '批准队列三态过滤：恰三枚（全部/批准中/已批准），选「批准中」filter=not_yet（2026-12-13 用户令 WP-E）',
    (tester) async {
      // fn: M03.F06.I04
      final spec = _specs[1];
      final (dio, adapter) = receiptRig();
      final queries = <Map<String, String>>[];
      adapter.onGet('/api/receipts', (server) {
        server.reply(200, (RequestOptions options) {
          queries.add(options.uri.queryParameters);
          return receiptListJson([
            receiptJson(id: 'r-1', flowStatus: spec.wire),
          ]);
        });
      });
      await pumpPhase(tester, dio, spec);
      expect(queries.single['flowStatus'], 'approval');
      expect(queries.single.containsKey('filter'), isFalse);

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
      expect(optionTexts, {'全部', '批准中', '已批准'});

      await tester.tap(find.text('批准中').last);
      await tester.pumpAndSettle();
      expect(queries.last['filter'], 'not_yet');
      expect(queries.last['flowStatus'], 'approval');
    },
  );

  testWidgets('接样列表 appbar 审核/批准两入口已退役：顶栏无入口 tooltip（2026-12-13 用户令②，翻转）', (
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
    // 顶栏 IconButton 全撤（WP-B）：列表不再承载审核/批准入口——导航由
    // 首页工作台「报告审核/报告批准」入口卡承接。
    expect(find.byType(ReportPhaseQueuePage), findsNothing);
    for (final spec in _specs) {
      expect(find.byTooltip(spec.title), findsNothing);
    }
  });
}
