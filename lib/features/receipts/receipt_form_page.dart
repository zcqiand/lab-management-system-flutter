import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lab_management_system_flutter/generated/rules_api/lab_rules_generated.dart'
    hide standardSerializers;
import 'package:lab_management_system_flutter/core/auth/auth_controller.dart';
import 'package:lab_management_system_flutter/core/auth/auth_state.dart';
import 'package:lab_management_system_flutter/core/i18n/locale_controller.dart';
import 'package:lab_management_system_flutter/core/i18n/pick_i18n.dart';
import 'package:lab_management_system_flutter/features/receipts/param_candidates.dart';
import 'package:lab_management_system_flutter/features/receipts/receipt_providers.dart';
import 'package:lab_management_system_flutter/features/receipts/sample_manager_section.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart'
    hide AuthState;

import 'receipt_form_vm.dart';

/// 创建/编辑共用表单（M03.F01.I03 创建 / I04 更新，android `ReceiptScreens.kt`
/// 四分区形状镜像）。四分区全量落地（基本信息/送检信息/依据与参数/备注）：
/// 依据与参数分区=sources 门控行内 loading/失败红条 + 依据/参数 chip 组
///（过滤引擎=param_candidates 纯函数，三级塌缩；候选关联面屏层拉取，
/// android BasisLinkState 同构；选中标准并集装载在 VM——android 塌缩对齐
/// 批形状）；create 同屏切 EDIT 流转本批落地：create 成功
/// 翻「编辑接样单」标题、receiptId=新 id、**不导航**（VM success 分支切
/// mode 由 Task 4 供），EDIT 态屏层按 receiptId 补拉 receipt 本体（android
/// `rememberSampleReceipt` 同构——样品编号前缀真源，Task 8 样品分区挂点），
/// pop 回列表/详情的重载缝在消费侧收口（list/detail push 处 await+刷新）。
///
/// 分区语义钉死（正典字段/固定值域/错误文案逐字）：
/// - 基本信息：所属合同/报告名称下拉（EDIT 锁死；无占位 option，值空+红字）+
///   六单位只读卡（contractSummary 带出，缺失显 `—`）+ 委托书编号 + 委托日期
///   DatePicker（UTC 取日）。
/// - 送检信息：样品来源/检测类别固定值域 + 复验方式（RetestMode label 映射）+
///   取样地点 + 见证人/见证人电话/送检人/送检人电话（电话键盘）。
/// - 「接收人」字段删除：receivedBy 由会话派生（VM 内 displayName 空串回退
///   username），页面不再提供手填入口。

/// 表单合同分页（android FORM_CONTRACT_PAGE_SIZE 同款）。
const int _formContractPageSize = 200;

/// 固定值域（spec 2026-12-12 Global Constraints：值/显示同文）。
const List<String> _sampleSources = <String>['施工送检', '现场抽样', '监督抽查'];
const List<String> _testCategories = <String>['委托检验', '见证取样', '监督抽查'];

/// 复验方式 label 映射（web retestMode.ts RETEST_MODE_LABELS 同构）。
const Map<String, String> _retestModeLabels = <String, String>{
  'none': '无',
  'double': '双倍复验',
  'original': '原样复验',
};

class ReceiptFormPage extends ConsumerStatefulWidget {
  const ReceiptFormPage({this.existing, super.key});

  final SampleReceipt? existing;

  @override
  ConsumerState<ReceiptFormPage> createState() => _ReceiptFormPageState();
}

class _ReceiptFormPageState extends ConsumerState<ReceiptFormPage> {
  ReceiptFormVm? _vm;
  List<Contract> _contracts = const <Contract>[];

  /// EDIT 态 receipt 本体（android rememberSampleReceipt 同构屏层态）：
  /// 表单 VM 只留 receiptId，样品管理分区（Task 8 挂点）需 id+commissionCode
  /// 编号前缀真源，由本态承接。已拉到同 id 不重拉；同 id 只发一笔（成功失败
  /// 都不重试，android LaunchedEffect(receiptId) 同语义）；失败→保持 null=
  /// 分区不渲染，表单主流程不受影响。
  SampleReceipt? _sampleReceipt;
  String? _sampleReceiptInflight;

