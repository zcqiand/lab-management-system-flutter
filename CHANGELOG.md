# 更新日志

## [Unreleased]

- **shared 5.147 分页 @doc 校准镜像（2027-01-01，shared 0888649）**：gen-shared regen
  生成物（op/model 描述注释面漂移，纯描述零线格式）；shared 侧通用 `Page<T>` 中性化 +
  切片域 8 op 语义落定见 shared CHANGELOG 正典条。


- feat(print-al): **报告预览链 Accept-Language + ORG_INFO 六语镜像（2026-12-31，四仓镜像波④收官，正典=lab-nextjs 六语化批 v0.4.0-20261231，vue 仓 a596e5a 波① / react 仓 874868d 波② / angular 仓 c3079fc 波③）**——①print render 请求始终带 `Accept-Language: <当前 UI locale>`（zh-CN 也带，与 nextjs 逐字节同形；仅 render 步带，templates/schema 两步不带），print 侧按头选模板语种；②机构信息 `kOrgInfo: Map<String, OrgInfo>` 六语常量（`lib/features/report_preview/org_info.dart`，nextjs 逐字拷贝仅形状适配 Dart——`OrgInfo` 复用 report_template_data.dart 既有 8 字段 const 构造；zh-CN=原单例值逐字保真，译名用户批 2026-12-31），`PdfPreviewVm` 机构栏随 UI locale 出对应译名，替换原 `org: null` 恒空缺口。接线：`PrintChain.render`/`DioPrintChain.render` 接口加 `{required String locale}`（生成 client 原生 `printRenderPrint` headers 参数传 `Accept-Language` 头，print_api.dart:199 零生成器改动）；`renderReportPdfWithCode` 加 `{required String locale}` 透传；`PdfPreviewSeams` 新缝 `localeRead: String Function()`，VM load 编排 `localeRead()` 读数 → `TemplateAssembleInput(org: orgInfoFor(locale))` + render 透传；`orgInfoFor` 未知键 throw StateError（fail-fast 禁兜底——ADR-0019 同族）；`pdfPreviewVmProvider` 传 `localeRead: () => ref.read(localeProvider)`。测试 red-first 4 例（fnTest M03.F09.I03）：VM 级 3 例（en→render locale + jgmc=kOrgInfo[en].orgName / zh-CN→中文机构名 / 未知 locale 'xx'→StateError 原样上浮且 print 零调用）+ dio 级 1 例（http_mock_adapter probe 断 render 请求头 Accept-Language: en + templates/schema 两步无该头外溢）；fake PrintChain 构造点（vm/page 两测试文件）随接口补 locale 签名与 localeRead 缝。phase lock：flutter 栈不在 phase_paths 映射，手动 `phase.py --to red` 正门入红，L4 红证 2027-01-01T04:58:30+0800（编译红：locale 具名参数缺失）→出红→实现→新例 4/4 + 两文件 20/20 绿→仓全量 flutter test 260/260 绿→全门 L0-L5 exit 0（首轮 L1 dart format 红，format 落盘后全绿）。契约零改动（print 侧上批已钉），四仓镜像波收官（vue/react/angular/flutter 全落地），无遗留兄弟仓待办。

