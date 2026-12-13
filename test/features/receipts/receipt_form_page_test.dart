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
import 'package:lab_management_system_flutter/core/auth/auth_controller.dart';
import 'package:lab_management_system_flutter/core/auth/auth_state.dart';
import 'package:lab_management_system_flutter/features/receipts/receipt_form_page.dart';
import 'package:lab_management_system_flutter/features/receipts/receipt_providers.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart'
    hide AuthState;

import '../../support/receipt_fixtures.dart';

SampleReceipt receiptExisting() => standardSerializers.deserializeWith(
  SampleReceipt.serializer,
  receiptJson(),
)!;

/// 表单页 rig（Task 5 六断言）：
/// - 会话 dio 挂合同列表/合同详情/接样单 POST；rules dio 挂三源字典 GET。
/// - rules 域 provider 直接 override 假 client（rulesDioProvider 的
///   AuthInterceptor 链不在本批断言面，Task 1 已有专测）。
/// - authControllerProvider override 桩（真 AuthController.build 会读
///   secure storage 平台通道——widget 试面没有）。
class _Rig {
  _Rig({this.sourceDelay = Duration.zero, this.emptyParameters = false}) {
    _init();
  }

  /// 三源字典回包延迟（⑪ sources 未装载窗测试；session 合同面无延迟，
  /// 保证「合同已装载、字典在途」的窗态可钉）。
  final Duration sourceDelay;

  /// parameters 源空（⑬「（无参数）」空文案钉面）。
  final bool emptyParameters;

  void _init() {
    for (final d in [sessionDio, rulesDio]) {
      d.interceptors.add(probe);
    }
    sessionAdapter = DioAdapter(
      dio: sessionDio,
      matcher: const UrlRequestMatcher(),
    );
    rulesAdapter = DioAdapter(
      dio: rulesDio,
      matcher: const UrlRequestMatcher(),
    );
    sessionAdapter
      ..onGet(
        '/api/contracts',
        (server) => server.reply(200, <String, dynamic>{
          'items': [contractJson()],
          'page': 1,
          'pageSize': 200,
          'total': 1,
        }),
      )
      ..onGet(
        '/api/contracts/c-1',
        (server) => server.reply(200, contractJson()),
      )
      ..onPost('/api/receipts', (server) {
        // 计数只认 POST：成功流转后无列表刷新（同屏切 EDIT），但按 method
        // 过滤保持 rig 面 method 无关（UrlRequestMatcher 只比 path）。
        server.reply(200, (RequestOptions options) {
          if (options.method == 'POST') calls++;
          return receiptJson();
        });
      })
      // EDIT 态补拉 receipt 本体（Task 6：create 同屏切 EDIT 后按新 id 拉
      // 一次，样品编号前缀真源；同 id 不重拉）。
      ..onGet(
        '/api/receipts/r-1',
        (server) => server.reply(200, receiptJson()),
      );
    rulesAdapter
      ..onGet(
        '/api/report-names',
        (server) => server.reply(200, _namesBody, delay: sourceDelay),
      )
      ..onGet(
        '/api/inspection/standards',
        (server) => server.reply(200, _standardsBody, delay: sourceDelay),
      )
      ..onGet(
        '/api/inspection/parameters',
        (server) => server.reply(
          200,
          parametersBodyOf(emptyParameters),
          delay: sourceDelay,
        ),
      )
      // 依据/参数候选关联面（⑫ 塌缩钉面）：报告→角色标准（UrlRequestMatcher
      // 只比 path，双角色查询同体——judgment/testing 各得 GB-1）；报告→参数
      // P-1；标准→参数 GB-1↔{P-1,P-2}（并集塌缩一级集）。
      ..onGet(
        '/api/report-names/links/standard',
        (server) => server.reply(200, _stdLinksBody),
      )
      ..onGet(
        '/api/report-names/links/parameter',
        (server) => server.reply(200, _paramLinksBody),
      )
      ..onGet(
        '/api/inspection/links/standard-parameter',
        (server) => server.reply(200, _stdParamLinksBody),
      );

    // overrides 在 pump 内字面量构造（riverpod 3 的 Override 类型不直导出）。
  }

