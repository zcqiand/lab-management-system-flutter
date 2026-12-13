import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:lab_management_system_flutter/generated/rules_api/lab_rules_generated.dart'
    hide standardSerializers;
// rules 模型只在 rules 包 serializers 注册，构造须传本包（shared 的解码即空）。
import 'package:lab_management_system_flutter/generated/rules_api/serializers.dart'
    as rules_serializers;
import 'package:lab_management_system_flutter/features/receipts/receipt_form_vm.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart';

import '../../support/receipt_fixtures.dart';

const _fakeToday = '2026-12-13';
const _pathContracts = '/api/contracts/c-1';

/// 观测面：逐请求记 method/path/data（wire 断言 + 零请求断言）。
class _Probe extends Interceptor {
  final List<({String method, String path, Object? data})> captured = [];

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    captured.add((
      method: options.method,
      path: options.uri.path,
      data: options.data,
    ));
    handler.next(options);
  }
}

class _Rig {
  _Rig({
    List<Contract>? contracts,
    UserIdentity? user,
    DateTime Function()? clock,
    Future<Set<String>> Function(String standardCode)? standardParamLinks,
  }) {
    dio.interceptors.add(probe);
    adapter = DioAdapter(dio: dio, matcher: const UrlRequestMatcher());
    adapter
      ..onPost(
        '/api/receipts',
        (server) => server.reply(200, receiptJson(id: 'r-new')),
      )
      ..onPut(
        '/api/receipts/r-1',
        (server) => server.reply(200, receiptJson(id: 'r-1')),
      )
      ..onGet(_pathContracts, (server) => server.reply(200, contractJson()))
      ..onGet('/api/report-names', (server) => server.reply(200, _namesBody))
      ..onGet(
        '/api/inspection/standards',
        (server) => server.reply(200, _standardsBody),
      )
      ..onGet(
        '/api/inspection/parameters',
        (server) => server.reply(200, _parametersBody),
      );
    vm = ReceiptFormVm(
      receiptsApi: ReceiptsApi(dio, standardSerializers),
      contracts: contracts ?? <Contract>[_contract(id: 'c-1')],
      currentUser:
          user ?? const UserIdentity(username: 'alice', displayName: ''),
      clock: clock ?? (() => DateTime.utc(2026, 12, 13)),
      standardParamLinks: standardParamLinks,
    );
  }

  Contract _contract({
    required String id,
    Map<String, Object?> overrides = const {},
  }) => standardSerializers.deserializeWith(
    Contract.serializer,
    contractJson(id: id, overrides: overrides),
  )!;

  final dio = Dio(BaseOptions(baseUrl: 'http://session-host:5201'));
  final probe = _Probe();
  late final DioAdapter adapter;
  late final ReceiptFormVm vm;

  /// edit 回填 fixture：判定两条 + 检测一条 + 参数一条（android
  /// editJsonWithBasis 同形状，复用 receiptJson 必填底座）。
  SampleReceipt editReceipt({Map<String, Object?> overrides = const {}}) =>
      standardSerializers.deserializeWith(
        SampleReceipt.serializer,
        receiptJson(
          id: 'r-1',
          overrides: <String, Object?>{
            'judgmentBasis': <String>['GB-1', 'GB-2'],
            'testingBasis': <String>['GB-3'],
            'testParameters': <String>['P-1'],
            'retestMode': 'double',
            'remark': '加急',
            'samplingLocation': '工地现场',
            'witness': '王五',
            'witnessPhone': '13900000000',
            'inspector': '李四',
            'inspectorPhone': '13800000000',
            ...overrides,
          },
        ),
      )!;

  /// wire 体归一：拦截器侧 data 可能是 Map（StandardJsonPlugin）也可能
  /// 是 JSON string（dio 变换层），两种形状都收。
  Map<String, dynamic> bodyOf(Object? data) => data is String
      ? jsonDecode(data) as Map<String, dynamic>
      : data! as Map<String, dynamic>;

  /// 最小合法填单（android fillMinimum 同构）。
  void fillMinimum() {
    vm.onContractSelected('c-1');
    vm.onReportNameSelected('RN-1');
    vm.onFieldChange('commissionCode', 'WT-2026-001');
  }