- feat(i18n): 参考数据展示层五语接线（refdata-i18n Task 13 移动栈镜像波，react pickI18n 正典回退语义同构）——新增 `lib/core/i18n/pick_i18n.dart` 纯函数（`i18n?[locale] ?? value`，不跨语言回退）+ `pick_i18n_test.dart` 4 测（TDD red-first：loading 红证→实现转绿）；Riverpod `localeProvider` 通道接线五展示面：报告名称下拉（关闭态选中值 `_reportNameDisplay`+选项列表）、判定/检测依据 chip（标准名）、检测参数 chip（`parameterLabel` name+unit 双接，react 检测能力列表同款，签名增 locale 参）、样品管理报告类别副行（`sampleCategoryLabelProvider` watch localeProvider 切换重解析）；既有 `param_candidates_test` 两例随签名补 'zh-CN' 实参语义不变；报告 PDF 模板链不接线（print/模板翻译族挂账）。gate L0-L5 全绿。
- feat(i18n): **六语登录镜像波（2026-12-26，TDD red-first，全门 L0-L5 exit 0）**——同批用户需求「saas+lab 案例仓增加英/日/简/繁/德/西六语，登录时选语言并确保界面不变形」（方案 A：Phase 1 只译 UI chrome，数据库/测试数据/后端契约零改动，CT 无需同步；Phase 2 参考数据 code→label 映射挂账）。实现：零依赖 Dart i18n 内核 `lib/core/i18n/{messages,locale_store,locale_controller,language_switcher}.dart`（zh-CN 默认 + zh-TW/en/ja/de/es；原生语言名；`translate` 占位符替换 + 未知 key 回退；`lab.locale` 落 SharedPreferences 复用既有依赖、不新增 lock 外库；Riverpod LocaleController 持久化 + main 预载初始 locale）+ 登录页挂载 `LanguageSwitcher`（DropdownButton isExpanded，置于后端切换器之后，防长语言名撑破 320 列宽且不挤动既有后端菜单）；登录页标题/字段/按钮/后端切换器（当前项 + 注册表选项）全量 t() 化，AppBar 标题与长选项 ellipsis；BackendConfigPage 标题/选择后端/保存同步六语；登录图标量测试对六语逐一切换断言无布局溢出异常；现状 SSO 入口已退役（2026-12-13 用户令①），本波不做 SSO locale 随行。测试：`test/core/i18n/i18n_test.dart` 5 例 + `test/core/auth/login_i18n_test.dart` 4 例 + `test/core/backend/backend_config_i18n_test.dart` 1 例（共 10 例）；全量 gate L0-L5 exit 0（54 功能条目引用完整，软告警 40 既有基线）。兄弟仓同步清单：Web 八仓（nextjs/react/vue/angular × saas+lab）先行收官；saas-flutter 同批收官；跨仓共享 i18n SSOT 升格 shared 需人批；Phase 2 参考数据翻译挂账。
- chore(gen-shared): M06/M04 双过滤接入 + rules 生成源切 shared keep 产物（REQ-2026-044 批④ ADR-0062 SSOT 回归 shared，2026-12-14）——本仓双消费：shared 面 gen 源经家族单一 filter `--drop-tags` 裁回批②摘面形状（零 diff 维持）；rules 面（step 4）源从 rules 仓本地 yaml（批④ 已删）切到 shared 全量 spec 的 `--keep-tags` 过滤产物 `_work/gen/rules-openapi.yaml`（语义≡原 rules yaml 三向验证在案），rules_api 包布局/import/修补全链不动；lib/generated/rules_api/analysis_options.yaml 随重写一次性格式归一（旧 committed 件带 BOM+mojibake 编码伤，新件净 UTF-8）。gate L0-L5 全绿。兄弟仓同步：8 后端栈 drop 同形状同批；swift/android/harmonyos 不进过滤波（全量 spec 直吃零 diff）。
- **M06/M04 摘面随波：rules 双源 gen + import 重映射 + serializers 归位
  （REQ-2026-044 批②，2026-12-14；ADR-0061 2026-12-13 人裁）**：shared 契约
  M06/M04 route 面已摘除（shared Task 2），本仓消费的 M06/M04 client 改由
  rules 仓 OpenAPI 双源生成：
  - `scripts/gen-shared.sh` step 4/4：rules 源 dart-dio gen 落
    `lib/generated/rules_api/`（独立包 pubName=lab_rules_generated；修补①②/
    自 import 改写/守卫/格式化全量复用 shared 侧形状；analysis_options include
    路径差一级 `../../`→`../../../`；freshness 由 rules 仓 gate 承担，不入
    ADR-0026 marker）。
  - shared 生成物清零 M06/M04：calc/inspection_*/report_names/technical_
    requirements/param_interfaces/report_name_interfaces 8 API + ~90 模型删除，
    serializers 同步收缩；`lib/generated/rules_api/` 承接全部 8 API + 模型。
  - 16 个消费文件 import 重映射：rules barrel（`lab_rules_generated.dart`
    `hide standardSerializers`，standardSerializers 双包同名撞名 hide 掉 rules
    侧保 shared 侧唯一）+ 3 个不再用 shared barrel 的 import 清除。
  - **serializers 归位（L4 实锤指纹 2026-12-14）**：rules 生成物是独立 dart-dio
    包，rules 模型只在其本包 standardSerializers 注册；构造第二位置参数必填
    （可选缺省只在聚合类 LabRulesGenerated 上）——传 shared serializers 解码即
    `Unknown type on deserialization` → 空列表/空响应（三源字典 ~24 用例 + 1
    fixtures 用例红）。修法=14 处构造/解码点统一 `import .../rules_api/
    serializers.dart as rules_serializers` 传 `rules_serializers.standardSerializers`
    （receipt_providers 4 provider + 6 receipts 测试文件 + receipt_fixtures_test）。
  - 门禁 L0-L5 全绿（gate exit 0，242 用例）；`.state/last-gen-shared.json`
    marker 刷新（shared SHA）。
  - 兄弟仓同步清单：shared（M06/M04 摘面，批①已入）；rules（OpenAPI 真源，
    批①已入）；其余前端仓（nextjs/react/vue/angular）各自随批镜像。

