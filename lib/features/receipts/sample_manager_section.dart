import 'package:built_collection/built_collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lab_management_system_flutter/core/i18n/locale_controller.dart';
import 'package:lab_management_system_flutter/core/i18n/pick_i18n.dart';
import 'package:lab_management_system_flutter/generated/rules_api/lab_rules_generated.dart'
    hide standardSerializers;
import 'package:lab_management_system_flutter/features/receipts/receipt_providers.dart';
import 'package:lab_management_system_flutter/features/receipts/sample_editor_sheet.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart';

/// EDIT 态样品管理分区（android SampleManagerSection.kt + SampleManagerViewModel.kt
/// 逐件镜像，M03.F03.I01 正典锚语义——flutter 树该段随 2026-12-13 手机端
/// descope 已废弃，本分区作为编辑表单（M03.F01.I04 更新面）的 EDIT 态分区落地）：
/// 标题「样品管理 — {commissionCode}」+ 报告类别副行 + 「新建样品」钮 +
/// 样品卡片列表（空态「暂无样品，请新建」）+ 卡片级删除确认 + 编辑器弹窗。
/// save/delete 失败→分区红条可视，禁静默（android 2026-12-13 控制器裁定同形）。
///
/// 分区 VM 按 receipt 起（riverpod autoDispose family——built_value 字段相等
/// 即同实例，重进编辑换单不串）；pop 即 dispose（teardown：关屏后在途请求
/// 醒来先查 ref.mounted 丢弃陈旧响应，android onCancel 同语义）。

/// 样品分区状态（samples 列表 + 四码表快照；reload 失败保旧值不清列表——
/// web fetchSamples 只置错不清列表同构）。
@immutable
class SampleManagerState {
  const SampleManagerState({
    this.samples = const <Sample>[],
    this.dicts = const SampleDictOptions(),
  });

  final List<Sample> samples;
  final SampleDictOptions dicts;
}

/// 样品分区控制器（android SampleManagerViewModel 镜像）：
/// - reload/save/delete 成功路径都经 refreshSamples 刷新 samples；
/// - save/delete 返回 `Future<bool>`：true=成功；false=网络失败（save 还含
///   sampleCode 空白早退——web 保存钮 disabled 同构）；
/// - nextSampleCode=`${receipt.commissionCode}-S(已有数+1)`（纯计数不网络）；
/// - dictOptions：四码表各 200 + object links；links 拉取失败→退化全量
///   不过滤、成功空集→空选项如实呈现（2026-12-12 用户裁定，仅属样品四码表）；
///   同一 reportNameCode 只拉一次；samples 走会话基址、catalog/report-names
///   走 rules 基址（T7 live 实修姿势）。
class SampleManagerController extends Notifier<SampleManagerState> {
  SampleManagerController(this.receipt);

  /// 所属接样单（commissionCode=编号前缀真源，categoryCode=四码表 links 键）。
  final SampleReceipt receipt;

  /// 同 code 不重拉（android dictLoadedCode 同语义）。
  String? _dictsLoadedCode;

  @override
  SampleManagerState build() {
    // API client 经 ref.read 取用（不缓存 late final——riverpod 3 rebuild
    // 复用同一 Notifier 实例，build 内 late final 赋值二过即炸）。
    // init 装载由分区 widget initState 驱动（bootstrap）——riverpod 3 family
    // Notifier 跨 scope 复用实例+状态（同 arg 二次挂载 build 不重跑），
    // build 内排微任务会漏二次挂载的装载。
    return const SampleManagerState();
  }

  /// 挂载时装载（分区 initState 排微任务调用）：样品列表 + 四码表快照。
  Future<void> bootstrap() async {
    await reload();
    await loadDictOptions();
  }

  SamplesApi get _samplesApi => ref.read(samplesApiProvider);
  InspectionCatalogApi get _catalogApi =>
      ref.read(inspectionCatalogApiProvider);
  ReportNamesApi get _reportNamesApi => ref.read(reportNamesApiProvider);

  /// 下一样品编号（`${commissionCode}-S(已有数+1)`；空列表=S1）。
  String nextSampleCode() =>
      '${receipt.commissionCode}-S${state.samples.length + 1}';