  /// 轮询等异步段落（并集装载在 toggle 内 fire-and-forget）。
  Future<void> until(bool Function() cond) async {
    for (var i = 0; i < 200 && !cond(); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
  }
}

final Map<String, dynamic> _namesBody = _listBody(<Map<String, dynamic>>[
  <String, dynamic>{
    'code': 'RN-1',
    'name': '抗压',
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
], 1000);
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

void main() {
  test(
    'create 初始默认值：委托日期=今天(UTC 取日) 样品来源/检测类别/复验方式=固定首项（// fn: M03.F01.I03）',
    () {
      // fn: M03.F01.I03
      final rig = _Rig();
      final s = rig.vm.state;
      expect(s.mode, ReceiptFormMode.create);
      expect(s.commissionDate, _fakeToday, reason: '委托日期默认今天（clock UTC 取日）');
      expect(s.sampleSource, '施工送检');
      expect(s.testCategory, '委托检验');
      expect(s.retestMode, RetestMode.none);
      expect(s.errors, isEmpty);
      expect(s.saving, isFalse);
      expect(s.loadFailed, isFalse);
    },
  );

  test('loadSources 接线：Task 3 三源快照落 VM state（// fn: M03.F01.I03）', () async {
    // fn: M03.F01.I03
    final rig = _Rig();
    expect(rig.vm.state.sources, isNull, reason: '装载前 sources 未就位');

    await rig.vm.loadSources(
      ReportNamesApi(rig.dio, rules_serializers.standardSerializers),
      InspectionDictionaryApi(rig.dio, rules_serializers.standardSerializers),
    );

    final sources = rig.vm.state.sources!;
    expect(sources.failed, isFalse);
    expect(sources.reportNames.map((r) => r.code), <String>['RN-1']);
    expect(sources.standards.map((s) => s.code), <String>['GB-1']);
    expect(sources.parameters.map((p) => p.code), <String>['P-1']);
  });

  test('create 省键编码：可选文本 trim 空→null/三列表空→null/receivedBy displayName 空串回退 username（// fn: M03.F01.I03）', () async {
    // fn: M03.F01.I03
    final rig = _Rig(
      user: const UserIdentity(username: 'alice', displayName: ''),
    );
    rig.fillMinimum();
    rig.vm.onFieldChange('commissionCode', '  WT-2026-001  '); // trim 面
    rig.vm.onToggleParameter('P-1'); // 一列表非空：在场集里多一员

    await rig.vm.submitCreate();

    final post = rig.probe.captured.singleWhere((r) => r.method == 'POST');
    expect(post.path, '/api/receipts');
    final body = rig.bodyOf(post.data);
    expect(
      body['receivedBy'],
      'alice',
      reason: 'displayName 空串必须回退 username（ifEmpty 链，禁空串兜底）',
    );
    expect(body['commissionCode'], 'WT-2026-001', reason: '委托编号 trim');
    const expectedPresent = <String>{
      'contractId',
      'commissionCode',
      'commissionDate',
      'categoryCode',
      'receivedBy',
      'sampleSource',
      'testCategory',
      'retestMode',
      'projectName',
      'clientUnit',
      'supervisorUnit',
      'constructionUnit',
      'witnessUnit',
      'witness',
      'witnessPhone',
      'inspector',
      'inspectorPhone',
      'testParameters',
    };
    const expectedAbsent = <String>{
      'buildingUnit',
      'samplingLocation',
      'remark',
      'judgmentBasis',
      'testingBasis',
      'commissionRegisterCode',
      'commissionRegisterDate',
      'testEnvironment',
      'mainEquipment',
      'testOperator',
      'testStartDate',
      'testEndDate',
      'originalRecordNo',
    };
    expect(
      body.keys.toSet().containsAll(expectedPresent),
      isTrue,
      reason: '在场键缺失：${expectedPresent.difference(body.keys.toSet())}',
    );
    expect(
      body.keys.toSet().intersection(expectedAbsent),
      isEmpty,
      reason: '空可选键必须省键：${body.keys.toSet().intersection(expectedAbsent)}',
    );
  });

  test('create receivedBy：displayName 非空直接用显示名（// fn: M03.F01.I03）', () async {
    // fn: M03.F01.I03
    final rig = _Rig(
      user: const UserIdentity(username: 'alice', displayName: '张三'),
    );
    rig.fillMinimum();

    await rig.vm.submitCreate();

    final post = rig.probe.captured.singleWhere((r) => r.method == 'POST');
    expect(
      rig.bodyOf(post.data)['receivedBy'],
      '张三',
      reason: 'displayName 非空直接用显示名',
    );
  });

  test('必填缺→errors 三键文案逐字且零请求；单缺两键只标两键仍零请求（// fn: M03.F01.I03）', () async {
    // fn: M03.F01.I03
    final rig = _Rig();
    final done = await rig.vm.submitCreate();
    expect(done.errors, <String, String>{
      'contractId': '请选择合同',
      'categoryCode': '请选择报告名称',
      'commissionCode': '委托书编号必填',
    }, reason: '三必填全空→errors 三键文案逐字');
    expect(done.saving, isFalse);
    expect(rig.probe.captured, isEmpty, reason: '校验失败不许打端点');
    expect(rig.vm.state.errors, done.errors, reason: 'errors 同步进 state');

    final rig2 = _Rig();
    rig2.vm.onFieldChange('commissionCode', 'WT-2026-001');
    final done2 = await rig2.vm.submitCreate();
    expect(done2.errors.keys, <String>{
      'contractId',
      'categoryCode',
    }, reason: '已填键不再标错');
    expect(rig2.probe.captured, isEmpty, reason: '两缺键情形同样提前返回，不打端点');
  });

  test('create 成功→同屏切 EDIT receiptId=响应 id saving 复位 loadFailed 清（// fn: M03.F01.I03）', () async {
    // fn: M03.F01.I03
    final rig = _Rig();
    rig.fillMinimum();

    final done = await rig.vm.submitCreate();

    expect(done.mode, ReceiptFormMode.edit, reason: 'create 成功同屏流转编辑态（不导航）');
    expect(done.receiptId, 'r-new', reason: 'receiptId=响应 id');
    expect(done.saving, isFalse);
    expect(done.loadFailed, isFalse);
    expect(rig.vm.state.mode, ReceiptFormMode.edit, reason: 'state 同步流转');
    final post = rig.probe.captured.singleWhere((r) => r.method == 'POST');
    expect(
      rig.bodyOf(post.data)['commissionDate'],
      _fakeToday,
      reason: '默认委托日期上 wire',
    );
  });

  test('edit loadForEdit 全字段回填+contractSummary 按 contractId 带出（// fn: M03.F01.I04）', () async {
    // fn: M03.F01.I04
    final rig = _Rig();

    await rig.vm.loadForEdit(
      rig.editReceipt(),
      ContractsApi(rig.dio, standardSerializers),
    );

    final s = rig.vm.state;
    expect(s.mode, ReceiptFormMode.edit);
    expect(s.receiptId, 'r-1');
    expect(s.contractId, 'c-1');
    expect(s.categoryCode, 'xkkz', reason: '报告名称回填');
    expect(s.commissionCode, 'WT-2026-001');
    expect(s.commissionDate, '2026-10-01');
    expect(s.sampleSource, '见证取样');
    expect(s.testCategory, '常规');
    expect(s.retestMode, RetestMode.double_);
    expect(s.samplingLocation, '工地现场');
    expect(s.witness, '王五');
    expect(s.witnessPhone, '13900000000');
    expect(s.inspector, '李四');
    expect(s.inspectorPhone, '13800000000');
    expect(s.judgmentBasis, <String>['GB-1', 'GB-2']);
    expect(s.testingBasis, <String>['GB-3']);
    expect(s.testParameters, <String>['P-1']);
    expect(s.remark, '加急');
    expect(
      s.contractSummary?.id,
      'c-1',
      reason: 'contractSummary 按 contractId 带出',
    );
    expect(s.loadFailed, isFalse);
    expect(
      rig.probe.captured.where(
        (r) => r.method == 'GET' && r.path == _pathContracts,
      ),
      isNotEmpty,
      reason: 'contractSummary 走 GET /api/contracts/{id}',
    );
  });

  test('loadForEdit commissionDate 空串→今天（UTC 取日构造，禁裸 toUtc 翻日）（// fn: M03.F01.I04）', () async {
    // fn: M03.F01.I04
    // 假时钟取本地凌晨 2 点（本机 +8）：裸 .toUtc() 会翻到前一天（2026-12-12），
    // 正典 UTC 取日（DateTime.utc(y, m, d) 构造）落 2026-12-13。
    final rig = _Rig(clock: (() => DateTime(2026, 12, 13, 2, 0)));

    await rig.vm.loadForEdit(
      rig.editReceipt(overrides: <String, Object?>{'commissionDate': ''}),
      ContractsApi(rig.dio, standardSerializers),
    );

    expect(
      rig.vm.state.commissionDate,
      _fakeToday,
      reason: '空串委托日期落今天（UTC 取日，禁裸 .toUtc()——+8 时区裸转换翻日）',
    );
  });

  test(
    'loadForEdit 合同带出失败→loadFailed=true 字段仍回填表单可用（// fn: M03.F01.I04）',
    () async {
      // fn: M03.F01.I04
      final rig = _Rig();
      // UrlRequestMatcher 只比 path：后注册顶掉前者，重挂合同路由 500。
      rig.adapter.onGet(
        _pathContracts,
        (server) => server.reply(500, <String, dynamic>{
          'code': 'INTERNAL',
          'message': 'boom',
        }),
      );

      await rig.vm.loadForEdit(
        rig.editReceipt(),
        ContractsApi(rig.dio, standardSerializers),
      );

      final s = rig.vm.state;
      expect(s.loadFailed, isTrue, reason: '带出失败必须 loadFailed=true');
      expect(s.contractSummary, isNull);
      expect(s.commissionCode, 'WT-2026-001', reason: '字段仍回填——表单仍可用');
      expect(s.judgmentBasis, <String>['GB-1', 'GB-2'], reason: '列表字段照常回填');
    },
  );

  test('onContractSelected 四联系人覆写两态：witness 恒覆写，contract null 字段不覆写现值（// fn: M03.F01.I03）', () async {
    // fn: M03.F01.I03
    Contract c(String id, Map<String, Object?> overrides) =>
        standardSerializers.deserializeWith(
          Contract.serializer,
          contractJson(id: id, overrides: overrides),
        )!;
    final rig = _Rig(
      contracts: <Contract>[
        c('c-full', const {}),
        c('c-sparse', const {
          'witnessPhone': null,
          'inspectionPerson': null,
          'inspectionPhone': null,
        }),
      ],
    );

    rig.vm.onContractSelected('c-full');
    var s = rig.vm.state;
    expect(s.contractId, 'c-full');
    expect(s.witness, '王五', reason: '见证人恒覆写');
    expect(s.witnessPhone, '13900000000', reason: '见证人电话覆写');
    expect(s.inspector, '李四', reason: 'contract.inspectionPerson → 送检人');
    expect(
      s.inspectorPhone,
      '13800000000',
      reason: 'contract.inspectionPhone → 送检人电话',
    );
    expect(
      s.contractSummary?.id,
      'c-full',
      reason: 'contractSummary 带出选中合同（六单位卡真源）',
    );

    // 手改送检人后换选 null 字段合同：null 不覆写现值，非 null 覆写
    rig.vm.onFieldChange('inspector', '手改人');
    rig.vm.onContractSelected('c-sparse');
    s = rig.vm.state;
    expect(s.contractId, 'c-sparse');
    expect(s.inspector, '手改人', reason: 'contract.inspectionPerson=null 不覆写现值');
    expect(
      s.inspectorPhone,
      '13800000000',
      reason: 'contract.inspectionPhone=null 不清现值',
    );
    expect(s.witness, '王五', reason: '非 null 见证人照常覆写');
    expect(s.witnessPhone, '13900000000', reason: '非 null 见证人电话照常覆写');
    expect(s.contractSummary?.inspectionPerson, isNull);
    expect(s.contractSummary?.id, 'c-sparse', reason: 'contractSummary 随换选切换');
  });

  test(
    'onReportNameSelected 清空链：categoryCode 落值+三列表/并集塌缩全清（// fn: M03.F01.I03）',
    () async {
      // fn: M03.F01.I03
      final rig = _Rig(
        standardParamLinks: (code) async =>
            code == 'GB-1' ? <String>{'P-1'} : <String>{},
      );
      rig.vm.onReportNameSelected('RN-1');
      rig.vm.onToggleBasis('JUDGMENT', 'GB-1');
      rig.vm.onToggleBasis('JUDGMENT', 'GB-2');
      rig.vm.onToggleBasis('TESTING', 'GB-3');
      rig.vm.onToggleParameter('P-1');
      await rig.until(() => rig.vm.state.selectedParamCodes.isNotEmpty);
      var s = rig.vm.state;
      expect(s.categoryCode, 'RN-1', reason: '前置：报告名称已选');
      expect(s.judgmentBasis, <String>['GB-1', 'GB-2'], reason: '前置：判定依据已勾两');
      expect(s.testingBasis, <String>['GB-3'], reason: '前置：检测依据已勾');
      expect(s.testParameters, <String>['P-1'], reason: '前置：参数已勾一');
      expect(s.selectedParamCodes, <String>{'P-1'}, reason: '前置：并集塌缩已落位');

      rig.vm.onReportNameSelected('RN-2');
      s = rig.vm.state;
      expect(s.categoryCode, 'RN-2');
      expect(s.judgmentBasis, isEmpty, reason: '判定依据清空');
      expect(s.testingBasis, isEmpty, reason: '检测依据清空');
      expect(s.testParameters, isEmpty, reason: '检测参数清空');
      expect(s.selectedParamCodes, isEmpty, reason: '并集同步清=墙立即回报告关联层');
    },
  );

  test('edit submitUpdate 走 PUT 省键键集钉死（// fn: M03.F01.I04）', () async {
    // fn: M03.F01.I04
    final rig = _Rig();
    // android Minor-8 fixture 同形状：无四联系人/取样地点/备注——回填 null→
    // state 空串→trim 空落 null 省键，缺席集才钉得住。
    await rig.vm.loadForEdit(
      rig.editReceipt(
        overrides: <String, Object?>{
          'witness': null,
          'witnessPhone': null,
          'inspector': null,
          'inspectorPhone': null,
          'samplingLocation': null,
          'remark': null,
        },
      ),
      ContractsApi(rig.dio, standardSerializers),
    );
    rig.vm.onFieldChange('commissionCode', 'WT-2026-011');

    final done = await rig.vm.submitUpdate();

    final put = rig.probe.captured.singleWhere((r) => r.method == 'PUT');
    expect(
      put.path,
      '/api/receipts/r-1',
      reason: 'edit 走 PUT /api/receipts/{id}',
    );
    final body = rig.bodyOf(put.data);
    const expectedPresent = <String>{
      'contractId',
      'commissionCode',
      'commissionDate',
      'categoryCode',
      'projectName',
      'clientUnit',
      'supervisorUnit',
      'constructionUnit',
      'witnessUnit',
      'receivedBy',
      'sampleSource',
      'testCategory',
      'retestMode',
      'judgmentBasis',
      'testingBasis',
      'testParameters',
    };
    const expectedAbsent = <String>{
      'commissionRegisterCode',
      'commissionRegisterDate',
      'buildingUnit',
      'samplingLocation',
      'remark',
      'witness',
      'witnessPhone',
      'inspector',
      'inspectorPhone',
      'testEnvironment',
      'mainEquipment',
      'testOperator',
      'testStartDate',
      'testEndDate',
      'originalRecordNo',
    };
    expect(
      body.keys.toSet().containsAll(expectedPresent),
      isTrue,
      reason: '在场键缺失：${expectedPresent.difference(body.keys.toSet())}',
    );
    expect(
      body.keys.toSet().intersection(expectedAbsent),
      isEmpty,
      reason:
          '空可选键必须省键（fixture 无四联系人→trim 空落 null 省键）：'
          '${body.keys.toSet().intersection(expectedAbsent)}',
    );
    expect(body['commissionCode'], 'WT-2026-011', reason: '手改值上 wire');
    expect(done.mode, ReceiptFormMode.edit, reason: 'update 成功保持 EDIT 态');
    expect(done.saving, isFalse);
  });

  test('selectedParamCodes 回填触发装载与手选同一触发链（// fn: M03.F01.I04）', () async {
    // fn: M03.F01.I04
    // android 塌缩对齐批钉面：编辑重进=回填即塌缩，回填（loadForEdit）与
    // 手选（onToggleBasis）走**同一条** seam 触发链，落位形状一致。
    final called = <String>[];
    Future<Set<String>> seam(String code) async {
      called.add(code);
      return <String>{'P-$code'};
    }

    final rig = _Rig(standardParamLinks: seam);
    await rig.vm.loadForEdit(
      rig.editReceipt(),
      ContractsApi(rig.dio, standardSerializers),
    );
    await rig.until(() => rig.vm.state.selectedParamCodes.isNotEmpty);

    final backfillCodes = Set<String>.of(called);
    expect(rig.vm.state.selectedParamCodes, <String>{
      'P-GB-1',
      'P-GB-2',
      'P-GB-3',
    }, reason: '回填即并集装载（GB-1/GB-2/GB-3 三标准跨组去重并集）');

    called.clear();
    final rig2 = _Rig(standardParamLinks: seam);
    rig2.fillMinimum();
    rig2.vm.onToggleBasis('JUDGMENT', 'GB-1');
    rig2.vm.onToggleBasis('JUDGMENT', 'GB-2');
    rig2.vm.onToggleBasis('TESTING', 'GB-3');
    await rig2.until(() => rig2.vm.state.selectedParamCodes.isNotEmpty);

    expect(
      Set<String>.of(called),
      backfillCodes,
      reason: '手选与回填命中同一 seam 集合（同一触发链）',
    );
    expect(
      rig2.vm.state.selectedParamCodes,
      rig.vm.state.selectedParamCodes,
      reason: '同触发链同落位形状',
    );
  });

  test('两 basis 先后改→只有后者落位（快照防旧响应覆盖）（// fn: M03.F01.I03）', () async {
    // fn: M03.F01.I03
    // toggle=增删语义，第二次 toggle 后 basis=[GB-1,GB-2]；第一笔装载
    // （basis=[GB-1]）慢回、第二笔快回——旧响应后到必须被快照比对拦下。
    final slowFirst = Completer<void>();
    var seamCalls = 0;
    final rig = _Rig(
      standardParamLinks: (code) async {
        seamCalls++;
        if (seamCalls == 1) {
          await slowFirst.future; // 第一笔（basis=[GB-1]）慢回
          return <String>{'P-1'};
        }
        return <String>{'P-2'}; // 后续全快
      },
    );
    rig.vm.onToggleBasis('JUDGMENT', 'GB-1'); // 第一笔在途（慢）
    rig.vm.onToggleBasis('JUDGMENT', 'GB-2'); // basis 再变（快）
    await rig.until(() => rig.vm.state.selectedParamCodes.contains('P-2'));
    expect(rig.vm.state.selectedParamCodes, <String>{
      'P-2',
    }, reason: '前置：后者落位（旧 basis=[GB-1] 的 {P-1} 未掺入）');

    slowFirst.complete(); // 旧响应后到
    for (var i = 0; i < 10; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    expect(rig.vm.state.selectedParamCodes, <String>{
      'P-2',
    }, reason: '旧响应（basis=[GB-1]→{P-1}）落位前快照比对 basis 已再变→不得覆写新状态');
  });

  test('单标准失败→该组空集计不吞其余并集；唯一标准失败→空集不炸（// fn: M03.F01.I03）', () async {
    // fn: M03.F01.I03
    final rig = _Rig(
      standardParamLinks: (code) async {
        if (code == 'GB-2') {
          throw DioException(requestOptions: RequestOptions(path: '/x'));
        }
        return <String>{'P-1'};
      },
    );
    rig.vm.onToggleBasis('JUDGMENT', 'GB-1');
    rig.vm.onToggleBasis('JUDGMENT', 'GB-2');
    await rig.until(() => rig.vm.state.selectedParamCodes.isNotEmpty);
    expect(rig.vm.state.selectedParamCodes, <String>{
      'P-1',
    }, reason: '单标准失败按空组计，不吞其余标准的并集');

    final rig2 = _Rig(
      standardParamLinks: (code) async =>
          throw DioException(requestOptions: RequestOptions(path: '/x')),
    );
    rig2.vm.onToggleBasis('JUDGMENT', 'GB-1');
    for (var i = 0; i < 10; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    expect(
      rig2.vm.state.selectedParamCodes,
      isEmpty,
      reason: '唯一标准失败→空集，VM 不外抛不炸',
    );
  });
}