- **restore whoami 自愈收编身份位（2026-12-13 用户 live 实报：刷新页面后报告
  审核队列 act 三钮全灰）**：`AuthController.build()` restore 原为乐观式
  `const Authed()` 双空身份（userId/displayName 空）→ 队列页 `_resolveOperator`
  落 null → 审核通过/退回数据录入/撤回永久禁用。正解=镜像 android 正典
  `AuthViewModel.restore()` whoami 自愈：有 token 先 GET /api/auth/me 校验并
  水合身份位（displayName 空串回退 username，RF#1 同链）；whoami 失败
  （401 死会话/网络不可达/响应缺 user）清密回 Anonymous，不静默留死会话；
  restore 路径不经 guard。ADR-0019 禁 demo 字面量兜底，水合是唯一正解。
  - 测试：auth_controller_test 4 新用例（水合/displayName 直用/401 清密/
    网络清密）红转绿；account_page_test 两用例 meCount 期望 +1（tap 首读
    AuthController 触发 restore whoami 计入）。全量 242 绿，gate L0-L5 全绿。
  - 兄弟仓同步清单：android 正典本就有 whoami 自愈，无需同步；其余栈
    restore 形状各自独立，不涉本修复面。

- **跨仓 CORS 白名单补 flutter dev origin（表单镜像批 Task 14，2026-12-13）**：
  本批 flutter web dev（`http://localhost:5208`）直连 rules 5214 / print 5215，
  两后端 CORS 白名单同批补 origin：
  - rules（`.env.example` 补 `localhost:5208` + `127.0.0.1:5208` 双形态，镜像
    2026-12-12「127.0.0.1≠localhost」指纹；`tests/routes/cors.test.ts` 新钉 5208
    双形态预检 204 + 回显 Allow-Origin + credentials:true，vitest 3/3 绿）；
  - print（`.env.example`/`.env.test` 补 `localhost:5208`；PrintApiTest test
    property 白名单补 5208 + 新钉 `corsPreflightFlutterOriginAllowed`，mvn test
    60/60 绿）。
  两仓服务端代码零改动（逗号/CSV 拆分白名单本就支持多 origin）；deploy 脚本
  prod 白名单（lab-flutter.xiangru.uk）未动——flutter prod 直连 rules/print
  属后续批，本批仅 dev origin。
  - 兄弟仓同步清单：rules、print（上述 CORS 件）；shared/contract-test 无仓内
    改动（CORS 非端点/DTO 契约面）。

- **M03 镜像树重排对齐 shared BASE 语义 + trace 锚换号（表单镜像批 Task 13，
  2026-12-13 人裁 spec「已裁 1」走 tree-change --approve 正门）**：
  - 树（docs/functions/function-tree.md，17 changes 提案已批已焚）：M03.F01
    react 错位编号翻 BASE 正典——I02=接样单详情（双挂 F09.I01）/I03=创建/
    I04=更新/I05=删除（新增）/I11=接样三态过滤器（新增，已上线凭
    REQ-2026-002 GA）；I07 追平 BASE 改述（补录弹窗退役）；I08 并入提交
    按钮语义；F05/F06 旧 I01（查询+标题）/I02（查看详情）错位语义退役入
    废弃段，act 行语义归 I07/I05、三态过滤器新挂 I04（开发中）；F09.I03
    描述翻转（数据面摘要→PDF 预览）+翻已上线。
  - 锚迁移（lib @entry/注释 5 处 + 测试 6 文件全 `// fn:` 换号）：act 三动作
    按钮组 I04→I08；删除链 I03→I05；详情→编辑入口 I02→I04；三态过滤
    I01→I11（列表）/F05.I04、F06.I04（队列）；队列退回/驳回按钮
    F05.I02→F05.I07、F06.I02→F06.I05；T8 挂账③ sample_editor_sheet 8 锚
    按语义分挂——create 面 6 锚→I03、③编辑态追加面双挂 I04、⑦edit PUT→
    I04、⑧删除→I05；详情字段表按 BASE shared-with 双挂（F09.I01 +
    F01.I02）；队列查询/标题两测留 F05.I01/F06.I01 已废弃 client anchor
    （react 先例）。
  - 验收：trace_cmd 重跑 130 测挂 27 ID（react 语义旧号 F05.I02/F06.I02
    清零）+ dart format 全仓 0 changed + 全量 239 例绿 + gate exit 0（L0-L5
    全绿）。
  - 兄弟仓同步清单：无（纯本仓镜像树/测试锚面；shared BASE 树零变更）。