  final sessionDio = Dio(BaseOptions(baseUrl: 'http://localhost:5201'));
  final rulesDio = Dio(BaseOptions(baseUrl: 'http://localhost:5214'));
  final probe = _Probe();
  late final DioAdapter sessionAdapter;
  late final DioAdapter rulesAdapter;
  int calls = 0;

  Future<void> pump(
    WidgetTester tester, {
    bool edit = false,
    NavigatorObserver? navObserver,
    bool settle = true,
  }) async {
    // 分区滚动面字段总高超出默认试面，拉高（旧表单 7 必填同坑；四分区全开
    // 含依据候选墙，2400 保证全部分区可达、免 scrollUntilVisible 时序噪）。
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    // navObserver 面经启动页推入表单（home=表单时 pop 断言退化为平凡真，
    // 「Navigator 无 pop」必须在可 pop 的路由栈上钉）。
    final home = navObserver == null
        ? ReceiptFormPage(existing: edit ? receiptExisting() : null)
        : Scaffold(
            body: Center(
              child: Builder(
                builder: (launchContext) => FilledButton(
                  onPressed: () => Navigator.of(launchContext).push(
                    MaterialPageRoute<void>(
                      // 命名路由：观测面只认表单路由的 pop（选择弹层的
                      // showModalBottomSheet pop 不计）。
                      settings: const RouteSettings(name: 'form'),
                      builder: (_) => ReceiptFormPage(
                        existing: edit ? receiptExisting() : null,
                      ),
                    ),
                  ),
                  child: const Text('打开表单'),
                ),
              ),
            ),
          );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          receiptsApiProvider.overrideWithValue(
            ReceiptsApi(sessionDio, standardSerializers),
          ),
          contractsApiProvider.overrideWithValue(
            ContractsApi(sessionDio, standardSerializers),
          ),
          reportNamesApiProvider.overrideWithValue(
            ReportNamesApi(rulesDio, rules_serializers.standardSerializers),
          ),
          inspectionDictionaryApiProvider.overrideWithValue(
            InspectionDictionaryApi(
              rulesDio,
              rules_serializers.standardSerializers,
            ),
          ),
          authControllerProvider.overrideWith(_StubAuthController.new),
        ],
        child: MaterialApp(navigatorObservers: [?navObserver], home: home),
      ),
    );
    if (settle) {
      await tester.pumpAndSettle();
    }
  }
}

/// Navigator 观测面：表单路由 pop 计数（「create 成功不导航」断言面；
/// 选择弹层的 pop 不计，只认 name='form' 的路由）。
class _NavProbe extends NavigatorObserver {
  int pops = 0;

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (route.settings.name == 'form') pops++;
  }
}

/// 观测面：逐请求记 method/path（零请求/防抖断言）。
class _Probe extends Interceptor {
  final List<({String method, String path})> captured = [];

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    captured.add((method: options.method, path: options.uri.path));
    handler.next(options);
  }
}

class _StubAuthController extends AuthController {
  @override
  AuthState build() => const Authed(userId: 'alice', displayName: '王接收');
}

final Map<String, dynamic> _namesBody = _listBody(<Map<String, dynamic>>[
  <String, dynamic>{
    'code': 'xkkz',
    'name': '普通混凝土试块',
    'sortOrder': 1,
    'createdAt': _now,
    'updatedAt': _now,
  },
], 200);
final Map<String, dynamic> _standardsBody = _listBody(<Map<String, dynamic>>[
  <String, dynamic>{
    'code': 'GB-1',
    'name': 'GB/T 50081-2019',
    'status': 'active',
    'sortOrder': 1,
    'createdAt': _now,
    'updatedAt': _now,
  },
], 200);
final Map<String, dynamic> _parametersBody = _listBody(<Map<String, dynamic>>[
  <String, dynamic>{
    'code': 'P-1',
    'name': '抗压强度',
    'sourceType': 'official',
    'sortOrder': 1,
    'createdAt': _now,
    'updatedAt': _now,
  },
  // P-2 带 unit（label=`name（unit）` 全角括号钉面）：不在报告关联集里——
  // 只在全量层（三级兜底/一级并集）可见，塌缩塌没它即证据。
  <String, dynamic>{
    'code': 'P-2',
    'name': '坍落度',
    'unit': 'mm',
    'sourceType': 'official',
    'sortOrder': 2,
    'createdAt': _now,
    'updatedAt': _now,
  },
], 1000);

