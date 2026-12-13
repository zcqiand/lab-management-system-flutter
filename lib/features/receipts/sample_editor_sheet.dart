import 'package:flutter/material.dart';

import 'package:lab_management_system_flutter/features/receipts/ext_field_def.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart';

/// 「——」清值哨兵（android SampleEditorSheet.kt DICT_CLEAR_LABEL 同款；web
/// DictSelect 首项 `<option value="">——</option>` 同语义；选中写空串，
/// 不入码表/种子）。
const String dictClearLabel = '——';

/// 纯下拉菜单项序列（android `dictSelectItems` JVM 单测锚同构，web DictSelect
/// 渲染面同款）：首项「——」清值哨兵 +（既有值不在选项集且非空→追加显示，
/// 不静默丢值）+ 码表选项全集。
List<String> dictSelectItems(String value, List<String> options) => <String>[
  dictClearLabel,
  if (value.isNotEmpty && !options.contains(value)) value,
  ...options,
];

/// 四码表字典快照（android SampleDictOptions 镜像）：选项存 name（跨对象
/// 重名去重保序）；loading=true=字典源加载中（下拉区据此门控，禁静默空渲染）。
@immutable
class SampleDictOptions {
  const SampleDictOptions({
    this.models = const <String>[],
    this.specifications = const <String>[],
    this.grades = const <String>[],
    this.brands = const <String>[],
    this.loading = true,
  });

  final List<String> models;
  final List<String> specifications;
  final List<String> grades;
  final List<String> brands;
  final bool loading;
}

/// 样品表单 15 字段值（android `SampleFormValues` 镜像；sampleCode 唯一必填）。
/// 全 String 非空——样品正典**原样发**（空值=显式空串 ""，可清空；与接样单
/// 「trim 空→null 省键」不同，web SampleManagerModal payload
/// `{...form, ext, receiptId}` 同构）。
@immutable
class SampleFormValues {
  const SampleFormValues({
    required this.sampleCode,
    this.sampleName = '',
    this.model = '',
    this.specification = '',
    this.grade = '',
    this.brand = '',
    this.manufacturer = '',
    this.structuralPart = '',
    this.representQuantity = '',
    this.sampleQuantity = '',
    this.batchNumber = '',
    this.supplyUnit = '',
    this.arrivalDate = '',
    this.samplingDate = '',
    this.remark = '',
  });

  final String sampleCode;
  final String sampleName;
  final String model;
  final String specification;
  final String grade;
  final String brand;
  final String manufacturer;
  final String structuralPart;
  final String representQuantity;
  final String sampleQuantity;
  final String batchNumber;
  final String supplyUnit;
  final String arrivalDate;
  final String samplingDate;
  final String remark;

  /// edit 初值回填（可空字段落 ""，ext 照抄在分区侧——web openEdit 同构）。
  factory SampleFormValues.fromSample(Sample s) => SampleFormValues(
    sampleCode: s.sampleCode,
    sampleName: s.sampleName ?? '',
    model: s.model ?? '',
    specification: s.specification ?? '',
    grade: s.grade ?? '',
    brand: s.brand ?? '',
    manufacturer: s.manufacturer ?? '',
    structuralPart: s.structuralPart ?? '',
    representQuantity: s.representQuantity ?? '',
    sampleQuantity: s.sampleQuantity ?? '',
    batchNumber: s.batchNumber ?? '',
    supplyUnit: s.supplyUnit ?? '',
    arrivalDate: s.arrivalDate ?? '',
    samplingDate: s.samplingDate ?? '',
    remark: s.remark ?? '',
  );