- **报告 PDF 渲染屏落地（表单镜像批 Task 12，android `ReportPdfPreviewScreen`
  同构）**：
  - 新依赖 `syncfusion_flutter_pdfviewer: 35.2.17`（精确三段锁版；首例三方
    PDF 依赖，2026-12-13 用户明裁接受；本机 Flutter 3.47.6/Dart 3.13.5 满足其
    约束；pubspec.lock 随批）。
  - `lib/features/report_preview/pdf_preview_page.dart`（新建）：全屏 overlay
    消费 Task 11 `PdfPreviewVm` 三态——Loading→「生成预览中…」、Error→红字
    「预览失败：message」（三文案 dart 侧 VM 先拦后渲染，屏层零请求兜底）、
    Ready→`SfPdfViewer.memory` 内存 bytes 渲染；`viewerBuilder` 测试注入缝
    （widget test 环境不挂 syncfusion 平台面，成功渲染真面留给 T15 live
    冒烟）；ext 补录门=extFields 契约退役后显式空态，无门。
  - `report_phase_queue_page.dart`：Task 11 占位屏退役换正式渲染屏；
    **队列 provider 订阅上提**——早退分支前零订阅会把 autoDispose controller
    焚掉，关闭预览回来=全新 Loading 态且 initState 不重跑→永久 spinner
    （widget test 实付指纹，android collectAsState 不进 when 分支同构）。
  - `web/index.html`：syncfusion 官方 web 注记 pdf.js 4.9.155（与锁版 README
    同注）；dart 侧 `@JS('pdfjsLib')` 解析 window 全局，ES module 作用域不落
    window 故末行显式挂 `window.pdfjsLib`（功能等价补全，T15 live 验证面）。
  - 测试：`pdf_preview_page_test.dart` 5 例（Loading 文案/Error 三文案红字+
    零兜底/Ready bytes 透传挂载契约/生产构造面=SfPdfViewer.memory 实例钉/
    队列预览入口路由+关闭回路）；widget rig 双指纹在案——同型页连续 pump 须
    页面+ProviderScope 双 UniqueKey（Element 复用不重跑 initState、scope 复用
    保留旧容器 provider 值）。全量 239 例 + analyze 0 issue + gate exit 0。
  - 兄弟仓同步清单：无（纯本仓 UI/依赖面，零契约变更）。

- **报告预览 VM 编排链 + 队列行「预览」入口（表单镜像批 Task 11，android
  ReportPdfPreviewViewModel 位级同构，M03.F09.I03）**：
  - `pdf_preview_vm.dart` 八缝组（PdfPreviewSeams+PdfPreviewVm）——并发
    receipt/reportNames/links/seed → samples → 逐样品 records →
    templatePathFor → grid manifest → assemble → flatten → print 三步链；
    DioPrintChain 错误映射（!ok 解 {message}，status≥500/解不动 →「打印
    服务不可达」）；错误三文案逐字（模板未登记/暂无报告模板/打印服务
    不可达）；队列行「预览」钮整行 receipt 早退路由（占位屏，Task 12
    渲染屏替换）。
  - 测试：10 例含真 AuthInterceptor 401 换发单重放不循环；全仓 234 例绿 +
    gate L0-L5 exit 0。
  - 兄弟仓同步清单：无。
- **grid manifest 29 assets + template_registry（表单镜像批 Task 10，android
  GridManifestStore 镜像，M03.F09.I03）**：assets/templates ×29 逐字节拷自
  react src/data/templates（react 888e8f5 / android d9778ec 双源 diff 一致，
  来源记录 _work）；pubspec 目录级登记；parseGridManifest fail-fast
  （ignoreUnknownKeys 同构）+ loadGridManifests(open) 注入装载 +
  gridManifestBasenameFor stem 全等反查（禁数字前缀推导，ADR-0019）。
  测试 8 组钉数（盘面↔注册表全等 / 101 真件 92 cells / 全量 1981 cells /
  rootBundle 登记证明 / 前缀推导红）；全量 224 例绿 + gate L0-L5 exit 0。
  兄弟仓同步清单：无。
- **模板数据位级移植 reportTemplateData/Seed → Dart（表单镜像批 Task 9）**：
  react 正典 reportTemplateData.ts（828 行）/reportTemplateSeed.ts（259 行）
  位级同构移植，android ReportTemplate.kt/ReportTemplateSeed.kt 第二参照；
  期望值全部正典实跑 dump 钉数照抄（android T2/T3 dump + react canonical
  node dump 补 hash/toFixed/宽度钉面），禁自算。
  - report_template_seed.dart：stableHash `(h*31+charCodeAt)>>>0`（web 负值
    归一）/toFixed HALF_UP（BigInt 精确 double 十进制展开）/jsNum 同形渲染/
    requirement 族 + ReportTemplateSeed.init 幂等装载（parameters 200 全量 +
    technicalRequirements 全量，截断禁）。
  - report_template_data.dart：assembleConcreteReport（试件轴 15 行钉死 +
    padLine 全角补位）/assembleReport（参数轴 RN→param）/flattenForDocx
    （10 前缀 source 解析 + walkJsonPath + JS join 渲染 + 「—」空值兜底）/
    resolveTemplateCode basename 全等反查（ADR-0019）/GridManifest 形状
    （Task 10 装载上游）。
  - 测试 12 组全对拍钉数（stableHash 8 / toFixed 12 含 1.005→1.00 边界 /
    displayWidth 5 / concrete row 逐字 / flatten 定位 / 参数轴 / record
    path）；全量 216 例绿 + analyze 0 + gate L0-L5 exit 0 + web release
    build √。
  - 兄弟仓同步清单：无。