  /// 依据/参数候选关联面（屏层拉取；android BasisLinkState 同构）：
  /// 报告名称→角色标准/报告参数两面随 categoryCode 装载，选中标准并集
  ///（selectedParamCodes）在 VM——本态只供过滤引擎纯函数消费。
  _BasisLinkState _basisLinks = const _BasisLinkState();

  /// 当前关联面对应的 categoryCode（同值在途/已装载不重发；stale 结果
  /// 以此判废——categoryCode 已再变时本批作废，android LaunchedEffect
  ///（categoryCode）取消语义同构）。
  String _basisLinksCategory = '';

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  /// 启动装载（android ReceiptFormScreen 屏层装载同构）：合同列表到齐才构造
  /// VM（构造即落今天默认值）→ 三源字典 + EDIT 回填并发出发。合同失败→
  /// 空列表=下拉无选项（禁 demo 字面量兜底），表单仍可用。
  Future<void> _bootstrap() async {
    List<Contract> contracts;
    try {
      final resp = await ref
          .read(contractsApiProvider)
          .contractsListContracts(page: 1, pageSize: _formContractPageSize);
      contracts = resp.data?.items.toList() ?? const <Contract>[];
    } catch (_) {
      contracts = const <Contract>[];
    }
    if (!mounted) return;
    // 选中标准并集装载缝（rules 域参数字典；android ReceiptScreens
    // loadStandardParameterCodes 同构——屏层只装配 client，装载链在 VM）。
    final dictionaryApi = ref.read(inspectionDictionaryApiProvider);
    final vm = ReceiptFormVm(
      receiptsApi: ref.read(receiptsApiProvider),
      contracts: contracts,
      currentUser: _identityOf(ref.read(authControllerProvider)),
      standardParamLinks: (code) =>
          _loadStandardParamCodes(dictionaryApi, code),
      onStateChanged: (s) {
        // 卸载守卫第一道（评审 Round 1 Important）：保存后立即返回、POST 在
        // pop 之后才回——success 流 onStateChanged 打到已 dispose 的 State，
        // ref.read=unhandled async 异常源；mounted 门必须先于补拉与 setState。
        if (!mounted) return;
        // 依据/参数候选关联面随 categoryCode 装载（android
        // rememberBasisLinkState 同构；防重入/stale 判废在 _ensureBasisLinks）。
        _ensureBasisLinks(s.categoryCode);
        // EDIT 态（loadForEdit 或 create 同屏切 EDIT）id 到位即补拉 receipt
        // 本体（防重入守卫在 _ensureSampleReceipt，每次状态更新都过一道）。
        _ensureSampleReceipt(s);
        setState(() {});
      },
    );
    setState(() {
      _contracts = contracts;
      _vm = vm;
    });
    vm.loadSources(
      ref.read(reportNamesApiProvider),
      ref.read(inspectionDictionaryApiProvider),
    );
    final existing = widget.existing;
    if (existing != null) {
      vm.loadForEdit(existing, ref.read(contractsApiProvider));
    }
  }

  /// EDIT 态按 receiptId 补拉 receipt 本体（android `rememberSampleReceipt`
  /// 镜像）：loadForEdit 或 create 同屏切 EDIT 后 id 到位时拉一次，已拉到
  /// 同 id / 同 id 在途不重发；失败保持 null=样品分区不渲染（Task 8 挂点），
  /// 表单主流程不受影响（额外 GET 记录在案，屏层编排 android 同构——表单 VM
  /// 只留 receiptId）。
  void _ensureSampleReceipt(ReceiptFormState s) {
    final id = s.mode == ReceiptFormMode.edit ? s.receiptId : null;
    if (id == null) return;
    if (_sampleReceipt?.id == id || _sampleReceiptInflight == id) return;
    _sampleReceiptInflight = id;
    _fetchSampleReceipt(id);
  }

  Future<void> _fetchSampleReceipt(String id) async {
    try {
      final resp = await ref
          .read(receiptsApiProvider)
          .receiptsGetReceipt(id: id);
      if (!mounted) return;
      setState(() => _sampleReceipt = resp.data);
    } catch (_) {
      // 容错不抛（Task 3 _loadSource 同形）：补拉失败保持 null，主流程不受影响。
    }
  }