  SampleFormValues copyWith({
    String? sampleCode,
    String? sampleName,
    String? model,
    String? specification,
    String? grade,
    String? brand,
    String? manufacturer,
    String? structuralPart,
    String? representQuantity,
    String? sampleQuantity,
    String? batchNumber,
    String? supplyUnit,
    String? arrivalDate,
    String? samplingDate,
    String? remark,
  }) => SampleFormValues(
    sampleCode: sampleCode ?? this.sampleCode,
    sampleName: sampleName ?? this.sampleName,
    model: model ?? this.model,
    specification: specification ?? this.specification,
    grade: grade ?? this.grade,
    brand: brand ?? this.brand,
    manufacturer: manufacturer ?? this.manufacturer,
    structuralPart: structuralPart ?? this.structuralPart,
    representQuantity: representQuantity ?? this.representQuantity,
    sampleQuantity: sampleQuantity ?? this.sampleQuantity,
    batchNumber: batchNumber ?? this.batchNumber,
    supplyUnit: supplyUnit ?? this.supplyUnit,
    arrivalDate: arrivalDate ?? this.arrivalDate,
    samplingDate: samplingDate ?? this.samplingDate,
    remark: remark ?? this.remark,
  );
}

/// 底部弹窗样品编辑器（android SampleEditorSheet.kt 镜像，ModalBottomSheet
/// 单列滚动态，14 字段+扩展属性段）：create=空表单+编号自动预填（可改）
/// +ext defaultValue 仅新建预填；edit=样品现值回填（web openCreate/openEdit
/// 同构）。保存 saving 禁连点；sampleCode 空白→禁保存+内联红字「样品编号
/// 必填」（唯一必填）；保存失败（onSave=false）→弹窗内红字+onFail 分区红条
/// 双可视，弹窗保持打开可重试；取消/滑动关（pop）不算失败不挂红条。
/// 四码表源由分区控制器装载（同 code 不重拉），本弹窗只消费快照。
class SampleEditorSheet extends StatefulWidget {
  const SampleEditorSheet({
    required this.editing,
    required this.createSampleCode,
    required this.dicts,
    required this.onSave,
    required this.onFail,
    super.key,
  });

  /// 编辑目标（null=create）。
  final Sample? editing;

  /// create 自动预填编号（`${commissionCode}-S(已有数+1)`，可手改）。
  final String createSampleCode;

  /// 四码表选项快照（loading=true 门控下拉区）。
  final SampleDictOptions dicts;

  /// 保存缝（控制器 save：sampleCode 空白早退 false 不发请求）；true=成功
  ///（弹窗关），false=失败（弹窗内红字+onFail 分区红条）。
  final Future<bool> Function(SampleFormValues form) onSave;

  /// 失败可视缝（分区红条「样品保存失败，请检查网络后重试」）。
  final VoidCallback onFail;

  @override
  State<SampleEditorSheet> createState() => _SampleEditorSheetState();
}

class _SampleEditorSheetState extends State<SampleEditorSheet> {
  late SampleFormValues _form = _initialForm();

  bool _saving = false;
  String? _saveError;