- **EDIT 态样品管理分区 + SampleEditorSheet（表单镜像批 Task 8，android
  正典镜像，锚 M03.F01.I02）**：
  - sample_manager_section.dart（分区+VM：autoDispose family 按 receipt 起
    VM、bootstrap 由分区 initState 驱动——riverpod 3 family Notifier 跨
    scope 复用实例+状态指纹；nextSampleCode=commissionCode-S(n+1)；
    save/delete 失败红条双可视；四码表 rules 基址+links 失败退化全量；
    payload 空值显式 "" / ext 显式 {}）。
  - sample_editor_sheet.dart（ModalBottomSheet 14 字段+ext 恒空面板；
    dictSelectItems 纯函数「——」清值哨兵+未知值追加；四码表纯下拉 loading
    门控；sampleCode 唯一必填禁保存+内联红字；保存失败弹窗内红字+弹窗
    不关）；EDIT 态挂载分区 + inspectionCatalogApiProvider（rulesDio）。
  - 测试：8 例全锚 M03.F01.I02（flutter 树 F03 随手机端 descope 已废弃，
    android 正典锚 M03.F03.* 不可移植）；UrlRequestMatcher(matchMethod:
    true) 指纹在册（缺省不比 method，同路径 GET/POST 后注册者胜=假空列表
    假红根因）；全量 204 例绿 + analyze 0 + gate L0-L5 exit 0。
  - 兄弟仓同步清单：无。
- **依据与参数分区 + 候选墙三级塌缩（表单镜像批 Task 7，android
  BasisSectionContent / ReceiptCandidates.kt 镜像）**：
  - param_candidates.dart 纯函数引擎：candidatesForRole 保序过滤 /
    unionParamCodes 跨组去重并集 / parameterCandidates 三级塌缩（并集 >
    报告关联 > 全部）/ parameterLabel chip 文案 name（unit）全角括号；VM
    并集装载收进引擎（T4 装载链语义不动：快照比对/同触发链/单标准失败
    空集；追加测三件：回填=手选同触发链、两 basis 先后改只有后者落位、
    单标准失败空集不炸）。
  - 表单页依据与参数分区全量落地：sources 门控行内 loading「来源加载中…」
    + 失败红条；判定/检测依据 FilterChip 组（`code name`，空文案「（该
    报告名称未关联标准）」）+ 检测参数墙（空文案「（无参数）」，三态提示
    paramHint）；候选关联面屏层拉取（report-names/links/standard 双角色 +
    links/parameter 随 categoryCode 顺序装载，stale 判废）；standardParamLinks
    缝接真字典 inspectionDictionaryListStandardParameterLinks。
  - 测试：widget 追加测 ⑪-⑬（sources 未装载 loading+保存禁用/塌缩链路
    端到端/参数字典空「（无参数）」）；196 例绿 + gate L0-L5 exit 0。
  - 兄弟仓同步清单：无。
- **create 同屏切 EDIT 流转 + pop 重载缝收口（表单镜像批 Task 6，android
  ReceiptScreens.kt/rememberSampleReceipt 镜像）**：
  - 表单页：create 成功 VM 切 EDIT（Task 4 供）→ 标题翻「编辑接样单」、
    receiptId=新 id、**不导航**；EDIT 态屏层按 receiptId **补拉 receipt 本体**
    （`_ensureSampleReceipt`，已拉到同 id/同 id 在途不重发，失败→保持 null=
    样品分区不渲染（Task 8 挂点），表单主流程不受影响）——样品编号前缀真源
    （commissionCode）为 Task 8 样品管理分区供数。
  - **pop 重载缝收口**（Task 5 挂账「表单关闭回详情/列表的重载缝」）：列表
    「新建」与详情「编辑接样单」两 push 处改 await + 返回刷新——列表 silent
    刷新（保过滤器，刷到含新单）；详情按 id 重载。
  - 测试：表单页 ⑧（标题翻转 + 命名路由 pop 零计数，弹层 pop 不计）/⑨（
    EDIT 补拉 GET 一次）；列表 pop 回刷新到含新单（同路径 GET/POST 折单
    handler 按 method 分流——SKILL 指纹：UrlRequestMatcher 只比 path，POST
    后注册顶掉 list GET）；详情 pop 回按 id 重载（锚推入后基线计数，补拉
    与重载同路径分流）。红先：四新测首跑红（pop=2 弹层误计/补拉 0/列表
    0 刷新/详情 0 重载），实现后绿。全量 179 例 + gate exit 0。
  - **评审 Round 1 Important 修复**：`onStateChanged` 卸载守卫置首——保存后
    立即返回、POST 在 pop 后才回的场景，success 流打到已 dispose 的 State
    （`ref.read`/`setState` after dispose=unhandled 异常源）；mounted 门先于
    补拉与 setState。回归钉 ⑩（保存在途卸载表单：三拍分离实测指纹——pageBack
    tap 与 pop 动画同帧，须先 pump 一帧起跑动画再 pump 时长走完；回包 delay
    1500ms + 前置断言「回包前元素已卸载」），守卫摘除复验=红（setState after
    dispose 实锤）、复挂=绿。全量 180 例 + gate exit 0。
