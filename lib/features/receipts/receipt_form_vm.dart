import 'package:built_collection/built_collection.dart';

import 'package:lab_management_system_flutter/generated/rules_api/lab_rules_generated.dart'
    hide standardSerializers;
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart';

import 'param_candidates.dart';
import 'receipt_form_sources.dart';

/// 表单当前用户身份（receivedBy 真源，从登录态装配，android
/// `ui/ReceiptFormViewModel.kt` UserIdentity 镜像）：displayName 允许空串——
/// receivedBy 走 `displayName.isEmpty ? username : displayName` 回退链
///（**禁空串兜底**：?? 兜不住空串，saas 无显示名会把空串写进接样单，
/// web 2026-09-23 同坑）。
class UserIdentity {
  const UserIdentity({required this.username, required this.displayName});

  final String username;
  final String displayName;
}

/// 表单模式：create 新建；edit 编辑（含 create 成功后的同屏流转）。
enum ReceiptFormMode { create, edit }

/// 必填三键错误文案（web 正典逐字；Task 5 UI 直接上屏）。
const Map<String, String> receiptFormErrorMessages = <String, String>{
  'contractId': '请选择合同',
  'categoryCode': '请选择报告名称',
  'commissionCode': '委托书编号必填',
};

/// 接样单表单全量状态（android `ReceiptFormUiState` 镜像，17 字段不能少）。
/// errors 键∈{contractId, categoryCode, commissionCode}，值为逐字文案。
/// contractSummary=选中合同（生成 Contract 模型，六单位只读卡 +
/// projectName/clientUnit 随单落库真源；编辑态 loadForEdit 按 contractId
/// 从 ContractsApi 带出）。sources=三源字典快照（Task 3 装载）。
class ReceiptFormState {
  const ReceiptFormState({
    this.mode = ReceiptFormMode.create,
    this.receiptId,
    this.contractId = '',
    this.categoryCode = '',
    this.commissionCode = '',
    this.commissionDate = '',
    this.sampleSource = '施工送检',
    this.testCategory = '委托检验',
    this.retestMode = RetestMode.none,
    this.samplingLocation = '',
    this.witness = '',
    this.witnessPhone = '',
    this.inspector = '',
    this.inspectorPhone = '',
    this.judgmentBasis = const <String>[],
    this.testingBasis = const <String>[],
    this.testParameters = const <String>[],
    this.selectedParamCodes = const <String>{},
    this.remark = '',
    this.contractSummary,
    this.errors = const <String, String>{},
    this.saving = false,
    this.loadFailed = false,
    this.sources,
  });

  final ReceiptFormMode mode;
  final String? receiptId;
  final String contractId;
  final String categoryCode;
  final String commissionCode;
  final String commissionDate;
  final String sampleSource;
  final String testCategory;
  final RetestMode retestMode;
  final String samplingLocation;
  final String witness;
  final String witnessPhone;
  final String inspector;
  final String inspectorPhone;
  final List<String> judgmentBasis;
  final List<String> testingBasis;
  final List<String> testParameters;

  /// 选中标准并集的参数 code 集（墙塌缩过滤第一优先级；android
  /// 2026-12-13 塌缩对齐批收进 VM 同构）。
  final Set<String> selectedParamCodes;
  final String remark;
  final Contract? contractSummary;
  final Map<String, String> errors;
  final bool saving;
  final bool loadFailed;
  final ReceiptFormSources? sources;

