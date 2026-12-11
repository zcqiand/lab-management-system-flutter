# 更新日志

## [Unreleased]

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