  /// 编辑器初值：edit=样品现值回填；create=空表单+编号自动预填（android
  /// sampleEditorInitial 同构）。
  SampleFormValues _initialForm() {
    final s = widget.editing;
    if (s != null) {
      return SampleFormValues.fromSample(s);
    }
    return SampleFormValues(sampleCode: widget.createSampleCode);
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() {
      _saving = true;
      _saveError = null;
    });
    final ok = await widget.onSave(_form);
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop();
    } else {
      setState(() {
        _saving = false;
        _saveError = '保存失败，请重试';
      });
      widget.onFail();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    // 键盘弹出避让（viewInsets 底衬）+ 单列滚动态（isScrollControlled 由
    // 分区侧 showModalBottomSheet 承接）。
    return Padding(
      key: const Key('sample_editor_sheet'),
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SizedBox(
        height: double.infinity,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                widget.editing == null ? '新建样品' : '编辑样品',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              _textField(
                label: '样品编号 *',
                value: _form.sampleCode,
                errorText: _form.sampleCode.trim().isEmpty ? '样品编号必填' : null,
                onChanged: (v) => _patch(_form.copyWith(sampleCode: v)),
              ),
              _textField(
                label: '样品名称',
                value: _form.sampleName,
                onChanged: (v) => _patch(_form.copyWith(sampleName: v)),
              ),
              _dictSelectField(
                label: '型号',
                value: _form.model,
                options: widget.dicts.models,
                loading: widget.dicts.loading,
                onChanged: (v) => _patch(_form.copyWith(model: v)),
              ),
              _dictSelectField(
                label: '规格',
                value: _form.specification,
                options: widget.dicts.specifications,
                loading: widget.dicts.loading,
                onChanged: (v) => _patch(_form.copyWith(specification: v)),
              ),
              _dictSelectField(
                label: '等级',
                value: _form.grade,
                options: widget.dicts.grades,
                loading: widget.dicts.loading,
                onChanged: (v) => _patch(_form.copyWith(grade: v)),
              ),
              _dictSelectField(
                label: '牌号',
                value: _form.brand,
                options: widget.dicts.brands,
                loading: widget.dicts.loading,
                onChanged: (v) => _patch(_form.copyWith(brand: v)),
              ),
              _textField(
                label: '生产厂家/产地',
                value: _form.manufacturer,
                placeholder: '如：沙钢集团、海螺水泥',
                onChanged: (v) => _patch(_form.copyWith(manufacturer: v)),
              ),
              _textField(
                label: '结构部位',
                value: _form.structuralPart,
                placeholder: '如：一层柱A-3',
                onChanged: (v) => _patch(_form.copyWith(structuralPart: v)),
              ),
              _textField(
                label: '代表数量',
                value: _form.representQuantity,
                placeholder: '如：60t、200个',
                onChanged: (v) => _patch(_form.copyWith(representQuantity: v)),
              ),
              _textField(
                label: '样品数量',
                value: _form.sampleQuantity,
                placeholder: '如 1 组 / 3 根',
                onChanged: (v) => _patch(_form.copyWith(sampleQuantity: v)),
              ),
              _textField(
                label: '出厂编号/批号',
                value: _form.batchNumber,
                placeholder: '如 GB2024-0832',
                onChanged: (v) => _patch(_form.copyWith(batchNumber: v)),
              ),
              _textField(
                label: '供销单位',
                value: _form.supplyUnit,
                onChanged: (v) => _patch(_form.copyWith(supplyUnit: v)),
              ),
              _dateField(
                label: '进场日期',
                value: _form.arrivalDate,
                onPick: (v) => _patch(_form.copyWith(arrivalDate: v)),
              ),
              _dateField(
                label: '取（制）样日期',
                value: _form.samplingDate,
                onPick: (v) => _patch(_form.copyWith(samplingDate: v)),
              ),
              _textField(
                label: '备注',
                value: _form.remark,
                onChanged: (v) => _patch(_form.copyWith(remark: v)),
              ),
              _extSection(context, const <ExtFieldDef>[]),
              if (_saveError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    _saveError!,
                    style: TextStyle(color: colorScheme.error, fontSize: 12),
                  ),
                ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('取消'),
                  ),
                  const SizedBox(width: 12),
                  FilledButton(
                    // sampleCode 唯一必填（trim 后非空）+ saving 防连点。
                    onPressed: _saving || _form.sampleCode.trim().isEmpty
                        ? null
                        : _save,
                    child: Text(_saving ? '保存中…' : '保存'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _patch(SampleFormValues next) => setState(() => _form = next);

  /// 扩展属性段（标题「扩展属性」，报告名称界面 schema 驱动；**2026-12-01
  /// 用户裁定 ext schema 契约退役，live 恒空面板**——空 schema=空面板不渲染，
  /// android SampleExtFields 空表早退同构；ext 采集面归样品维护 extDefs 表单）。
  Widget _extSection(BuildContext context, List<ExtFieldDef> fields) {
    if (fields.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text('扩展属性', style: Theme.of(context).textTheme.titleSmall),
        ),
        for (final field in fields)
          _textField(label: field.label, value: '', onChanged: (_) {}),
      ],
    );
  }

  Widget _textField({
    required String label,
    required String value,
    String? errorText,
    String? placeholder,
    required ValueChanged<String> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: _BoundTextField(
        label: label,
        value: value,
        errorText: errorText,
        placeholder: placeholder,
        onChanged: onChanged,
      ),
    );
  }

  /// 四码表纯下拉（2026-12-13 用户终裁「web 正典 DictSelect 纯下拉为准」——
  /// 可输自由值形态退役）：readOnly 展示+点选弹菜单；首项「——」清值（选中写
  /// 空串）；既有值不在选项集→追加显示不静默丢值（dictSelectItems 同款）。
  /// 码表源加载中→行内「{label} 加载中…」不渲染下拉区（web InlineLoading
  /// 同款门控）。
  Widget _dictSelectField({
    required String label,
    required String value,
    required List<String> options,
    required bool loading,
    required ValueChanged<String> onChanged,
  }) {
    if (loading) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(
          '$label 加载中…',
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: InkWell(
        key: Key('sample_dict_select_$label'),
        onTap: () => _openDictMenu(label, value, options, onChanged),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
            suffixIcon: const Icon(Icons.arrow_drop_down),
          ),
          child: Text(value.isEmpty ? ' ' : value),
        ),
      ),
    );
  }

  void _openDictMenu(
    String label,
    String value,
    List<String> options,
    ValueChanged<String> onChanged,
  ) {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: ListView(
          key: const Key('sample_dict_menu'),
          shrinkWrap: true,
          children: [
            for (final item in dictSelectItems(value, options))
              ListTile(
                title: Text(item),
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  // 「——」清值哨兵=写空串；其余项原值落字段。
                  onChanged(item == dictClearLabel ? '' : item);
                },
              ),
          ],
        ),
      ),
    );
  }

  /// 日期字段（只读框→Material DatePicker；ISO 存取，UTC 取日防时区翻日——
  /// 取日历字段用 DateTime.utc 重新构造，receipt_form_page _DateField 同构）。
  Widget _dateField({
    required String label,
    required String value,
    required ValueChanged<String> onPick,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: _SheetDateField(label: label, value: value, onPick: onPick),
    );
  }
}