  ReceiptFormState copyWith({
    ReceiptFormMode? mode,
    String? receiptId,
    String? contractId,
    String? categoryCode,
    String? commissionCode,
    String? commissionDate,
    String? sampleSource,
    String? testCategory,
    RetestMode? retestMode,
    String? samplingLocation,
    String? witness,
    String? witnessPhone,
    String? inspector,
    String? inspectorPhone,
    List<String>? judgmentBasis,
    List<String>? testingBasis,
    List<String>? testParameters,
    Set<String>? selectedParamCodes,
    String? remark,
    Contract? contractSummary,
    Map<String, String>? errors,
    bool? saving,
    bool? loadFailed,
    ReceiptFormSources? sources,
  }) => ReceiptFormState(
    mode: mode ?? this.mode,
    receiptId: receiptId ?? this.receiptId,
    contractId: contractId ?? this.contractId,
    categoryCode: categoryCode ?? this.categoryCode,
    commissionCode: commissionCode ?? this.commissionCode,
    commissionDate: commissionDate ?? this.commissionDate,
    sampleSource: sampleSource ?? this.sampleSource,
    testCategory: testCategory ?? this.testCategory,
    retestMode: retestMode ?? this.retestMode,
    samplingLocation: samplingLocation ?? this.samplingLocation,
    witness: witness ?? this.witness,
    witnessPhone: witnessPhone ?? this.witnessPhone,
    inspector: inspector ?? this.inspector,
    inspectorPhone: inspectorPhone ?? this.inspectorPhone,
    judgmentBasis: judgmentBasis ?? this.judgmentBasis,
    testingBasis: testingBasis ?? this.testingBasis,
    testParameters: testParameters ?? this.testParameters,
    selectedParamCodes: selectedParamCodes ?? this.selectedParamCodes,
    remark: remark ?? this.remark,
    contractSummary: contractSummary ?? this.contractSummary,
    errors: errors ?? this.errors,
    saving: saving ?? this.saving,
    loadFailed: loadFailed ?? this.loadFailed,
    sources: sources ?? this.sources,
  );
}

/// 接样单表单 VM（android `ui/ReceiptFormViewModel.kt` 逐函数镜像）：17 字段
/// 状态机 + 默认值策略 + 合同预填 + 省键提交 + create→edit 同屏流转。
/// 默认值：委托日期=今天（clock 可注入假今天，UTC 取日——`DateTime.utc(y, m, d)`
/// 构造，禁裸 `.toUtc()` ±8 时区翻日）；样品来源/检测类别/复验方式=固定首项；
/// 选合同预填四联系人。
///
/// 提交编码（2026-12-12 二次裁定「以 nextjs 为主」）：可选文本 trim 后空→null
/// （省键由生成 serializer null 字段不落键兜底，后端语义=保持旧值——web
/// 「清不掉已填字段」是正典行为）；三列表空→null；receivedBy=
/// displayName 空串回退 username；projectName/clientUnit 取 contractSummary
/// 现值随单落库；必填缺→errors 非空不提交。create 成功→state 切 edit +
/// receiptId=新 id（同屏流转，不导航——Task 6 UI 接线）。
///
/// 网络缝：生成 ReceiptsApi/ContractsApi（端点/DTO 只认 lib/generated/）经
/// 方法 await 异步执行；api/contracts/clock/standardParamLinks 均可注入。
/// loadFailed=最后一笔 load/submit 网络失败（屏层据渲染错误条，下笔成功即清）。
class ReceiptFormVm {
  ReceiptFormVm({
    required ReceiptsApi receiptsApi,
    required List<Contract> contracts,
    required UserIdentity currentUser,
    DateTime Function()? clock,
    Future<Set<String>> Function(String standardCode)? standardParamLinks,
    void Function(ReceiptFormState state)? onStateChanged,
  }) : _api = receiptsApi,
       _contractList = contracts,
       _identity = currentUser,
       _clock = clock ?? DateTime.now,
       _standardParamLinks =
           standardParamLinks ?? ((String _) async => <String>{}),
       _onUpdate = onStateChanged,
       _state = ReceiptFormState(
         commissionDate: _todayString(clock ?? DateTime.now),
       );

  final ReceiptsApi _api;
  final List<Contract> _contractList;
  final UserIdentity _identity;
  final DateTime Function() _clock;

  /// 选中标准→参数 code 集装载缝（rules 域参数字典；屏层装配 client 注入，
  /// web 弹窗自持同构）。默认空集（Task 7 装配真字典面）。
  final Future<Set<String>> Function(String standardCode) _standardParamLinks;
  final void Function(ReceiptFormState state)? _onUpdate;