  /// 拉本接样单样品列表（page=1/pageSize=200/receiptId）；失败保旧值。
  Future<void> reload() async {
    try {
      final resp = await _samplesApi.samplesListSamples(
        page: 1,
        pageSize: 200,
        receiptId: receipt.id,
      );
      if (!ref.mounted) return;
      state = SampleManagerState(
        samples: resp.data?.items.toList() ?? const <Sample>[],
        dicts: state.dicts,
      );
    } catch (_) {
      // 失败保旧值（web fetchSamples 只置错不清列表同构），不外抛。
    }
  }

  /// 四码表选项装载（换 code 重拉；同 code 不重拉）。
  Future<void> loadDictOptions() async {
    final code = receipt.categoryCode;
    if (code == _dictsLoadedCode) return;
    _dictsLoadedCode = code;
    state = SampleManagerState(
      samples: state.samples,
      dicts: const SampleDictOptions(),
    );
    final models = await _catalogItems(
      () async => (await _catalogApi.catalogListModels(
        page: 1,
        pageSize: 200,
      )).data!.items.toList(),
    );
    final specs = await _catalogItems(
      () async => (await _catalogApi.catalogListSpecs(
        page: 1,
        pageSize: 200,
      )).data!.items.toList(),
    );
    final grades = await _catalogItems(
      () async => (await _catalogApi.catalogListGrades(
        page: 1,
        pageSize: 200,
      )).data!.items.toList(),
    );
    final brands = await _catalogItems(
      () async => (await _catalogApi.catalogListBrands(
        page: 1,
        pageSize: 200,
      )).data!.items.toList(),
    );
    // links：失败→null（退化全量）；成功→items（空集=过滤集空→空选项）。
    Set<String>? linkedCodes;
    try {
      final resp = await _reportNamesApi.reportNamesListObjectReportNameLinks(
        reportNameCode: code,
      );
      linkedCodes = <String>{
        for (final link in resp.data?.items ?? const <ObjectReportNameLink>[])
          link.inspectionObjectCode,
      };
    } catch (_) {
      // CancellationException 外全兜（android 同构）；null=退化全量不过滤。
      linkedCodes = null;
    }
    if (!ref.mounted) return;
    state = SampleManagerState(
      samples: state.samples,
      dicts: SampleDictOptions(
        models: _dictNames(
          models,
          linkedCodes,
          (m) => m.inspectionObjectCode,
          (m) => m.name,
        ),
        specifications: _dictNames(
          specs,
          linkedCodes,
          (m) => m.inspectionObjectCode,
          (m) => m.name,
        ),
        grades: _dictNames(
          grades,
          linkedCodes,
          (m) => m.inspectionObjectCode,
          (m) => m.name,
        ),
        brands: _dictNames(
          brands,
          linkedCodes,
          (m) => m.inspectionObjectCode,
          (m) => m.name,
        ),
        loading: false,
      ),
    );
  }

  /// 保存样品（editingId=null→create，否则 update）；body 原样发（空值显式
  /// ""，ext 显式 {}——样品正典可清空不省键），成功后刷新样品列表再返回 true。
  /// sampleCode trim 后空白→不发起请求直接返回 false（web 保存钮 disabled
  /// 同构）；网络失败→false（分区红条可视）。
  Future<bool> save(SampleFormValues form, String? editingId) async {
    if (form.sampleCode.trim().isEmpty) {
      return false;
    }
    try {
      if (editingId == null) {
        await _samplesApi.samplesCreateSample(
          createSampleRequest: _createRequest(form),
        );
      } else {
        await _samplesApi.samplesUpdateSample(
          id: editingId,
          updateSampleRequest: _updateRequest(form),
        );
      }
    } catch (_) {
      // 网络/解码失败→false（弹窗内红字+分区红条双可视，CancellationException
      // 外全兜，android 同构）。
      return false;
    }
    await refreshSamples();
    return ref.mounted;
  }

  /// 删除样品（确认在 UI 层）；成功后刷新样品列表再返回 true，失败 false。
  Future<bool> delete(String id) async {
    try {
      await _samplesApi.samplesDeleteSample(id: id);
    } catch (_) {
      return false;
    }
    await refreshSamples();
    return ref.mounted;
  }

  /// 列表刷新本体（save/delete 成功路径 await 直调——返回 true 时刷新必已完成）。
  Future<void> refreshSamples() async {
    try {
      final resp = await _samplesApi.samplesListSamples(
        page: 1,
        pageSize: 200,
        receiptId: receipt.id,
      );
      if (!ref.mounted) return;
      state = SampleManagerState(
        samples: resp.data?.items.toList() ?? const <Sample>[],
        dicts: state.dicts,
      );
    } catch (_) {
      // 失败保旧值（web fetchSamples 只置错不清列表同构）。
    }
  }