  /// 依据/参数候选关联面装载触发（android LaunchedEffect(categoryCode)
  /// 同构）：categoryCode 未变（含同值在途）不重发；空=未选报告名称→
  /// 三面全空（塌缩自然落三级「全部」/依据空候选）。
  void _ensureBasisLinks(String categoryCode) {
    if (_basisLinksCategory == categoryCode) return;
    _basisLinksCategory = categoryCode;
    _loadBasisLinks(categoryCode);
  }

  Future<void> _loadBasisLinks(String categoryCode) async {
    if (categoryCode.isEmpty) {
      if (!mounted) return;
      setState(() => _basisLinks = const _BasisLinkState());
      return;
    }
    final api = ref.read(reportNamesApiProvider);
    // 顺序装载确定性（android LaunchedEffect 内顺序 await 同构）。
    final judgmentCodes = await _loadRoleStandardCodes(
      api,
      categoryCode,
      InspectionStandardRole.JUDGMENT,
    );
    if (!mounted) return;
    final testingCodes = await _loadRoleStandardCodes(
      api,
      categoryCode,
      InspectionStandardRole.TESTING,
    );
    if (!mounted) return;
    final reportParamCodes = await _loadReportParameterCodes(api, categoryCode);
    if (!mounted) return;
    if (_basisLinksCategory != categoryCode) {
      // categoryCode 已再变→本批作废（新链路已由 _ensureBasisLinks 重发）。
      return;
    }
    setState(() {
      _basisLinks = _BasisLinkState(
        judgmentCodes: judgmentCodes,
        testingCodes: testingCodes,
        reportParamCodes: reportParamCodes,
      );
    });
  }

  /// 角色→标准 code 集装载（判定/检测依据候选真源；非 2xx/网络失败→空集，
  /// android runCatching→emptySet 同构——空集与未关联三路同形，屏层提示
  /// 「（该报告名称未关联标准）」）。
  Future<Set<String>> _loadRoleStandardCodes(
    ReportNamesApi api,
    String reportNameCode,
    InspectionStandardRole role,
  ) async {
    try {
      final resp = await api.reportNamesListReportNameStandardLinks(
        reportNameCode: reportNameCode,
        role: role,
      );
      return <String>{
        for (final link in resp.data?.items ?? const <ReportNameStandardLink>[])
          link.inspectionStandardCode,
      };
    } catch (_) {
      return <String>{};
    }
  }

  /// 报告名称→参数 code 集装载（未选标准时的候选兜底面，塌缩第二级原料）。
  Future<Set<String>> _loadReportParameterCodes(
    ReportNamesApi api,
    String reportNameCode,
  ) async {
    try {
      final resp = await api.reportNamesListReportNameParameterLinks(
        reportNameCode: reportNameCode,
      );
      return <String>{
        for (final link
            in resp.data?.items ?? const <ReportNameParameterLink>[])
          link.inspectionParameterCode,
      };
    } catch (_) {
      return <String>{};
    }
  }

  /// 选中标准→参数 code 集装载（standardParameterLinks，VM 并集装载的
  /// 原料；失败由 VM 按空组计，此处不吞——VM 缝 contract 已容错）。
  Future<Set<String>> _loadStandardParamCodes(
    InspectionDictionaryApi api,
    String standardCode,
  ) async {
    final resp = await api.inspectionDictionaryListStandardParameterLinks(
      inspectionStandardCode: standardCode,
    );
    return <String>{
      for (final link in resp.data?.items ?? const <StandardParameterLink>[])
        link.inspectionParameterCode,
    };
  }

  /// 会话身份装配（android UserIdentity 装配同构）：displayName 允许空串
  /// ——receivedBy 回退链在 VM 内 ifEmpty 收口（禁空串兜 `??`）。restore
  /// 乐观式（无 whoami）两字段空是合法态，receivedBy 落空由后端校验拦。
  UserIdentity _identityOf(AuthState state) => switch (state) {
    Authed(:final userId, :final displayName) => UserIdentity(
      username: userId ?? '',
      displayName: displayName ?? '',
    ),
    _ => const UserIdentity(username: '', displayName: ''),
  };

