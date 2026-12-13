// @entry M03.F09.I03
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import 'package:lab_management_system_flutter/features/report_preview/pdf_preview_vm.dart';

/// Ready 态渲染面构造（测试注入缝：widget test 环境不挂 syncfusion 平台面，
/// 注记在 Task 12 报告——成功渲染真面留给 live 冒烟 T15）。
typedef PdfViewerBuilder = Widget Function(Uint8List pdfBytes);

/// 生产渲染面：syncfusion `SfPdfViewer.memory` 内存 bytes 加载（web=pdf.js
/// 内核 / android=原生引擎一体；web 资产注记见 web/index.html 头注释）。
Widget defaultPdfViewerBuilder(Uint8List pdfBytes) =>
    SfPdfViewer.memory(pdfBytes);

/// 报告 PDF 预览屏（报告 PDF 预览链 Task 12；android `ReportPdfPreviewScreen`
/// 同构，react ReportPreviewModal renderPreview 链展示面同位）：全屏 overlay
/// （队列页 previewTarget 非空早退路由），顶行「关闭」钮 +「报告预览」标题；
/// VM 三态分支 Loading→「生成预览中…」、Error→红字「预览失败：`<message>`」
/// （message 原样上浮，三文案 `模板未登记`/`暂无报告模板`/`打印服务不可达`
/// dart 侧 VM 先拦后渲染，屏层不发请求兜底）、Ready→syncfusion 内存 bytes
/// 渲染（设计 D5 首版无缩放手势/打印花样；ext 补录门=2026-12-01 extFields
/// 契约退役后显式空态，无门）。屏层只消费 VM 状态，不触碰缝。
class PdfPreviewPage extends ConsumerStatefulWidget {
  const PdfPreviewPage({
    required this.target,
    required this.onClose,
    this.viewerBuilder = defaultPdfViewerBuilder,
    super.key,
  });

  /// 预览目标（队列行整单 id+categoryCode，android ReportPdfPreviewScreen
  /// 入参同位）。
  final PdfPreviewTarget target;

  /// 关闭回路（队列页置回 null 回队列）。
  final VoidCallback onClose;

  /// Ready 态渲染面构造（生产=syncfusion；测试注入假面钉挂载契约）。
  final PdfViewerBuilder viewerBuilder;

  @override
  ConsumerState<PdfPreviewPage> createState() => _PdfPreviewPageState();
}

class _PdfPreviewPageState extends ConsumerState<PdfPreviewPage> {
  @override
  void initState() {
    super.initState();
    // Task 11 队列入口同款微任务起动（initState 内禁 await）。
    Future.microtask(() => ref.read(pdfPreviewVmProvider).load(widget.target));
  }

  @override
  Widget build(BuildContext context) {
    final vm = ref.read(pdfPreviewVmProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('报告预览'),
        actions: [
          TextButton(onPressed: widget.onClose, child: const Text('关闭')),
        ],
      ),
      body: ValueListenableBuilder<PdfPreviewState>(
        valueListenable: vm.state,
        builder: (context, state, _) => switch (state) {
          PdfPreviewLoading() => const Center(child: Text('生成预览中…')),
          PdfPreviewError(:final message) => Center(
            child: Text(
              '预览失败：$message',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
          PdfPreviewReady(:final pdfBytes) => widget.viewerBuilder(pdfBytes),
        },
      ),
    );
  }
}
