# lab-management-system-flutter 功能树

> 建筑工程实验室管理系统 — Flutter 客户端（Android + Web）。consumes `lab-management-system-shared` TypeSpec SSOT（需求与 API 基线；API 只用 shared 生成物）。
> **范围**：与 lab-swift 同源裁剪 **M00 租户管理 / M01 认证管理 / M03 试验过程管理**（2026-10-04 人裁）；M02/M04/M05/M06 不在范围
> （M/F 编号沿用 react 仓功能树 = shared BASE 双账本，扩范围时按该编号对齐，不另起编号）。
> **2026-12-13 树重排**：M03 react 系错位编号归还 shared BASE 语义（F01：I02=详情/I03=创建/I04=更新/I05=删除/I11=三态过滤器；F05/F06 通过/退回并入 act 行；F09.I03=PDF 预览），全仓 trace 锚同批迁移，人批凭据=2026-12-13 问答记录（spec 已裁 1）。
> **前端 only 仓**：不实现任何后端；后端可在 `lab-management-system-nextjs` / `-springboot` / `-aspnetcore` 之间切换（同契约异实现）。
> 状态推进路径：规划 → 开发中 → 已上线。子项级（I 级）等第一个需求落地时再拆，不预拆。
> 本仓为客户端交付镜像：全部功能行初始「规划」态，随学习路线分期推进（Phase 1 认证 → Phase 2 接收登记 → Phase 3 SSO）。

## 模块总览

| 模块 ID | 模块名称 | 说明 | 状态 |
|---|---|---|---|
| M00 | 租户管理 | 当前用户关联租户列表、登录选租户、切换租户 | 开发中 |
| M01 | 认证管理 | 权限管理（RBAC/路由守卫/动态菜单）、认证（登录/SSO/JWT） | 开发中 |
| M03 | 试验过程管理 | 接样 → 任务分配 → 4 阶段报告流 | 规划 |

---

## M00 租户管理

| 功能 ID | 功能名称 | 说明 | 状态 |
|---|---|---|---|
| M00.F01 | 当前用户会话 | 账户页展示当前用户 + 会话恢复；接口 `GET /auth/me` | 开发中 |
| M00.F02 | 登录选租户 | 多租户账号登录后按 currentTenantId 直进（REQ-2026-009） | 开发中 |
| M00.F02.I01 | 租户切换器 | 按钮：`POST /auth/switch-tenant` 换发新租户 token，切换后列表整表刷新（REQ-2026-003） | 开发中 |

---

## M01 认证管理

| 功能 ID | 功能名称 | 说明 | 状态 |
|---|---|---|---|
| M01.F05 | 认证管理（登录/SSO/JWT） | 原生登录 + token 生命周期（Keychain）+ SSO 授权码流原生形态 | 开发中 |
| M01.F05.I02 | Token 注入与失效跳登录 | 接口：401 拦截跳登录 + token 注入请求头（REQ-2026-003） | 已上线 |
| M01.F05.I03 | SSO OAuth 2.0 授权码流（原生形态） | ASWebAuthenticationSession 消费 authorizeUrl → 回跳验 state → callback 换 JWT（REQ-2026-010） | 开发中 |
| M01.F05.I04 | 登出 | 按钮：logout + Keychain 清空 → 回登录页（REQ-2026-003） | 已上线 |
| M01.F05.I06 | 原生登录（非浏览器表单） | 页面：用户名+密码 → `POST /auth/native-login` 换 lab JWT（REQ-2026-003 Q4-C；I01 家族已废弃号不回收，I05 已用取下一号） | 已上线 |

---

## M03 试验过程管理