  /// 单码表容错装载：非 2xx/网络/解码异常→空列表（android catalogItems
  /// runCatching 同构——CancellationException 外全兜）。
  Future<List<T>> _catalogItems<T>(Future<List<T>> Function() load) async {
    try {
      return await load();
    } catch (_) {
      return <T>[];
    }
  }

  /// 码表行→选项名：linkedCodes=null 不过滤（退化全量）；非空过滤
  /// inspectionObjectCode∈关联集；name 去重保序（android dictNames 同构）。
  List<String> _dictNames<T>(
    List<T> items,
    Set<String>? linkedCodes,
    String? Function(T) objectCode,
    String? Function(T) name,
  ) {
    final filtered = linkedCodes == null
        ? items
        : items.where((item) {
            final c = objectCode(item);
            return c != null && linkedCodes.contains(c);
          }).toList();
    final names = <String>[];
    for (final item in filtered) {
      final n = name(item);
      if (n != null && !names.contains(n)) {
        names.add(n);
      }
    }
    return names;
  }

  /// create 请求：`{...form, ext, receiptId}` 原样发（全字段显式，空串 ""）。
  CreateSampleRequest _createRequest(SampleFormValues f) => CreateSampleRequest(
    (b) => b
      ..receiptId = receipt.id
      ..sampleCode = f.sampleCode
      ..sampleName = f.sampleName
      ..model = f.model
      ..specification = f.specification
      ..grade = f.grade
      ..brand = f.brand
      ..manufacturer = f.manufacturer
      ..structuralPart = f.structuralPart
      ..representQuantity = f.representQuantity
      ..sampleQuantity = f.sampleQuantity
      ..batchNumber = f.batchNumber
      ..supplyUnit = f.supplyUnit
      ..arrivalDate = f.arrivalDate
      ..samplingDate = f.samplingDate
      ..ext = MapBuilder<String, String>(const <String, String>{})
      ..remark = f.remark,
  );

  /// update 请求：同 create 全字段形状（web 编辑 payload 同构，receiptId 照带）。
  UpdateSampleRequest _updateRequest(SampleFormValues f) => UpdateSampleRequest(
    (b) => b
      ..receiptId = receipt.id
      ..sampleCode = f.sampleCode
      ..sampleName = f.sampleName
      ..model = f.model
      ..specification = f.specification
      ..grade = f.grade
      ..brand = f.brand
      ..manufacturer = f.manufacturer
      ..structuralPart = f.structuralPart
      ..representQuantity = f.representQuantity
      ..sampleQuantity = f.sampleQuantity
      ..batchNumber = f.batchNumber
      ..supplyUnit = f.supplyUnit
      ..arrivalDate = f.arrivalDate
      ..samplingDate = f.samplingDate
      ..ext = MapBuilder<String, String>(const <String, String>{})
      ..remark = f.remark,
  );
}

/// autoDispose family（按 receipt 起 VM：重进换单不串；页 pop 即 dispose）。
final sampleManagerProvider = NotifierProvider.autoDispose
    .family<SampleManagerController, SampleManagerState, SampleReceipt>(
      SampleManagerController.new,
    );

/// 报告类别副行解析（android rememberCategoryLabel 同构）：初值显
/// receipt.categoryCode（不闪空），后台按 code 解析报告名称 name；拉取失败/
/// 解析不到保持 code 回退（纯展示回退）。
final sampleCategoryLabelProvider = FutureProvider.autoDispose
    .family<String?, String>((ref, code) async {
      final api = ref.watch(reportNamesApiProvider);
      // refdata-i18n Task 13：报告名称五语孪生取值（locale 切换重解析，web 正典同构）
      final locale = ref.watch(localeProvider);
      try {
        final resp = await api.reportNamesListReportNames(
          page: 1,
          pageSize: 200,
        );
        if (!ref.mounted) return null;
        for (final item in resp.data?.items ?? const <InspectionReportName>[]) {
          if (item.code == code) {
            return pickI18n(item.name, item.nameI18n?.toMap(), locale);
          }
        }
        return null;
      } catch (_) {
        // 容错：解析失败保持 null→分区显 code 回退（android 同构）。
        return null;
      }
    });