/// ⑬（无参数）空文案：参数源空列表。
Map<String, dynamic> parametersBodyOf(bool empty) =>
    empty ? _listBody(<Map<String, dynamic>>[], 1000) : _parametersBody;

final Map<String, dynamic> _stdLinksBody = _listBody(<Map<String, dynamic>>[
  <String, dynamic>{
    'reportNameCode': 'xkkz',
    'inspectionStandardCode': 'GB-1',
    'role': 'JUDGMENT',
  },
  <String, dynamic>{
    'reportNameCode': 'xkkz',
    'inspectionStandardCode': 'GB-1',
    'role': 'TESTING',
  },
], 200);
final Map<String, dynamic> _paramLinksBody = _listBody(<Map<String, dynamic>>[
  <String, dynamic>{'reportNameCode': 'xkkz', 'inspectionParameterCode': 'P-1'},
], 200);
final Map<String, dynamic> _stdParamLinksBody = _listBody(
  <Map<String, dynamic>>[
    <String, dynamic>{
      'inspectionStandardCode': 'GB-1',
      'inspectionParameterCode': 'P-1',
    },
    <String, dynamic>{
      'inspectionStandardCode': 'GB-1',
      'inspectionParameterCode': 'P-2',
    },
  ],
  200,
);
const _now = '2026-12-12T00:00:00Z';

Map<String, dynamic> _listBody(
  List<Map<String, dynamic>> items,
  int pageSize,
) => <String, dynamic>{
  'items': items,
  'page': 1,
  'pageSize': pageSize,
  'total': items.length,
};

/// 今天（UTC 取日，与 VM 同构——测试侧自算期望值）。
String _todayString() {
  final now = DateTime.now();
  final m = now.month.toString().padLeft(2, '0');
  final d = now.day.toString().padLeft(2, '0');
  return '${now.year.toString().padLeft(4, '0')}-$m-$d';
}