- **表单页四分区重写三区落地（表单镜像批 Task 5，android ReceiptScreens.kt
  形状镜像）**：
  - `receipt_form_page.dart` 重写为四可折叠分区骨架（基本信息/送检信息/
    依据与参数/备注；依据分区归 Task 7）：合同/报告名称只读下拉（关闭态显
    `contractCode　projectName`/报告 name，未知 code 回退显 code，无占位
    option 值空+红字，选择面=底部弹层 Flutter idiomatic，EDIT 态禁点锁死）+
    六单位只读卡（contractSummary 带出，缺失显 `—`）+ 委托书编号
    placeholder/必填三键错误文案逐字上屏 + 委托日期 DatePicker（UTC 取日，
    禁裸 .toUtc()）+ 样品来源/检测类别固定值域（施工送检/现场抽样/监督抽查、
    委托检验/见证取样/监督抽查）+ 复验方式 RetestMode label 映射
    （无/双倍复验/原样复验）+ 取样地点/见证人四联系人（电话键盘）+ 备注。
  - **「接收人」字段删除**：receivedBy 会话派生（VM displayName 空串回退
    username），页面无手填入口；身份从 authControllerProvider Authed 装配。
  - **receipt_form_controller.dart 退役**：页面改直接消费 ReceiptFormVm
    （Task 4）；detail 页 Form Success 重载监听随之摘除（create 成功同屏切
    EDIT 不 pop——重载缝归 Task 6 收口）。旧 4 条页面 widget 测试退役
    （submit/防抖/省键语义已由 receipt_form_vm_test 钉死），「创建提交走
    VM POST + saving 期禁点」迁新测试 ⑦；receipt_act「编辑入口预填」迁移到
    新表单面（委托书编号 * 回填 + 接收人缺席）；receipt_detail「保存重载」
    随 controller 退役（见上重载缝注）。新增 `contractsApiProvider`。
  - 测试：页面 7 例（六断言 + 创建提交防抖），全锚 `// fn: M03.F01.I03/I04`。
- **表单 VM 状态机 ReceiptFormVm（表单镜像批 Task 4，android
  ReceiptFormViewModel.kt 逐函数镜像，锚 M03.F01.I03/I04）**：
  - 17 字段状态 + 默认值策略（委托日期=今天 UTC 取日构造/样品来源/检测
    类别/复验方式固定首项）+ onContractSelected 四联系人覆写（witness 恒
    覆写，contract 非 null 才覆写）+ onReportNameSelected 清空链（三列表+
    selectedParamCodes 并集塌缩同步清）+ loadForEdit 回填（commissionDate
    空串→今天；contractSummary 按 contractId 走 ContractsApi 带出；失败
    loadFailed=true 表单仍可用）+ 省键提交编码（可选文本 trim 空→null/
    三列表空→null/receivedBy displayName 空串回退 username）+ 必填三键
    errors 文案逐字不发请求 + create 成功同屏切 edit receiptId 落位
    （Task 6 UI 钩子）。
  - 标准并集装载收进 VM（快照比对防旧响应覆盖；单标准失败按空组计）。
  - 测试 12 例；contractJson fixture 进 receipt_fixtures.dart 共享面。
  - 兄弟仓同步清单：无。
- **三源字典装载 loadReceiptFormSources（表单镜像批 Task 3，android
  ReceiptFormSources.kt 镜像，锚 M03.F01.I03）**：
  - report-names/standards/parameters 三源并发装载（page=1，pageSize
    200/200/1000——parameters=1000 钉死 IP-0548.. 高位编码参数分页截断
    实付坑，query 全走生成 API 参数）；每源独立容错：单源失败（非 2xx
    DioException/网络异常）→ 该源空列表 + failed=true，其余两源照常
    （合并错误条 + 表单仍可用）；纯 dart 无 UI 依赖，Task 4 VM / Task 7
    候选墙直接消费。
  - 测试四件：三 query 钉面 wire 断言 / standards 500 / reportNames 连接
    异常 / 三源并行在途（maxInFlight=3 latch，串行实现被钉红——
    falsification 已验串行探针 maxInFlight=1 即红）。
  - gate L0-L5 全绿（flutter test 161 全过）。兄弟仓同步清单：无。