class SampleManagerSection extends ConsumerStatefulWidget {
  const SampleManagerSection({required this.receipt, super.key});

  final SampleReceipt receipt;

  @override
  ConsumerState<SampleManagerSection> createState() =>
      _SampleManagerSectionState();
}

class _SampleManagerSectionState extends ConsumerState<SampleManagerSection> {
  /// 分区红条（delete/save 失败可视；开弹窗时清）。
  String? _actionError;

  @override
  void initState() {
    super.initState();
    // 装载推迟到挂载后（state 写入不得发生在 build 期间）；ref.mounted
    // 兜 teardown（关屏后在途请求醒来丢弃，android onCancel 同语义）。
    Future.microtask(() {
      if (!mounted) return;
      ref.read(sampleManagerProvider(widget.receipt).notifier).bootstrap();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(sampleManagerProvider(widget.receipt));
    final resolved = ref
        .watch(sampleCategoryLabelProvider(widget.receipt.categoryCode))
        .value;
    final categoryLabel = (resolved == null || resolved.isEmpty)
        ? widget.receipt.categoryCode
        : resolved;
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (_actionError != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                _actionError!,
                style: TextStyle(color: colorScheme.error, fontSize: 12),
              ),
            ),
          Text(
            '样品管理 — ${widget.receipt.commissionCode}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Text(
            '报告类别：$categoryLabel',
            style: TextStyle(fontSize: 12, color: colorScheme.onSurfaceVariant),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: FilledButton(
              onPressed: () => _openEditor(null),
              child: const Text('新建样品'),
            ),
          ),
          if (state.samples.isEmpty)
            Text(
              '暂无样品，请新建',
              style: TextStyle(
                fontSize: 12,
                color: colorScheme.onSurfaceVariant,
              ),
            )
          else
            for (final sample in state.samples)
              _SampleCardRow(
                sample: sample,
                onEdit: () => _openEditor(sample),
                onDelete: () => _confirmDelete(sample),
              ),
        ],
      ),
    );
  }

  void _openEditor(Sample? sample) {
    setState(() => _actionError = null);
    final controller = ref.read(sampleManagerProvider(widget.receipt).notifier);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      // Consumer 包一层 watch dicts 快照——弹窗打开后字典仍在途（loading 门
      // 窗内开弹）须随装载完成刷新，禁冻结开弹瞬间的 loading/空快照。
      builder: (_) => Consumer(
        builder: (context, sheetRef, _) {
          final live = sheetRef.watch(sampleManagerProvider(widget.receipt));
          return SampleEditorSheet(
            editing: sample,
            createSampleCode:
                '${widget.receipt.commissionCode}'
                '-S${live.samples.length + 1}',
            dicts: live.dicts,
            onSave: (form) => controller.save(form, sample?.id),
            onFail: () {
              if (mounted) {
                setState(() => _actionError = '样品保存失败，请检查网络后重试');
              }
            },
          );
        },
      ),
    );
  }

  Future<void> _confirmDelete(Sample sample) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('删除确认'),
        content: Text('确定删除样品「${sample.sampleCode}」？其下检测记录将一并删除。'),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('确认'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final ok = await ref
        .read(sampleManagerProvider(widget.receipt).notifier)
        .delete(sample.id);
    if (!mounted) return;
    setState(() {
      _actionError = ok ? null : '样品删除失败，请重试';
    });
  }
}

/// 样品卡片行（android SampleCardRow 同构）：sampleCode 主行 + 摘要副行
///（join " / "，缺失「—」）；点卡片开编辑弹窗，尾「删除」钮挂确认。
class _SampleCardRow extends StatelessWidget {
  const _SampleCardRow({
    required this.sample,
    required this.onEdit,
    required this.onDelete,
  });

  final Sample sample;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    String? nonBlank(String? s) => (s == null || s.isEmpty) ? null : s;
    final summary = <String?>[
      nonBlank(sample.sampleName),
      nonBlank(sample.model),
      nonBlank(sample.specification),
      nonBlank(sample.grade),
      nonBlank(sample.brand),
    ].whereType<String>().join(' / ');
    final colorScheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onEdit,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    sample.sampleCode,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    summary.isEmpty ? '—' : summary,
                    style: TextStyle(
                      fontSize: 12,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: onDelete,
              child: Text('删除', style: TextStyle(color: colorScheme.error)),
            ),
          ],
        ),
      ),
    );
  }
}