/// 受控文本字段（VM/表单态为真源，外部回填经 didUpdateWidget 回写控制器，
/// receipt_form_page _BoundTextField 同构）。
class _BoundTextField extends StatefulWidget {
  const _BoundTextField({
    required this.label,
    required this.value,
    this.errorText,
    this.placeholder,
    required this.onChanged,
  });

  final String label;
  final String value;
  final String? errorText;
  final String? placeholder;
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
    return TextFormField(
      controller: _controller,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.placeholder,
        errorText: widget.errorText,
        border: const OutlineInputBorder(),
      ),
      onChanged: widget.onChanged,
    );
  }
}

/// 弹窗内日期字段（sheet 自持选择器状态，page 侧 _DateField 同语义）。
class _SheetDateField extends StatefulWidget {
  const _SheetDateField({
    required this.label,
    required this.value,
    required this.onPick,
  });

  final String label;
  final String value;
  final ValueChanged<String> onPick;

  @override
  State<_SheetDateField> createState() => _SheetDateFieldState();
}

class _SheetDateFieldState extends State<_SheetDateField> {
  Future<void> _pick() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _parseUtc(widget.value) ?? _todayUtc(),
      firstDate: DateTime.utc(2000, 1, 1),
      lastDate: DateTime.utc(2100, 12, 31),
    );
    if (picked == null || !mounted) return;
    // UTC 取日（SKILL 纪律，禁裸 .toUtc() ±8 时区翻日）。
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
    return InkWell(
      onTap: _pick,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: widget.label,
          border: const OutlineInputBorder(),
          suffixIcon: const Icon(Icons.calendar_today_outlined),
        ),
        child: Text(widget.value.isEmpty ? ' ' : widget.value),
      ),
    );
  }
}