| 功能 ID | 功能名称 | 说明 | 状态 |
|---|---|---|---|
| M03.F01 | 接样管理（CRUD + 三态过滤） | 接样单列表/新建/编辑/删除 + act 提交/退回/撤回；REQ-2026-001 | 已上线 |
| M03.F01.I01 | 接样单列表 | 页面：`GET /receipts` + keyword 搜索 + 下拉刷新（三态过滤拆至 I11；2026-12-13 树重排对齐 BASE）；REQ-2026-002 | 已上线 |
| M03.F01.I02 | 接样单详情 | 接口：`GET /receipts/{id}` 渲染接样单本体，与 M03.F09.I01 同一实现双挂（BASE shared-with：F05/F06/F07/F08.I02 / F09.I01）；2026-12-13 树重排：本号自 react 系错位语义（新建/编辑）归还 BASE 详情语义，创建/更新拆 I03/I04；REQ-2026-007 | 已上线 |
| M03.F01.I03 | 创建接样单 | 表单：`POST /receipts`（30 字段全参；三源字典装载 + 候选墙三级塌缩 + create 同屏切 EDIT；EDIT 态样品管理分区随表单）；2026-12-13 树重排：本号自旧「删除」错位语义归还 BASE 创建语义；REQ-2026-002 | 已上线 |
| M03.F01.I04 | 更新接样单 | 表单：`PUT /receipts/{id}`（PATCH 语义，EDIT 态补拉回填）；2026-12-13 树重排：本号自旧「提交」错位语义归还 BASE 更新语义（提交 act 语义在 I08）；REQ-2026-002 | 已上线 |
| M03.F01.I05 | 删除接样单 | 按钮：`DELETE /receipts/{id}`，确认弹窗明示 CASCADE 删除下属 samples；2026-12-13 树重排：镜像 BASE I05 登记，旧「删除」实现自 I03 迁此；REQ-2026-002 | 已上线 |
| M03.F01.I06 | 接样单流程历史 | 接口：`GET /receipts/{id}/history` 渲染时间线 | 已上线 |
| M03.F01.I07 | 接样单 ext 字段维护 | 接口：`PUT /api/samples/{id}/ext`（UpdateSampleExtRequest{ext} 持久化到 Sample.ext；ext:&lt;key&gt; 取数链不变）；2026-12-03 BASE 改述：补录弹窗退役（录入面=样品维护 extDefs 表单），flutter 面=样品 ext 维护页；REQ-2026-008 | 已上线 |
| M03.F01.I08 | 接样-提交（act 三动作） | 接口：`POST /receipts/receiving/act`，body.action={SUBMIT、RETURN、WITHDRAW}；提交按钮语义（receiving → task_assignment，act SUBMIT）2026-12-13 自旧 I04 错位行并入 | 已上线 |
| M03.F01.I11 | 接样三态过滤器 | 按钮：全部/接样中/已接样 恰三枚，按 filter 过滤接样列表（wire 带 filter=not_yet/submitted；2026-12-13 用户令④ 收窄重钉）；REQ-2026-002 | 已上线 |
| M03.F02 | 任务分配（安排检测人员/计划日期） | 分配队列 + 安排/重安排 + act 三动作；REQ-2026-004 | 已上线 |
| M03.F02.I01 | 任务分配队列 | 页面：`GET /receipts`（flowStatus=task_assignment）+ keyword + 多选；REQ-2026-004 | 已上线 |
| M03.F02.I02 | 安排/重安排检测人员与计划日期 | 弹窗（行「安排」按钮入）：`PUT /receipts/{id}/assign-task`，手填姓名+日期（assigneeId 不传，预填当前值支持重安排）；REQ-2026-004 | 已上线 |
| M03.F02.I05 | 任务分配-提交（act 三动作） | 底部操作条：`POST /receipts/assigning/act`，body.action={submit、return、withdraw}；operator=会话身份，成功清选+回刷 | 已上线 |
| M03.F03 | 数据录入（样品检测数据 + 人工改判） | 录入页 + 保存检测记录 + 人工改判 verdict + act 三动作；REQ-2026-005 | 已废弃 |
| M03.F03.I01 | 样品 + 检测数据录入页 | 页面：data_entry 队列 + 录入 sheet（样品/参数 Picker + 表单，按 sampleId#parameterCode 判更新或创建）；REQ-2026-005 | 已废弃 |
| M03.F03.I02 | 保存检测记录 | 按钮：POST/PUT `/test-records`（create-vs-update 按同键记录），verdict 随请求体；REQ-2026-005 | 已废弃 |
| M03.F03.I03 | 人工改判 verdict | 按钮：录入 sheet verdict 选择器改值随保存请求体提交（不走专用 setVerdict，家族同款）；REQ-2026-005 | 已废弃 |
| M03.F03.I12 | 数据录入-提交（act 三动作） | 接口：`POST /receipts/data-entry/act`，body.action={submit、return、withdraw}；operator=会话身份 | 已废弃 |
| M03.F05 | 报告审核流程 | 审核队列 + 审核通过/驳回 + act 三动作；REQ-2026-006 | 已上线 |
| M03.F05.I04 | 报告审核三态过滤器 | 按钮：全部/审核中/已审核 恰三枚（2026-12-13 用户令 WP-E）；镜像 BASE 登记，GA 待人工验收记录 | 开发中 |
| M03.F05.I07 | 报告审核-提交（act 三动作） | 接口：`POST /receipts/review/act`，body.action={submit、return、withdraw}；审核通过/退回按钮（选中行 submit/return）随本行，2026-12-13 自旧 I02 错位行并入（I08 退回/I09 撤回家族已废弃语义并入，号不回收）；REQ-2026-006 | 已上线 |
| M03.F06 | 报告批准流程 | 批准队列 + 批准/驳回 + act 三动作；REQ-2026-006 | 已上线 |
| M03.F06.I04 | 报告批准三态过滤器 | 按钮：全部/批准中/已批准 恰三枚（2026-12-13 用户令 WP-E）；镜像 BASE 登记，GA 待人工验收记录 | 开发中 |
| M03.F06.I05 | 报告批准-提交（act 三动作） | 接口：`POST /receipts/approve/act`，body.action={submit、return、withdraw}；批准/驳回按钮随本行，2026-12-13 自旧 I02 错位行并入（I06 退回/I07 撤回家族已废弃语义并入，号不回收）；REQ-2026-006 | 已上线 |
| M03.F07 | 报告发放流程 | 发放队列 + 发放（生成报告编号）+ act 三动作；REQ-2026-006 | 已废弃 |
| M03.F07.I01 | 发放队列（issuance 阶段） | 页面：`GET /receipts`（flowStatus=issuance）+ keyword，ReportPhaseView 复用；REQ-2026-006 | 已废弃 |
| M03.F07.I02 | 发放（生成报告编号） | 按钮：本阶段 act submit；编号后端 act 语义生成，行上呈现 reportCode | 已废弃 |
| M03.F07.I05 | 报告发放-提交（act 三动作） | 接口：`POST /receipts/issuance/act`，body.action={submit、return、withdraw}；operator=会话身份（I06 退回/I07 撤回家族已废弃语义并入，号不回收） | 已废弃 |
| M03.F08 | 报告归档流程 | 归档队列 + 归档完成 + act 三动作；REQ-2026-006 | 已废弃 |
| M03.F08.I01 | 归档队列（archived 阶段） | 页面：`GET /receipts`（flowStatus=archived）+ keyword，ReportPhaseView 复用；REQ-2026-006 | 已废弃 |
| M03.F08.I02 | 归档完成 | 按钮：选中行 submit（归档完成） | 已废弃 |
| M03.F08.I05 | 报告归档-提交（act 三动作） | 接口：`POST /receipts/archived/act`，body.action={submit、return、withdraw}；operator=会话身份（I06 退回/I07 撤回家族已废弃语义并入，号不回收） | 已废弃 |
| M03.F09 | 接样单详情（接样+样品+检测数据+预览） | 详情页 + 流程历史时间线 + 报告预览；REQ-2026-007 | 已上线 |
| M03.F09.I01 | 接样单详情页（接样信息全字段） | 接口：`GET /receipts/{id}` 渲染接样信息全字段表（委托/工程/四单位/见证/送检/取样/类别/流程状态/检测结果/负责人/计划日期/报告编号/报告日期）；REQ-2026-007 | 已上线 |
| M03.F09.I02 | 流程历史时间线（按 at 倒序） | 接口：`GET /receipts/{id}/history`，与 M03.F01.I06 同一实现双挂；REQ-2026-007 | 已上线 |
| M03.F09.I03 | 报告预览（PDF 预览） | 按钮：队列行「预览」入口 → 全屏 PDF overlay（syncfusion 双平台渲染；print 三步链 manifest→schema→fields 拍平，错误三文案逐字；android 同构）；2026-12-13 树重排：描述翻转（数据面摘要→PDF 预览）+ 已上线（人裁 spec 已裁 1/5）；REQ-2026-016 | 已上线 |