  ReceiptFormState _state;
  ReceiptFormState get state => _state;

  void _update(ReceiptFormState s) {
    _state = s;
    _onUpdate?.call(s);
  }

  /// 今天（UTC 取日）：取 clock 的本地日历 y/m/d 用 `DateTime.utc` 构造——
  /// 保住用户选的日期语义；裸 `.toUtc()` 在 +8 时区凌晨会翻日（SKILL 纪律）。
  static String _todayString(DateTime Function() clock) {
    final now = clock();
    final today = DateTime.utc(now.year, now.month, now.day);
    final m = today.month.toString().padLeft(2, '0');
    final d = today.day.toString().padLeft(2, '0');
    return '${today.year.toString().padLeft(4, '0')}-$m-$d';
  }

  /// 三源字典装载（Task 3 loadReceiptFormSources，android core 同构）：
  /// 快照落 state.sources（sources 未装载前依据分区由屏层门控 loading）。
  Future<void> loadSources(
    ReportNamesApi reportNamesApi,
    InspectionDictionaryApi dictionaryApi,
  ) async {
    final sources = await loadReceiptFormSources(reportNamesApi, dictionaryApi);
    _update(_state.copyWith(sources: sources));
  }

  /// EDIT 入口（屏层先 GET 单，再把 receipt 交给 VM 回填；android loadForEdit
  /// 自拉单的编排缝在屏层，VM 只管回填）：全字段回填 + contractSummary 按
  /// contractId 从 ContractsApi 带出（六单位卡同源）。带出失败→loadFailed=true
  /// （表单仍可用，web 容错同款）。回填即触发并集装载（回填即塌缩）。
  Future<void> loadForEdit(
    SampleReceipt receipt,
    ContractsApi contractsApi,
  ) async {
    _update(
      ReceiptFormState(
        mode: ReceiptFormMode.edit,
        receiptId: receipt.id,
        contractId: receipt.contractId,
        categoryCode: receipt.categoryCode,
        commissionCode: receipt.commissionCode,
        commissionDate: receipt.commissionDate.isEmpty
            ? _todayString(_clock)
            : receipt.commissionDate,
        sampleSource: receipt.sampleSource,
        testCategory: receipt.testCategory,
        retestMode: receipt.retestMode ?? RetestMode.none,
        samplingLocation: receipt.samplingLocation ?? '',
        witness: receipt.witness ?? '',
        witnessPhone: receipt.witnessPhone ?? '',
        inspector: receipt.inspector ?? '',
        inspectorPhone: receipt.inspectorPhone ?? '',
        judgmentBasis: receipt.judgmentBasis?.toList() ?? const <String>[],
        testingBasis: receipt.testingBasis?.toList() ?? const <String>[],
        testParameters: receipt.testParameters?.toList() ?? const <String>[],
        remark: receipt.remark ?? '',
        sources: _state.sources,
      ),
    );
    // 回填依据→并集装载（web 打开弹窗 initialValues 回填→useEffect 重跑同构）
    _refreshSelectedParamUnion();
    try {
      final resp = await contractsApi.contractsGetContract(
        id: receipt.contractId,
      );
      _update(_state.copyWith(contractSummary: resp.data, loadFailed: false));
    } catch (_) {
      // 容错不抛（Task 3 _loadSource 同形）：失败→loadFailed=true，表单仍可用
      _update(_state.copyWith(loadFailed: true));
    }
  }

  /// 选合同（android 同构）：CREATE 预填四联系人（contract.witness→witness；
  /// witnessPhone/inspectionPerson→inspector/inspectionPhone→inspectorPhone，
  /// **contract 字段非 null 才覆写**，仍可手改，2026-12-12 用户裁定）+
  /// contractSummary 带出六单位只读卡。未知 id→只落 contractId（web `if (c)` 同构）。
  void onContractSelected(String id) {
    Contract? contract;
    for (final c in _contractList) {
      if (c.id == id) {
        contract = c;
        break;
      }
    }
    _update(_state.copyWith(contractId: id, contractSummary: contract));
    if (contract != null) {
      final cur = _state;
      _update(
        cur.copyWith(
          witness: contract.witness,
          witnessPhone: contract.witnessPhone ?? cur.witnessPhone,
          inspector: contract.inspectionPerson ?? cur.inspector,
          inspectorPhone: contract.inspectionPhone ?? cur.inspectorPhone,
        ),
      );
    }
  }