  @override
  Widget build(BuildContext context) {
    final vm = _vm;
    if (vm == null) {
      // 合同装载期脚手架（VM 依赖 contracts 列表构造——到齐前无表单态）。
      return Scaffold(
        appBar: AppBar(title: const Text('新建接样单')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final s = vm.state;
    final saving = s.saving;
    // refdata-i18n Task 13：五语孪生取值通道（Compose/前端正典 pickI18n 同构）
    final locale = ref.watch(localeProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(s.mode == ReceiptFormMode.edit ? '编辑接样单' : '新建接样单'),
      ),
      body: Column(
        children: [
          if (s.loadFailed)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '网络请求失败，请重试',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          Expanded(child: _buildSections(vm, s, locale)),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  // sources 未装载禁提交（android SaveBottomBar 同款门）。
                  onPressed: (saving || s.sources == null)
                      ? null
                      : () {
                          if (s.mode == ReceiptFormMode.create) {
                            vm.submitCreate();
                          } else {
                            vm.submitUpdate();
                          }
                        },
                  child: saving
                      ? const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                            SizedBox(width: 8),
                            Text('保存中…'),
                          ],
                        )
                      : const Text('保存'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSections(ReceiptFormVm vm, ReceiptFormState s, String locale) {
    final lockDropdowns = s.mode == ReceiptFormMode.edit;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      children: [
        _FormSection(
          title: '基本信息',
          children: [
            _SelectField(
              tapKey: const Key('form_contract_select'),
              label: '所属合同 *',
              // 关闭态显 `contractCode　projectName`（全角空格，android 同文）。
              display: _contractDisplay(s.contractSummary),
              enabled: !lockDropdowns,
              errorText: s.errors['contractId'],
              options: _contracts
                  .map(
                    (c) => _SelectOption(
                      c.id,
                      '${c.contractCode}　${c.projectName}',
                    ),
                  )
                  .toList(),
              onSelect: vm.onContractSelected,
            ),
            _SelectField(
              tapKey: const Key('form_report_select'),
              label: '报告名称 *',
              // 关闭态显选中 option 的 name，未知 code 回退显 code（android 同构）。
              display: _reportNameDisplay(s, locale),
              enabled: !lockDropdowns,
              errorText: s.errors['categoryCode'],
              options:
                  (s.sources?.reportNames ?? const <InspectionReportName>[])
                      .map(
                        (r) => _SelectOption(
                          r.code,
                          pickI18n(r.name, r.nameI18n?.toMap(), locale),
                        ),
                      )
                      .toList(),
              onSelect: vm.onReportNameSelected,
            ),
            _UnitsCard(contract: s.contractSummary),
            _BoundTextField(
              label: '委托书编号 *',
              value: s.commissionCode,
              placeholder: '如 WT-2024-0801-01',
              errorText: s.errors['commissionCode'],
              onChanged: (v) => vm.onFieldChange('commissionCode', v),
            ),
            _DateField(
              label: '委托日期',
              value: s.commissionDate,
              onPick: (iso) => vm.onFieldChange('commissionDate', iso),
            ),
          ],
        ),
        _FormSection(
          title: '送检信息',
          children: [
            _SelectField(
              label: '样品来源',
              display: s.sampleSource,
              enabled: true,
              options: _sampleSources.map((v) => _SelectOption(v, v)).toList(),
              onSelect: (v) => vm.onFieldChange('sampleSource', v),
            ),
            _SelectField(
              label: '检测类别',
              display: s.testCategory,
              enabled: true,
              options: _testCategories.map((v) => _SelectOption(v, v)).toList(),
              onSelect: (v) => vm.onFieldChange('testCategory', v),
            ),
            _SelectField(
              label: '复验方式',
              display:
                  _retestModeLabels[s.retestMode.name] ?? s.retestMode.name,
              enabled: true,
              options: RetestMode.values
                  .map(
                    (m) => _SelectOption(
                      m.name,
                      _retestModeLabels[m.name] ?? m.name,
                    ),
                  )
                  .toList(),
              onSelect: (v) => vm.onFieldChange('retestMode', v),
            ),
            _BoundTextField(
              label: '取样地点',
              value: s.samplingLocation,
              onChanged: (v) => vm.onFieldChange('samplingLocation', v),
            ),
            _BoundTextField(
              label: '见证人',
              value: s.witness,
              onChanged: (v) => vm.onFieldChange('witness', v),
            ),
            _BoundTextField(
              label: '见证人电话',
              value: s.witnessPhone,
              phone: true,
              onChanged: (v) => vm.onFieldChange('witnessPhone', v),
            ),
            _BoundTextField(
              label: '送检人',
              value: s.inspector,
              onChanged: (v) => vm.onFieldChange('inspector', v),
            ),
            _BoundTextField(
              label: '送检人电话',
              value: s.inspectorPhone,
              phone: true,
              onChanged: (v) => vm.onFieldChange('inspectorPhone', v),
            ),
          ],
        ),
        // 依据与参数分区（sources 门控 + 候选墙三级塌缩，过滤引擎=纯函数）。
        _FormSection(
          title: '依据与参数',
          children: _basisSectionChildren(vm, s, locale),
        ),
        _FormSection(
          title: '备注',
          children: [
            _BoundTextField(
              label: '备注',
              value: s.remark,
              onChanged: (v) => vm.onFieldChange('remark', v),
            ),
          ],
        ),
        // EDIT 态追加样品管理分区（android FormScrollSections 编辑态
        // sampleSection 同位；不套 _FormSection——分区自带标题行）。
        if (s.mode == ReceiptFormMode.edit && _sampleReceipt != null)
          SampleManagerSection(receipt: _sampleReceipt!),
      ],
    );
  }

  String _contractDisplay(Contract? summary) =>
      summary == null ? '' : '${summary.contractCode}　${summary.projectName}';

  String _reportNameDisplay(ReceiptFormState s, String locale) {
    final names = s.sources?.reportNames ?? const <InspectionReportName>[];
    for (final r in names) {
      if (r.code == s.categoryCode) {
        return pickI18n(r.name, r.nameI18n?.toMap(), locale);
      }
    }
    return s.categoryCode;
  }

  /// 依据与参数分区内容（android BasisSectionContent 镜像）：sources 门控
  ///（未装载=行内 loading；失败=红条不停加载态）+ 依据/参数三 chip 组，
  /// 过滤全走 param_candidates 纯函数（三级塌缩：selectedParamCodes 并集 >
  /// 报告关联 > 全部）。
  List<Widget> _basisSectionChildren(
    ReceiptFormVm vm,
    ReceiptFormState s,
    String locale,
  ) {
    final sources = s.sources;
    if (sources == null) {
      return const <Widget>[
        Padding(
          padding: EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: <Widget>[
              SizedBox(
                height: 16,
                width: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              SizedBox(width: 8),
              Text('来源加载中…'),
            ],
          ),
        ),
      ];
    }
    return <Widget>[
      if (sources.failed)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text(
            '来源数据加载失败，部分选项可能缺失',
            style: TextStyle(
              color: Theme.of(context).colorScheme.error,
              fontSize: 12,
            ),
          ),
        ),
      _ChipGroup(
        label: '判定依据',
        items: <_ChipItem>[
          for (final std in candidatesForRole(
            sources.standards,
            _basisLinks.judgmentCodes,
          ))
            // refdata-i18n Task 13：标准名五语孪生取值
            _ChipItem(
              std.code,
              '${std.code} ${pickI18n(std.name, std.nameI18n?.toMap(), locale)}',
            ),
        ],
        selected: s.judgmentBasis,
        emptyCopy: '（该报告名称未关联标准）',
        onToggle: (code) => vm.onToggleBasis('JUDGMENT', code),
      ),
      _ChipGroup(
        label: '检测依据',
        items: <_ChipItem>[
          for (final std in candidatesForRole(
            sources.standards,
            _basisLinks.testingCodes,
          ))
            _ChipItem(
              std.code,
              '${std.code} ${pickI18n(std.name, std.nameI18n?.toMap(), locale)}',
            ),
        ],
        selected: s.testingBasis,
        emptyCopy: '（该报告名称未关联标准）',
        onToggle: (code) => vm.onToggleBasis('TESTING', code),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(
          '检测参数${_paramHint(s.selectedParamCodes, _basisLinks.reportParamCodes)}',
        ),
      ),
      _ChipGroup(
        label: '',
        items: <_ChipItem>[
          for (final p in parameterCandidates(
            sources.parameters,
            s.selectedParamCodes,
            _basisLinks.reportParamCodes,
          ))
            _ChipItem(p.code, parameterLabel(p, locale)),
        ],
        selected: s.testParameters,
        emptyCopy: '（无参数）',
        onToggle: vm.onToggleParameter,
      ),
    ];
  }

  /// 检测参数 label 三态提示（android paramHint 同构：选中并集空时注明
  /// 当前候选面）。
  String _paramHint(Set<String> selectedUnion, Set<String> reportLinked) {
    if (selectedUnion.isNotEmpty) return '';
    return reportLinked.isNotEmpty ? '（未选标准时显示报告关联参数）' : '（未选标准时显示全部）';
  }
}

// ---- 分区骨架与字段件（形状随 Flutter idiomatic，语义随 android 正典）----

/// 依据/参数候选关联面（屏层拉取的三面 code 集；android BasisLinkState
/// 同构）：judgmentCodes/testingCodes=报告名称→角色标准关联，reportParamCodes
/// =报告名称→参数关联（塌缩第二级原料）。选中标准并集不在本态——VM
/// selectedParamCodes（塌缩对齐批收进 VM，回填/手选同一触发链）。
class _BasisLinkState {
  const _BasisLinkState({
    this.judgmentCodes = const <String>{},
    this.testingCodes = const <String>{},
    this.reportParamCodes = const <String>{},
  });

  final Set<String> judgmentCodes;
  final Set<String> testingCodes;
  final Set<String> reportParamCodes;
}

/// chip 项（code=提交值裸存取，label=显示文案）。
class _ChipItem {
  const _ChipItem(this.code, this.label);

  final String code;
  final String label;
}

/// chip 组（FilterChip Wrap 多选；空集显示 emptyCopy——「（该报告名称
/// 未关联标准）」/「（无参数）」，android ChipGroup/web 空候选文案同款）。
class _ChipGroup extends StatelessWidget {
  const _ChipGroup({
    required this.label,
    required this.items,
    required this.selected,
    required this.emptyCopy,
    required this.onToggle,
  });

  final String label;
  final List<_ChipItem> items;
  final List<String> selected;
  final String emptyCopy;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (label.isNotEmpty)
            Text(label, style: Theme.of(context).textTheme.bodyMedium),
          if (items.isEmpty)
            Text(
              emptyCopy,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: <Widget>[
                for (final item in items)
                  FilterChip(
                    label: Text(item.label),
                    selected: selected.contains(item.code),
                    onSelected: (_) => onToggle(item.code),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

/// 可折叠分区（header 行点击翻转；默认展开，android FormSection 同语义）。
class _FormSection extends StatefulWidget {
  const _FormSection({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  State<_FormSection> createState() => _FormSectionState();
}

class _FormSectionState extends State<_FormSection> {
  bool _expanded = true;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Icon(
                  _expanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: colorScheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
        if (_expanded) ...widget.children,
      ],
    );
  }
}

/// 下拉选项（value=提交值，label=显示文案；裸 code/id 存取，web `value={s.code}`
/// 同款）。
class _SelectOption {
  const _SelectOption(this.value, this.label);

  final String value;
  final String label;
}

/// 只读下拉字段（android DropdownField 镜像）：关闭态显任意 display 文本
///（值空显空白）；无占位 option——选项全量来自调用方集合（合同下拉只出
/// contracts 列表，T4 parked 裁定 UI 侧封死未知 id 入口）；EDIT 态禁点锁死。
/// 错误红字置字段下（android errorText 同位）。选择面=底部弹层
///（Flutter idiomatic 选择器，语义同 ExposedDropdownMenuBox）。
class _SelectField extends StatelessWidget {
  const _SelectField({
    this.tapKey,
    required this.label,
    required this.display,
    required this.options,
    required this.enabled,
    this.errorText,
    required this.onSelect,
  });

  final Key? tapKey;
  final String label;
  final String display;
  final List<_SelectOption> options;
  final bool enabled;
  final String? errorText;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: InkWell(
        key: tapKey,
        onTap: enabled ? () => _openSheet(context) : null,
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            errorText: errorText,
            enabled: enabled,
            border: const OutlineInputBorder(),
            suffixIcon: Icon(
              Icons.arrow_drop_down,
              color: enabled ? colorScheme.onSurfaceVariant : null,
            ),
          ),
          child: Text(display.isEmpty ? ' ' : display),
        ),
      ),
    );
  }

  void _openSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: ListView(
          key: const Key('form_select_sheet'),
          shrinkWrap: true,
          children: [
            for (final option in options)
              ListTile(
                title: Text(option.label),
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  onSelect(option.value);
                },
              ),
          ],
        ),
      ),
    );
  }
}