---

## 已废弃功能子项

> 所有 `已废弃` / `已迁移` 状态的功能子项统一汇总到这里，**按子项 ID 顺序排列**。

| 子项 ID | 名称 | 模块归属 | 迁移去向 | 状态 |
|---|---|---|---|---|
| M03.F01.I09 | 接样-退回 | M03 | 语义并入 M03.F01.I08（act 端点 body.action=RETURN 区分，无独立端点） | 已废弃 |
| M03.F01.I10 | 接样-撤回 | M03 | 语义并入 M03.F01.I08（act 端点 body.action=WITHDRAW 区分，无独立端点） | 已废弃 |
| M03.F05.I01 | 审核队列 | M03 | 2026-12-13 树重排对齐 BASE 已废弃（2026-09-17 共享队列端点删除，前端列表筛选替代）；flutter 队列页=列表筛选形态，@entry/测试锚保留本号作客户端视角 anchor（react 同款先例） | 已废弃 |
| M03.F05.I02 | 报告审核-通过/驳回（旧错位语义） | M03 | 2026-12-13 树重排：通过/退回语义并入 M03.F05.I07（act 端点 body.action 区分）；BASE 本号=查看详情，flutter 队列页无详情打开动作，实现后按 BASE 语义登记 | 已废弃 |
| M03.F06.I01 | 报告阶段审批推进 | M03 | 2026-12-13 树重排对齐 BASE 已废弃（前端列表筛选替代）；客户端 anchor 保留同 M03.F05.I01 | 已废弃 |
| M03.F06.I02 | 报告批准-批准/驳回（旧错位语义） | M03 | 2026-12-13 树重排：批准/驳回语义并入 M03.F06.I05；BASE 本号=查看详情，处置同 M03.F05.I02 | 已废弃 |

---

## 维护约定

- 谁改功能，谁改表，同一个 commit。
- `规划` → `开发中`：必须先有需求文档引用它。
- **已废弃 / 已迁移 I 级子项**：从原 F 段移到「已废弃功能子项」段，不删除行。
- 子项级（I 级）拆分规则：等第一个需求来了再拆它涉及的子项，不预拆。