  /// 换报告名称：落 categoryCode 并清空判定依据/检测依据/检测参数与选中并集
  ///（web onChange 同构；并集同步清=墙立即回报告关联层）。
  void onReportNameSelected(String code) {
    _update(
      _state.copyWith(
        categoryCode: code,
        judgmentBasis: const <String>[],
        testingBasis: const <String>[],
        testParameters: const <String>[],
        selectedParamCodes: const <String>{},
      ),
    );
  }

  /// 文本/下拉统一入口（复验方式走 wire 名 decode，未知名静默不动）。
  void onFieldChange(String key, String value) {
    if (key == 'retestMode') {
      final mode = _decodeRetestMode(value);
      if (mode != null) {
        _update(_state.copyWith(retestMode: mode));
      }
      return;
    }
    _update(_patchText(_state, key, value));
  }

  /// 依据 toggle：role ∈ {"JUDGMENT","TESTING"}（裸 code 存取，web
  /// `value={s.code}` 同款）；并集随勾选重装。
  void onToggleBasis(String role, String code) {
    switch (role) {
      case 'JUDGMENT':
        _update(
          _state.copyWith(judgmentBasis: _toggled(_state.judgmentBasis, code)),
        );
      case 'TESTING':
        _update(
          _state.copyWith(testingBasis: _toggled(_state.testingBasis, code)),
        );
      default:
        return;
    }
    _refreshSelectedParamUnion();
  }

  /// 参数 toggle（裸 code）。
  void onToggleParameter(String code) {
    _update(
      _state.copyWith(testParameters: _toggled(_state.testParameters, code)),
    );
  }

  /// 新建提交：必填缺→errors 三键文案、不发请求、返回失败态；合法→saving=true
  /// 异步走 create。create 成功→state 切 edit + receiptId=响应 id（同屏流转钩子，
  /// Task 6 接 UI）。返回值=终态（state 同引用）。
  Future<ReceiptFormState> submitCreate() async {
    if (_state.saving) {
      return _state;
    }
    final errors = _requiredErrors(_state);
    if (errors.isNotEmpty) {
      final failed = _state.copyWith(errors: errors, saving: false);
      _update(failed);
      return failed;
    }
    final start = _state.copyWith(
      errors: const <String, String>{},
      saving: true,
    );
    _update(start);
    try {
      final resp = await _api.receiptsCreateReceipt(
        createSampleReceiptRequest: _createRequest(start),
      );
      final receipt = resp.data!;
      final done = _state.copyWith(
        mode: ReceiptFormMode.edit,
        receiptId: receipt.id,
        saving: false,
        loadFailed: false,
      );
      _update(done);
      return done;
    } catch (_) {
      // 网络失败→saving 复位 + loadFailed=true（屏层渲染错误条）
      final failed = _state.copyWith(saving: false, loadFailed: true);
      _update(failed);
      return failed;
    }
  }

  /// 编辑提交（全量同形状，非 partial payload）：edit 态 receiptId 由
  /// loadForEdit/create 成功流转落位。返回值=终态。
  Future<ReceiptFormState> submitUpdate() async {
    if (_state.saving) {
      return _state;
    }
    final errors = _requiredErrors(_state);
    if (errors.isNotEmpty) {
      final failed = _state.copyWith(errors: errors, saving: false);
      _update(failed);
      return failed;
    }
    final start = _state.copyWith(
      errors: const <String, String>{},
      saving: true,
    );
    _update(start);
    try {
      final resp = await _api.receiptsUpdateReceipt(
        id: start.receiptId!,
        updateSampleReceiptRequest: _updateRequest(start),
      );
      resp.data!;
      final done = _state.copyWith(
        mode: ReceiptFormMode.edit,
        saving: false,
        loadFailed: false,
      );
      _update(done);
      return done;
    } catch (_) {
      final failed = _state.copyWith(saving: false, loadFailed: true);
      _update(failed);
      return failed;
    }
  }

