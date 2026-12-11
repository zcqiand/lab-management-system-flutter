import 'package:built_collection/built_collection.dart';

/// ext 补录字段定义族（app 面本地件，2026-12-11 techreq decimal 契约批随批落 app 面）：
/// 原 shared 契约 ExtFieldDef/ExtFieldDefType/ExtFieldDefSource 三模型已随 2026-12-01
/// 用户裁定退役（预览前补录弹窗退役，ext 字段在样品维护录入）——live 契约
/// report-names 无 ext_fields，Wire/生成面不再携带，补录门显式空态。react
/// ExtFieldDefLike（SampleExtFieldsModal.tsx）/ android core ExtFieldDef 本地件同姿势
/// 先例：类型落 app 面本地件，生成区保持机械单源（禁手改）。
///
/// 成员名照录退役生成形状（required_/source_ 尾下划线为退役 built_value 惯例名），
/// 页面/控制器消费代码零改动；live 装载路径 defs 恒空（SampleExtController.load /
/// ReportPreviewController._gateFields 注记在案），非空 defs 仅测试注入面可达。
class ExtFieldDef {
  const ExtFieldDef({
    required this.key,
    required this.label,
    required this.type,
    this.required_,
    this.options,
    this.tag,
    this.source_,
  });

  final String key;
  final String label;
  final ExtFieldDefType type;
  final bool? required_;
  final BuiltList<String>? options;
  final String? tag;
  final ExtFieldDefSource? source_;
}

/// 退役契约枚举照录（Values: text,number,date,select）。
enum ExtFieldDefType { text, number, date, select }

/// 退役契约枚举照录（Values: sample,receipt）。
enum ExtFieldDefSource { sample, receipt }