/// 受控文本字段：VM 状态为真源（外部回填/预填经 didUpdateWidget 回写控制器，
/// 用户输入回环不动控制器防光标跳）；电话面走 phone 键盘（android 同款）。
class _BoundTextField extends StatefulWidget {
  const _BoundTextField({
    required this.label,
    required this.value,
    this.placeholder,
    this.errorText,
    this.phone = false,
    required this.onChanged,
  });

  final String label;
  final String value;
  final String? placeholder;
  final String? errorText;
  final bool phone;
  final ValueChanged<String> onChanged;

  @override
  State<_BoundTextField> createState() => _BoundTextFieldState();
}

class _BoundTextFieldState extends State<_BoundTextField> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.value,
  );

  @override
  void didUpdateWidget(_BoundTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    final value = widget.value;
    if (value != oldWidget.value && value != _controller.text) {
      _controller.value = TextEditingValue(
        text: value,
        selection: TextSelection.collapsed(offset: value.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: TextFormField(
        controller: _controller,
        decoration: InputDecoration(
          labelText: widget.label,
          hintText: widget.placeholder,
          errorText: widget.errorText,
          border: const OutlineInputBorder(),
        ),
        keyboardType: widget.phone ? TextInputType.phone : null,
        onChanged: widget.onChanged,
      ),
    );
  }
}

/// 日期字段（只读框→Material DatePicker；ISO 存取，android DateField 同构）。
class _DateField extends StatefulWidget {
  const _DateField({
    required this.label,
    required this.value,
    required this.onPick,
  });

  final String label;
  final String value;
  final ValueChanged<String> onPick;

  @override
  State<_DateField> createState() => _DateFieldState();
}

class _DateFieldState extends State<_DateField> {
  Future<void> _pick() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _parseUtc(widget.value) ?? _todayUtc(),
      firstDate: DateTime.utc(2000, 1, 1),
      lastDate: DateTime.utc(2100, 12, 31),
    );
    if (picked == null || !mounted) return;
    // UTC 取日：取 picked 的日历字段用 DateTime.utc 重新构造（SKILL 纪律，
    // 禁裸 .toUtc()——±8 时区凌晨翻日）。
    widget.onPick(
      _isoDate(DateTime.utc(picked.year, picked.month, picked.day)),
    );
  }

  static DateTime _todayUtc() {
    final now = DateTime.now();
    return DateTime.utc(now.year, now.month, now.day);
  }

  static DateTime? _parseUtc(String value) {
    final parsed = DateTime.tryParse(value);
    if (parsed == null) return null;
    return DateTime.utc(parsed.year, parsed.month, parsed.day);
  }

  static String _isoDate(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: InkWell(
        onTap: _pick,
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: widget.label,
            border: const OutlineInputBorder(),
            suffixIcon: const Icon(Icons.calendar_today_outlined),
          ),
          child: Text(widget.value.isEmpty ? ' ' : widget.value),
        ),
      ),
    );
  }
}

/// 六单位只读卡（选中合同带出；缺失单位显示 —，android ContractUnitsCard
/// 同款字段序）。
class _UnitsCard extends StatelessWidget {
  const _UnitsCard({this.contract});

  final Contract? contract;

  @override
  Widget build(BuildContext context) {
    final c = contract;
    if (c == null) return const SizedBox.shrink();
    return Container(
      key: const Key('form_units_card'),
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(12),
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _unitRow('工程名称', c.projectName),
          _unitRow('委托单位', c.clientUnit),
          _unitRow('建设单位', c.buildingUnit),
          _unitRow('监理单位', c.supervisorUnit),
          _unitRow('施工单位', c.constructionUnit),
          _unitRow('见证单位', c.witnessUnit),
        ],
      ),
    );
  }

  Widget _unitRow(String title, String? value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      children: [
        Text(title),
        const Spacer(),
        Text((value == null || value.isEmpty) ? '—' : value),
      ],
    ),
  );
}