  /// 必填校验三键（web 正典同款）：contractId/categoryCode 非空；
  /// commissionCode trim 后非空。文案逐字见 receiptFormErrorMessages。
  Map<String, String> _requiredErrors(ReceiptFormState s) {
    final errors = <String, String>{};
    if (s.contractId.isEmpty) {
      errors['contractId'] = receiptFormErrorMessages['contractId']!;
    }
    if (s.categoryCode.isEmpty) {
      errors['categoryCode'] = receiptFormErrorMessages['categoryCode']!;
    }
    if (s.commissionCode.trim().isEmpty) {
      errors['commissionCode'] = receiptFormErrorMessages['commissionCode']!;
    }
    return errors;
  }

  /// receivedBy 真源：displayName 空串回退 username（ifEmpty 链，禁空串兜底）。
  String get _receivedBy => _identity.displayName.isEmpty
      ? _identity.username
      : _identity.displayName;

  /// 可选文本提交编码：trim 后空→null（省键，update 语义=保持旧值）。
  String? _optText(String v) {
    final t = v.trim();
    return t.isEmpty ? null : t;
  }

  /// 三列表提交编码：空→null。builder setter 形参是 `ListBuilder<String>?`
  ///（生成 builder 盘面，receipt_form_page 同注），BuiltList 直塞是编译错。
  ListBuilder<String>? _optList(List<String> l) =>
      l.isEmpty ? null : ListBuilder<String>(l);

  String _commissionDateOrToday(String v) =>
      v.trim().isEmpty ? _todayString(_clock) : v;

  /// create 请求全参构造（30 字段照 recon A6 清单；表单外字段显式 null=省键）。
  CreateSampleReceiptRequest _createRequest(ReceiptFormState s) =>
      CreateSampleReceiptRequest(
        (b) => b
          ..contractId = s.contractId
          ..commissionCode = s.commissionCode.trim()
          ..commissionDate = _commissionDateOrToday(s.commissionDate)
          ..categoryCode = s.categoryCode
          ..receivedBy = _receivedBy
          ..sampleSource = s.sampleSource
          ..testCategory = s.testCategory
          // commissionRegisterCode/Date 省键（表单外字段）
          ..projectName = s.contractSummary?.projectName ?? ''
          ..clientUnit = s.contractSummary?.clientUnit ?? ''
          ..buildingUnit = s.contractSummary?.buildingUnit
          ..supervisorUnit = s.contractSummary?.supervisorUnit
          ..constructionUnit = s.contractSummary?.constructionUnit
          ..witnessUnit = s.contractSummary?.witnessUnit
          ..samplingLocation = _optText(s.samplingLocation)
          ..witness = _optText(s.witness)
          ..witnessPhone = _optText(s.witnessPhone)
          ..inspector = _optText(s.inspector)
          ..inspectorPhone = _optText(s.inspectorPhone)
          // testEnvironment/mainEquipment/testOperator/testStartDate/EndDate/
          // originalRecordNo 省键（表单外字段）
          ..retestMode = s.retestMode
          ..remark = _optText(s.remark)
          ..judgmentBasis = _optList(s.judgmentBasis)
          ..testingBasis = _optList(s.testingBasis)
          ..testParameters = _optList(s.testParameters),
      );