- **登录页后端选择器（表单镜像批 Task 2，android BackendSelector 同构，2026-12-13
  用户令「登录界面应该可以选后端」）**：
  - 新增 `lib/core/backend/known_backends.dart`（七栈注册表，key/label/dev 端口/
    prod 域名逐字对拍 android KnownBackends.kt；dev 表 host=localhost / prod 表
    `https://lab-<key>.xiangru.uk` 禁 localhost）与 `backend_selector.dart`
    （选定落 prefs `backend.selected`、resolveKey 遗留脏值归一默认 nextjs、
    真切换清 token+会话复位回登录、等值重选不清、注册表外 key 抛 ArgumentError、
    prod 判定=kReleaseMode）。
  - **`API_BASE_URL` dart-define 键退役**：AppConfig 摘 getter+validator；
    会话基址改 `backendBaseUrlProvider`（选定项派生，dioProvider watch 重建——
    正典 getApiBaseUrl 每调解析同构）；首跑未选定 → 配置页
    （main.dart BackendConfigPage，android ConfigScreen 同构：注册表全项高亮 ✓
    禁点+保存即选定）；登录页挂「切换后端」下拉（android BackendSwitcherSection
    同构：busy 禁点/等值禁点/真切换清会话回登录）。新依赖 shared_preferences
    2.5.6（exact 钉版，选定 key 非机密配置存储）。
  - Dockerfile 随批：API_BASE_URL 烘焙/断言语义改注册表 prod 域名；补烘焙
    RULES/PRINT 两域键（Task 1 遗留——validate() 缺键 prod 启动即崩）。
    启动命令同刷（四 README + docs/conventions/flutter-app.md §1 + version-lock）。
  - 评审 Round 1 Important 修复：select() 未配置态（prefs 无存储值）同 key
    也落覆盖——首跑选默认 nextjs 直接保存此前是 no-op，prefs 永不落值，
    重启 needsSetup 恒真=配置页死循环（android 正典 select 未配置态写盘同构
    补齐）；红先：selector 默认持久化两链 + 配置页默认保存+重启模拟不回
    配置页（test/core/backend/backend_config_page_test.dart）。
  - 注：environment sdk `^3.13.5` 对应 Flutter 下限 3.47.0（Dart 3.13.5 仅
    Flutter 3.47 系随附，3.38.4 及以下解析不了本约束），与 version-lock
    flutter 3.47.6 同源，随本批显式声明（评审 Minor 3）。
  - 测试红先：注册表逐条对拍/selector 行为五链/配置页两链/登录页下拉三链
    （`// trace:` 锚，本任务无树面 ID）；消费侧 rig（login_page/sso_flow/
    app_smoke）补 backendPrefsProvider override。riverpod 3 指纹在册：真切换
    回调经 dio 链惰性读 AuthController 即成环（CircularDependencyError），靠
    baseUrlProvider 直用 kReleaseMode + BackendSelection 直读 prefs 解环；
    Notifier 实例跨 rebuild 复用，`late final` 字段二次赋值即 LateError，
    AuthController 两字段改 `late`（非 final）。
- **rules/print 独立基址 + 字典 provider 重挂（表单镜像批 Task 1）**：新增
  dart-define 键 `RULES_API_BASE_URL`/`PRINT_API_BASE_URL`（AppConfig 两 getter
  + validate() 扩两条 fail-fast，禁默认值兜底）；receipt_providers 拆
  rulesDioProvider/printDioProvider 独立 dio（AuthInterceptor 同 store/guard，
  新增可选 SessionRefresh 回调——401 单飞换发+单次重放，refresh 域绑会话
  dio，刷新域=会话基址硬不变式，android PrintWire/ReportPdfPreviewWire 镜像）；
  reportNames/inspectionDictionary/新增 technicalRequirements 三 provider 重挂
  rulesDio（nextjs 同名路由 2026-11-24 物理删除，会话 dio 死路径），新增
  printApiProvider 挂 printDio。测试：config 三 validator 红-绿 +
  rules/print dio baseUrl 缝断言 + refresh 打会话基址/失败落 guard 两链。
  消费侧测试（report_preview/sample_ext_page）补 rulesDioProvider override。
  **注意：启动命令须补传两新键，validate() 缺键即崩**（launch 文档随 Task 2
  API_BASE_URL 退役批同刷）。
- **接样单列表「新建」入口回归（2026-12-13 用户令，gap 1 对齐批，android 正典）**：
  2026-12-11 列表只读面退役翻转——AppBar actions 头部区行尾右对齐 FilledButton
  「新建」（文案随 android 扫尾批 WP-A 短文案，filled 实心与表单保存条提交钮同款），
  tap 进 ReceiptFormPage 创建态；红先：receipts_list_page_test 新断言钉
  存在+文案+filled 形态+导航（// fn: M03.F01.I03）。gate exit 0。
- **码表批② tenantId 摘键 regen（2026-12-13，shared 4d42191）**：gen-shared 对齐
  shared 4d42191——四码表（InspectionBrand/Model/Spec/Grade）required tenantId
  摘键（平台级全局共享，DB 无 tenant_id 列），生成区 4 模型×2 文件纯摘键 diff；
  手写面零修（仓内 tenantId 引用均属租户切换链，不涉四码表）。
- **CI 格式门修复（2026-12-12）**：`test/features/receipts/sample_ext_page_test.dart`
  未过 `dart format --set-exit-if-changed`（661eedc 随批漏格式化，CI run
  48928595606 L1 红）；`dart format` 落格式，gate 复跑 exit 0。