Future<void> _selectOption(
  WidgetTester tester,
  Key fieldKey,
  String label,
) async {
  await tester.tap(find.byKey(fieldKey));
  await tester.pumpAndSettle();
  await tester.tap(find.text(label).last);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    '① 合同/报告名称下拉选项来自 contracts/sources，关闭态显 name（// fn: M03.F01.I03）',
    (tester) async {
      // fn: M03.F01.I03
      final rig = _Rig();
      await rig.pump(tester);

      await _selectOption(
        tester,
        const Key('form_contract_select'),
        'HT-001　工程名称甲',
      );
      // 选合同带出六单位只读卡（contractSummary 落位）。
      expect(find.byKey(const Key('form_units_card')), findsOneWidget);

      await _selectOption(tester, const Key('form_report_select'), '普通混凝土试块');
      // 关闭态显 name 非 code（android DropdownField 同构）。
      expect(find.text('普通混凝土试块'), findsWidgets);
    },
  );

  testWidgets('② EDIT 态合同/报告名称两下拉禁用（// fn: M03.F01.I04）', (tester) async {
    // fn: M03.F01.I04
    final rig = _Rig();
    await rig.pump(tester, edit: true);

    await tester.tap(find.byKey(const Key('form_contract_select')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('form_select_sheet')), findsNothing);

    await tester.tap(find.byKey(const Key('form_report_select')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('form_select_sheet')), findsNothing);
  });

  testWidgets('③ 六单位卡渲染 contractSummary，缺失单位显 —（// fn: M03.F01.I04）', (
    tester,
  ) async {
    // fn: M03.F01.I04
    final rig = _Rig();
    await rig.pump(tester, edit: true);

    // contractSummary 从 GET /api/contracts/c-1 带出（loadForEdit）。
    expect(find.byKey(const Key('form_units_card')), findsOneWidget);
    expect(find.text('工程名称甲'), findsOneWidget);
    expect(find.text('委托单位甲'), findsOneWidget);
    expect(find.text('监理单位甲'), findsOneWidget);
    expect(find.text('施工单位甲'), findsOneWidget);
    expect(find.text('见证单位甲'), findsOneWidget);
    // fixture 无 buildingUnit（建设单位）→ 缺失显 —（DetailRow 同款）。
    expect(find.text('—'), findsOneWidget);
  });

  testWidgets('④ 委托日期默认今天（UTC 取日）（// fn: M03.F01.I03）', (tester) async {
    // fn: M03.F01.I03
    final rig = _Rig();
    await rig.pump(tester);

    expect(find.text(_todayString()), findsOneWidget);
  });

  testWidgets('⑤ 必填缺→保存拦下三键错误文案逐字上屏零请求（// fn: M03.F01.I03）', (tester) async {
    // fn: M03.F01.I03
    final rig = _Rig();
    await rig.pump(tester);

    await tester.tap(find.widgetWithText(FilledButton, '保存'));
    await tester.pumpAndSettle();

    expect(find.text('请选择合同'), findsOneWidget);
    expect(find.text('请选择报告名称'), findsOneWidget);
    expect(find.text('委托书编号必填'), findsOneWidget);
    expect(rig.probe.captured.where((r) => r.method == 'POST'), isEmpty);
  });

  testWidgets('⑥ 「接收人」字段不存在（会话派生只读，正典删除）（// fn: M03.F01.I03）', (tester) async {
    // fn: M03.F01.I03
    final rig = _Rig();
    await rig.pump(tester);

    expect(find.text('接收人'), findsNothing);
  });

  testWidgets('⑦ 创建：三键填齐 → POST 捕获；saving 期按钮禁点防抖（// fn: M03.F01.I03）', (
    tester,
  ) async {
    // fn: M03.F01.I03
    final rig = _Rig();
    await rig.pump(tester);

    await _selectOption(
      tester,
      const Key('form_contract_select'),
      'HT-001　工程名称甲',
    );
    await _selectOption(tester, const Key('form_report_select'), '普通混凝土试块');
    await tester.enterText(
      find.widgetWithText(TextFormField, '委托书编号 *'),
      'WT-2026-099',
    );
    await tester.tap(find.widgetWithText(FilledButton, '保存'));
    await tester.pump(); // 在途：saving=true 按钮禁点（文案翻「保存中…」，按 type 取）
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull, reason: 'saving 期保存钮禁点');
    await tester.pump(const Duration(milliseconds: 50));
    expect(rig.calls, 1, reason: 'saving 门拦下第二击');
    await tester.pumpAndSettle();
    expect(rig.calls, 1);
  });

  testWidgets(
    '⑧ create 成功：标题翻「编辑接样单」且 Navigator 零 pop（同屏切 EDIT）（// fn: M03.F01.I03）',
    (tester) async {
      // fn: M03.F01.I03
      // android 正典（ReceiptScreens FormHeaderBar）：标题随 mode 翻转，
      // 不导航——pop 计数必须在可 pop 路由栈上钉（启动页推入）。
      final rig = _Rig();
      final nav = _NavProbe();
      await rig.pump(tester, navObserver: nav);
      await tester.tap(find.text('打开表单'));
      await tester.pumpAndSettle();
      expect(find.text('新建接样单'), findsOneWidget);

      await _selectOption(
        tester,
        const Key('form_contract_select'),
        'HT-001　工程名称甲',
      );
      await _selectOption(tester, const Key('form_report_select'), '普通混凝土试块');
      await tester.enterText(
        find.widgetWithText(TextFormField, '委托书编号 *'),
        'WT-2026-099',
      );
      await tester.tap(find.widgetWithText(FilledButton, '保存'));
      await tester.pumpAndSettle();

      expect(find.text('编辑接样单'), findsOneWidget);
      expect(find.text('新建接样单'), findsNothing);
      expect(nav.pops, 0, reason: 'create 成功同屏切 EDIT，不导航');
      // 路由栈顶仍是表单（推入的那条路由活着，未被替换/弹出）。
      expect(find.byType(ReceiptFormPage), findsOneWidget);
    },
  );

  testWidgets(
    '⑨ EDIT 态补拉 receipt 本体：create 后 GET /api/receipts/{id} 一次（// fn: M03.F01.I03）',
    (tester) async {
      // fn: M03.F01.I03
      // android rememberSampleReceipt 镜像：EDIT 态 id 到位补拉 receipt 本体
      //（样品编号前缀真源，Task 8 样品管理分区挂点）；同 id 不重拉。
      final rig = _Rig();
      await rig.pump(tester);

      await _selectOption(
        tester,
        const Key('form_contract_select'),
        'HT-001　工程名称甲',
      );
      await _selectOption(tester, const Key('form_report_select'), '普通混凝土试块');
      await tester.enterText(
        find.widgetWithText(TextFormField, '委托书编号 *'),
        'WT-2026-099',
      );
      await tester.tap(find.widgetWithText(FilledButton, '保存'));
      await tester.pumpAndSettle();

      final pulls = rig.probe.captured
          .where((r) => r.method == 'GET' && r.path == '/api/receipts/r-1')
          .length;
      expect(pulls, 1, reason: 'create 成功切 EDIT 后按新 id 补拉一次');
    },
  );

  testWidgets('⑩ 保存在途卸载表单：success 流转不触发补拉、无 unhandled 异常（// fn: M03.F01.I03）', (
    tester,
  ) async {
    // fn: M03.F01.I03
    // 评审 Round 1 Important 回归钉：保存后立即返回（pop），POST 在卸载后
    // 才回——VM success 流 onStateChanged 打到已 dispose 的 State 上，补拉
    // 的 ref.read 是 unhandled async 异常源（mounted 门必须是第一道）。
    final rig = _Rig();
    final nav = _NavProbe();
    await rig.pump(tester, navObserver: nav);
    await tester.tap(find.text('打开表单'));
    await tester.pumpAndSettle();

    // 后注册顶掉 rig 默认 POST：delay 1500ms，保证回包落在卸载之后。
    rig.sessionAdapter.onPost(
      '/api/receipts',
      (server) => server.reply(
        200,
        receiptJson(),
        delay: const Duration(milliseconds: 1500),
      ),
    );

    await _selectOption(
      tester,
      const Key('form_contract_select'),
      'HT-001　工程名称甲',
    );
    await _selectOption(tester, const Key('form_report_select'), '普通混凝土试块');
    await tester.enterText(
      find.widgetWithText(TextFormField, '委托书编号 *'),
      'WT-2026-099',
    );
    await tester.tap(find.widgetWithText(FilledButton, '保存'));
    await tester.pump(); // POST 在途
    await tester.pageBack(); // 立即返回（卸载表单路由）
    // 三拍分离（实测指纹）：pageBack 的 tap 与 pop 动画启动同帧——动画要
    // 到下一帧才起跑，先 pump 一帧处理 tap，再 pump 时长走完动画（元素真
    // 卸载，前置断言钉死），最后越过回包时点。回包 delay=1500ms 留足余量。
    await tester.pump(); // 处理 tap：pop 动画启动
    await tester.pump(const Duration(milliseconds: 500)); // 动画完成、元素卸载
    expect(
      find.byType(ReceiptFormPage),
      findsNothing,
      reason: '前置：回包到达前表单元素已卸载',
    );
    await tester.pump(const Duration(milliseconds: 1200)); // 回包落到已卸载 State
    await tester.pumpAndSettle();

    final pulls = rig.probe.captured
        .where((r) => r.method == 'GET' && r.path == '/api/receipts/r-1')
        .length;
    expect(pulls, 0, reason: '卸载后 success 流转不得触发补拉');
  });

  testWidgets('⑪ sources 未装载完→依据分区「来源加载中…」候选墙不渲染保存禁用（// fn: M03.F01.I03）', (
    tester,
  ) async {
    // fn: M03.F01.I03
    final rig = _Rig(sourceDelay: const Duration(seconds: 5));
    // settle=false：字典回包有延迟，pumpAndSettle 会把假时钟推进过回包时点——
    // 手动小步 pump 钉「合同已装载、字典在途」窗态。
    await rig.pump(tester, settle: false);
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('来源加载中…'), findsOneWidget);
    expect(
      find.byType(FilterChip),
      findsNothing,
      reason: 'sources 未装载不渲染候选墙（android BasisSectionContent 同门）',
    );
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull, reason: 'sources 未装载保存禁用');

    await tester.pump(const Duration(seconds: 6)); // 越过字典回包
    await tester.pumpAndSettle();
    expect(find.text('来源加载中…'), findsNothing);
  });

  testWidgets('⑫ 候选墙三级塌缩：报告关联塌缩→勾标准并集塌缩→参数 chip 勾选（// fn: M03.F01.I03）', (
    tester,
  ) async {
    // fn: M03.F01.I03
    final rig = _Rig();
    await rig.pump(tester);

    // 未选报告名称：依据两行空候选 + 三级兜底提示「（未选标准时显示全部）」。
    expect(find.text('（该报告名称未关联标准）'), findsNWidgets(2));
    expect(find.text('检测参数（未选标准时显示全部）'), findsOneWidget);

    await _selectOption(tester, const Key('form_report_select'), '普通混凝土试块');
    await tester.pumpAndSettle();

    // 二级塌缩：reportParamCodes={P-1} → 墙只显 P-1；P-2 塌没；提示翻关联面。
    expect(find.text('（该报告名称未关联标准）'), findsNothing, reason: '报告已关联 GB-1');
    expect(
      find.text('GB-1 GB/T 50081-2019'),
      findsNWidgets(2),
      reason: '依据候选 chip 文案 `code name` 双角色各一',
    );
    expect(find.text('检测参数（未选标准时显示报告关联参数）'), findsOneWidget);
    expect(find.text('抗压强度'), findsOneWidget);
    expect(find.text('坍落度（mm）'), findsNothing, reason: '二级塌缩：P-2 不在报告关联集→不可见');

    // 一级塌缩：勾判定依据 GB-1 → 并集 {P-1,P-2} → 墙出全两枚，提示退位。
    await tester.tap(find.text('GB-1 GB/T 50081-2019').first);
    await tester.pumpAndSettle();
    expect(
      find.text('坍落度（mm）'),
      findsOneWidget,
      reason: '一级塌缩：并集含 P-2（label=name（unit）全角括号）',
    );
    expect(find.text('抗压强度'), findsOneWidget);
    expect(find.textContaining('未选标准'), findsNothing, reason: '并集非空→三态提示退位');

    // 参数 chip 勾选：裸 code 存取落 VM state，FilterChip selected 翻转。
    await tester.tap(find.text('坍落度（mm）'));
    await tester.pumpAndSettle();
    final chip = tester.widget<FilterChip>(
      find.ancestor(
        of: find.text('坍落度（mm）'),
        matching: find.byType(FilterChip),
      ),
    );
    expect(chip.selected, isTrue, reason: '墙 chip 勾选翻转（onToggleParameter）');
  });

  testWidgets('⑬ 参数字典空→墙「（无参数）」空文案（// fn: M03.F01.I03）', (tester) async {
    // fn: M03.F01.I03
    final rig = _Rig(emptyParameters: true);
    await rig.pump(tester);

    expect(find.text('（无参数）'), findsOneWidget);
  });
}
