# 建筑工程实验室管理系统 · Flutter 端

[English](README.md) | 简体中文 | [繁體中文](README.zh-TW.md) | [日本語](README.ja.md)

建筑工程实验室管理系统的 Flutter 客户端（Android + Web）。学习路线驱动（roadmap.sh/flutter），需求与 API 基线 = `lab-management-system-shared` TypeSpec SSOT；react 仓仅为 UI/交互参照实现。

API 面只认 `lab-management-system-shared` TypeSpec 生成物（openapi.yaml → dart-dio client），后端可在 nextjs / springboot / aspnetcore 之间切换。

## 快速开始

```bash
# 0) 中国镜像（PowerShell，用户级 env）
[Environment]::SetEnvironmentVariable('PUB_HOSTED_URL','https://pub.flutter-io.cn','User')
[Environment]::SetEnvironmentVariable('FLUTTER_STORAGE_BASE_URL','https://storage.flutter-io.cn','User')

# 1) 装 Flutter SDK 3.47.6 stable（官方 zip：
#    https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.47.6-stable.zip
#    解压到无空格路径如 %LOCALAPPDATA%\flutter，PATH 加 flutter\bin）
flutter doctor

# 2) 平台目录（一次；pubspec 不会被覆盖，git diff review；fresh clone 本仓后即在仓库根，无需 cd）
flutter create --platforms=android,web --project-name lab_management_system_flutter .

# 3) 依赖
flutter pub get

# 4) 跑起来（web dev 端口钉死 5208——随机端口进不了 CORS 白名单；会话基址不走 dart-define——登录页/配置页「切换后端」选定，首跑进配置页，API_BASE_URL 键 2026-12-13 退役）
flutter run -d chrome --web-port 5208 \
  --dart-define=RULES_API_BASE_URL=http://localhost:5214 \
  --dart-define=PRINT_API_BASE_URL=http://localhost:5215

# 5) 生成客户端（需 Node+Java+Dart）
bash scripts/gen-shared.sh
```

> Phase 1 起登录走原生通道 `POST /api/auth/native-login`（家族 spec §7 的 `/auth/login` 系浏览器表单端点，勘误见已批 spec §1.3）。
> token 存储走 `TokenStore` 缝：Android Keystore 级 / **Web 端 localStorage 级**
> （flutter_secure_storage web 实现，与 react 参照同级，联调正式凭据前知悉）。

## 功能特性

镜像 lab-swift 树 M00/M01/M03 mirror 范围。M01 认证切片 Phase 1 落地：原生登录（native-login，无 clientId）+ 401 缝 + 登出，**开发中**；M00/M03 与 M01 其余行仍规划（学习路线分期：Phase 1 认证 → Phase 2 接收登记 → Phase 3 SSO 跳板）。

## 技术栈

| 技术 | 版本 |
| :--- | :--- |
| Flutter | 3.47.6 stable |
| Dart | 3.13.5 |
| 状态管理 | flutter_riverpod 3.4.3 |
| 网络 | dio 5.11.1 |
| codegen | openapi-generator 7.25.0 dart-dio |
| 目标平台 | Android + Web（iOS 缓做） |

> 依赖版本与 `version-lock.json` 的 `version_lock` 一致，不引入 lock 外的库。

## 需求基线

- **需求与 API 基线 = `lab-management-system-shared` TypeSpec SSOT**：行为规格读 `tsp/*.tsp`，API client 只用 shared 仓 `generated/openapi/openapi.yaml` 生成的 dart-dio 代码（禁手写接口层，suite 硬规则 §4）。
- 范围：M00 概要/M01/M03（与 lab-swift 同源裁剪）；M/F 编号沿用 react 仓功能树（同 shared BASE 双账本），便于跨仓对照。
- UI/交互参照：`../lab-management-system-react`（参照实现，非基线）。

## 生产部署

- prod 地址：`https://lab-flutter.xiangru.uk`（静态 SPA 容器：容器内 :80 → VPS `127.0.0.1:5208`，nginx 反代；形态照 saas-flutter 先例）
- 部署 = 打 tag 走 CI：`git tag v<X.Y.Z>-<YYYYMMDD> && git push origin <tag>`（全量回归绿后打，tag 铁律）
- 所需 GitHub Secrets（5 个，值与家族同源）：`DOCKER_USERNAME` / `DOCKER_PASSWORD` / `VPS_HOST` / `VPS_USER` / `VPS_SSH_KEY`
- prod 配置：rules/print 两域键烘焙在 Dockerfile（`--dart-define`：RULES_API_BASE_URL=`https://lab-rules.xiangru.uk`、PRINT_API_BASE_URL=`https://lab-print.xiangru.uk`、SAAS_CLIENT_ID=`lab-management`）；会话基址不烘焙——release 构建由后端选择器按注册表 prod 域名表解析（默认 `https://lab-nextjs.xiangru.uk`）；回滚 = VPS 重跑 deploy 脚本带旧 tag
- SSO 按钮依赖 saas IdP 侧 lab-management 的 redirect 白名单注册（REQ-2026-015 挂账前置项），原生登录不受影响

## 配套书籍及章节映射

> 同一案例仓后续接入其他书籍时，在此节下新增书籍小节。

### 书一《Flutter 从入门到项目实践》（卷四）

- 书稿定位：xr-know-019，第 24、25、26、27 章正文代码块挂本仓 `source=` 锚点
- 配套版本：`v0.2.1-20261011`（registry 冻结 tag，代码以此为准）

| 章 | 章题 | 对应源文件 |
| :--- | :--- | :--- |
| 24 | 案例一：项目立项与架构设计 | `lib/core/auth/login_page.dart` + `lib/features/receipts/receipts_list_page.dart` |
| 25 | 案例一：接样单业务 CRUD | `lib/features/receipts/receipts_list_page.dart` |
| 26 | 案例一：流程引擎七阶段 | `lib/features/receipts/task_queue_page.dart` + `lib/features/receipts/task_assign_dialog.dart` + `lib/features/receipts/data_entry_queue_page.dart` + `lib/features/receipts/data_entry_sheet.dart` + `lib/features/receipts/report_phase_queue_page.dart` |
| 27 | 案例一：测试与交付 | — |

## 快速链接

- [CLAUDE.md](CLAUDE.md) — 开发约定与编码规范
- [功能规格.md](docs/functions/function-tree.md) — 功能名称、描述与验收标准
- [未来开发计划](PLAN.md) — 待办与迭代方向
- [更新日志](CHANGELOG.md) — 版本变更记录