- **techreq decimal 契约批（2026-12-11，shared cd8938c 人批甲案同批）**：
  - 生成区 regen 对齐 shared cd8938c：TechnicalRequirement/Create/Update
    minValue/maxValue int32→decimal → dart `int?`→`num?`（built_value 映射；live
    rules 386/1581 行小数限值 0.4/1.2/4.3 解码即炸根因，android T7 live 首航实锤，
    人批记录见 suite ADR 流水）。
  - **extFields 退役补课**（本仓 gen 陈旧，regen 一并吃进 2026-12-01 退役）：生成面
    ExtFieldDef 三模型退役 → app 面本地件 `lib/features/receipts/ext_field_def.dart`
    （react ExtFieldDefLike / android core ExtFieldDef 本地件同姿势）；live 装载 defs
    恒空显式空态（SampleExtController.load / ReportPreviewController._gateFields），
    补录门恒无门；页面 switch 改普通 enum 穷举（未知值 fail-fast 分支随退役退出）。
  - 测试随批改写：sample_ext_page_test 注入面化（controller state 注入，android VM
    缝注入同构；「source=receipt 滤掉」随 wire 滤逻辑退役移除）、report_preview_test
    补录门两测改钉恒无门、receipt_fixtures_test 改钉 legacy extFields JSON 键解码
    忽略；flutter test 123 全绿 + analyze 0 issue + dart format 净。
  - **注**：本仓 gen-shared 陈旧度高（extFieldDef 族等 2026-12-01 面一并补齐），与
    android T7 live 实修批同源。
- **ADR-0059 镜像批 + 界面对齐 android（2026-12-11，树废弃 `361a03b` 随批收口代码面）**：
  - **F03 摘除**：DataEntry 四文件删除（data_entry_queue_page/queue_controller/sheet/
    sheet_controller）+ 三测试 + data_entry_fixtures（testRecordJson/testRecordsListJson
    迁入 receipt_fixtures——F09 报告预览仍消费）。
  - **F07/F08 摘除**：列表 AppBar 发放/归档入口删、ReportPhaseQueuePage `_phaseUi`
    两臂收窄、report_phase_queue_test 收窄至 F05/F06（I01/I05/I02 ×2 + 横切）。
  - **界面五项对齐 android（2026-12-11 用户令镜像）**：flowStatusLabel 字面对齐 react
    正典（接样中/分配中/录入中/审核中/批准中/发放中/归档中/已归档，原接收登记/任务
    分配等旧字面退役）；新建 FAB 退役（列表只读面，表单屏保留给详情编辑）；任务分配行
    勾选按环节禁选（非 taskAssignment 置灰）+ 行尾环节中文「· 分配中」；报告队列行
    subtitle 加环节中文。
  - **首页工作台化**：新增 `lib/features/home/home_page.dart`（android HomeDashboard
    同构：顶栏+退出登录 / 资料卡（头像首字符+主名+租户 chip）/ 租户条点弹「切换租户」
    对话框 / 2×2 入口卡 接·派·审·批）；main.dart Authed → HomePage。
  - 门禁 L0-L5 全绿（flutter test 124 用例全过）；swift 同面摘除挂账等 Mac。

## v0.2.1 — 2026-10-11

- prod 部署链启用（X08 扩展槽位，照 saas-flutter 2026-10-10 首航先例）：`https://lab-flutter.xiangru.uk`——Dockerfile（官方 tarball builder 3.47.6 + dart-define 烘焙 `https://lab-nextjs.xiangru.uk`/`lab-management` + 烘焙断言 + safe.directory 预埋）、nginx.conf、deploy/ 五件套、首条 CI（test 四门对齐 harness + tag 触发 deploy）
- 家族约定同步：X08 行进 deploy 链（suite lab.md + multi-repo-family.md §6/§6.1 两处同 commit）；5 后端 deploy 脚本 CORS 追加 prod origin

## v0.2.0 — 2026-10-06

### Added

- M01 认证 Phase 1：原生登录（/api/auth/native-login，无 clientId）、token 安全存储（TokenStore 缝：SecureTokenStore/InMemory；refreshToken 契约可选）、401 会话失效（SessionGuard 缝）、登出（best-effort+清必达，body=accessToken）、登录页（@entry M01.F05.I06）
- 锚 M01.F05.I06/I02/I04 挂 trace；树三 ID 推进开发中

### 依赖

- flutter_secure_storage 11.2.0 / http_mock_adapter 0.6.1（version-lock 钉死）

## v0.1.0 — 2026-10-05

- Phase 0b 骨架：复刻 saas-flutter 配方 + Flutter 3.47.6 壳 + 树镜像（M00/M01/M03 全规划）+ 门禁 L0/L5 绿

## [Unreleased]

- chore(rename): 系统显示名统一（suite 全家族批）——「实验室管理系统」→「建筑工程实验室管理系统」；「身份平台」名称位（标题/品牌/包描述/UI 标签）→「SaaS 多租户多应用身份平台」，行文短称保留。同批兄弟仓同节奏提交。