  /// update 请求全参构造（web 编辑同款全量形状：未提及字段经省键保持旧值）。
  UpdateSampleReceiptRequest _updateRequest(ReceiptFormState s) =>
      UpdateSampleReceiptRequest(
        (b) => b
          ..contractId = s.contractId
          ..commissionCode = s.commissionCode.trim()
          ..commissionDate = _commissionDateOrToday(s.commissionDate)
          // commissionRegisterCode/Date 省键（表单外字段）
          ..categoryCode = s.categoryCode
          ..projectName = s.contractSummary?.projectName ?? ''
          ..clientUnit = s.contractSummary?.clientUnit ?? ''
          ..buildingUnit = s.contractSummary?.buildingUnit
          ..supervisorUnit = s.contractSummary?.supervisorUnit
          ..constructionUnit = s.contractSummary?.constructionUnit
          ..witnessUnit = s.contractSummary?.witnessUnit
          ..samplingLocation = _optText(s.samplingLocation)
          ..witness = _optText(s.witness)
          ..witnessPhone = _optText(s.witnessPhone)
          ..inspector = _optText(s.inspector)
          ..inspectorPhone = _optText(s.inspectorPhone)
          ..receivedBy = _receivedBy
          ..sampleSource = s.sampleSource
          ..testCategory = s.testCategory
          // testEnvironment/mainEquipment/testOperator/testStartDate/EndDate/
          // originalRecordNo 省键（表单外字段）
          ..retestMode = s.retestMode
          ..remark = _optText(s.remark)
          ..judgmentBasis = _optList(s.judgmentBasis)
          ..testingBasis = _optList(s.testingBasis)
          ..testParameters = _optList(s.testParameters),
      );

  /// 选中标准并集装载（android refreshSelectedParamUnion 镜像）：web
  /// selectedParamCodes useEffect 跟随 judgmentBasis/testingBasis **每次**
  /// 变化重跑——含打开弹窗回填与手选，同一触发链。多标准 links 并行装载
  ///（Future.wait=web Promise.all 同构）；单标准失败按空集计（web
  /// `.catch(() => [])` 同构），不吞其余标准的并集；落位前快照比对 basis
  /// 未再变才写（防旧响应覆盖新状态）。
  Future<void> _refreshSelectedParamUnion() async {
    final basis = <String>[..._state.judgmentBasis, ..._state.testingBasis];
    final sets = await Future.wait(basis.map(_loadStandardParamLinks));
    // 跨组去重并集收进引擎纯函数（android unionParamCodes 同构——dart 缝
    // 已是 per-standard code 集，故入参取 List<Set<String>> 形状）。
    final union = unionParamCodes(sets);
    final cur = _state;
    final curBasis = <String>[...cur.judgmentBasis, ...cur.testingBasis];
    if (curBasis.join('\u0000') == basis.join('\u0000')) {
      _update(cur.copyWith(selectedParamCodes: union));
    }
  }

  /// 单标准并集装载容错：网络/解码异常按空组计；不外抛（Task 3 同形）。
  Future<Set<String>> _loadStandardParamLinks(String code) async {
    try {
      return await _standardParamLinks(code);
    } catch (_) {
      return <String>{};
    }
  }

  /// 复验方式 wire 名 decode（android RetestMode.decode 同构）：未知名静默不动。
  RetestMode? _decodeRetestMode(String value) => switch (value) {
    'none' => RetestMode.none,
    'double' => RetestMode.double_,
    'original' => RetestMode.original,
    _ => null,
  };

  ReceiptFormState _patchText(ReceiptFormState s, String key, String value) =>
      switch (key) {
        'contractId' => s.copyWith(contractId: value),
        'categoryCode' => s.copyWith(categoryCode: value),
        'commissionCode' => s.copyWith(commissionCode: value),
        'commissionDate' => s.copyWith(commissionDate: value),
        'sampleSource' => s.copyWith(sampleSource: value),
        'testCategory' => s.copyWith(testCategory: value),
        'samplingLocation' => s.copyWith(samplingLocation: value),
        'witness' => s.copyWith(witness: value),
        'witnessPhone' => s.copyWith(witnessPhone: value),
        'inspector' => s.copyWith(inspector: value),
        'inspectorPhone' => s.copyWith(inspectorPhone: value),
        'remark' => s.copyWith(remark: value),
        _ => s,
      };

  List<String> _toggled(List<String> codes, String code) {
    final next = <String>[...codes];
    if (next.contains(code)) {
      next.remove(code);
    } else {
      next.add(code);
    }
    return next;
  }
}
