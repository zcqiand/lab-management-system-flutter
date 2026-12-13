# 建築工程實驗室管理系統 · Flutter 端

[English](README.md) | [简体中文](README.zh-CN.md) | 繁體中文 | [日本語](README.ja.md)

建築工程實驗室管理系統的 Flutter 客戶端（Android + Web）。學習路線驅動（roadmap.sh/flutter），需求與 API 基線 = `lab-management-system-shared` TypeSpec SSOT；react 倉僅為 UI/互動參照實現。

API 面只認 `lab-management-system-shared` TypeSpec 生成物（openapi.yaml → dart-dio client），後端可在 nextjs / springboot / aspnetcore 之間切換。

## 快速開始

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

# 4) 跑起來（web dev 埠釘死 5208——隨機埠進不了 CORS 白名單；會話基址不走 dart-define——登入頁/設定頁「切換後端」選定，首跑進設定頁，API_BASE_URL 鍵 2026-12-13 退役）
flutter run -d chrome --web-port 5208 \
  --dart-define=RULES_API_BASE_URL=http://localhost:5214 \
  --dart-define=PRINT_API_BASE_URL=http://localhost:5215

# 5) 生成客户端（需 Node+Java+Dart）
bash scripts/gen-shared.sh
```

> Phase 1 起登入走原生通道 `POST /api/auth/native-login`（家族 spec §7 的 `/auth/login` 系瀏覽器表單端點，勘誤見已批 spec §1.3）。
> token 儲存走 `TokenStore` 縫：Android Keystore 級 / **Web 端 localStorage 級**
> （flutter_secure_storage web 實現，與 react 參照同級，聯調正式憑據前知悉）。

## 功能特性

映象 lab-swift 樹 M00/M01/M03 mirror 範圍。M01 認證切片 Phase 1 落地：原生登入（native-login，無 clientId）+ 401 縫 + 登出，**開發中**；M00/M03 與 M01 其餘行仍規劃（學習路線分期：Phase 1 認證 → Phase 2 接收登記 → Phase 3 SSO 跳板）。

## 技術棧

| 技術 | 版本 |
| :--- | :--- |
| Flutter | 3.47.6 stable |
| Dart | 3.13.5 |
| 狀態管理 | flutter_riverpod 3.4.3 |
| 網路 | dio 5.11.1 |
| codegen | openapi-generator 7.25.0 dart-dio |
| 目標平臺 | Android + Web（iOS 緩做） |

> 依賴版本與 `version-lock.json` 的 `version_lock` 一致，不引入 lock 外的庫。

## 需求基線

- **需求與 API 基線 = `lab-management-system-shared` TypeSpec SSOT**：行為規格讀 `tsp/*.tsp`，API client 只用 shared 倉 `generated/openapi/openapi.yaml` 生成的 dart-dio 程式碼（禁手寫介面層，suite 硬規則 §4）。
- 範圍：M00 概要/M01/M03（與 lab-swift 同源裁剪）；M/F 編號沿用 react 倉功能樹（同 shared BASE 雙賬本），便於跨倉對照。
- UI/互動參照：`../lab-management-system-react`（參照實現，非基線）。

## 生產部署

- prod 地址：`https://lab-flutter.xiangru.uk`（靜態 SPA 容器：容器內 :80 → VPS `127.0.0.1:5208`，nginx 反代；形態照 saas-flutter 先例）
- 部署 = 打 tag 走 CI：`git tag v<X.Y.Z>-<YYYYMMDD> && git push origin <tag>`（全量回歸綠後打，tag 鐵律）
- 所需 GitHub Secrets（5 個，值與家族同源）：`DOCKER_USERNAME` / `DOCKER_PASSWORD` / `VPS_HOST` / `VPS_USER` / `VPS_SSH_KEY`
- prod 設定：rules/print 兩域鍵烘焙在 Dockerfile（`--dart-define`：RULES_API_BASE_URL=`https://lab-rules.xiangru.uk`、PRINT_API_BASE_URL=`https://lab-print.xiangru.uk`、SAAS_CLIENT_ID=`lab-management`）；會話基址不烘焙——release 構建由後端選擇器按註冊表 prod 域名表解析（預設 `https://lab-nextjs.xiangru.uk`）；回滾 = VPS 重跑 deploy 指令碼帶舊 tag
- SSO 按鈕依賴 saas IdP 側 lab-management 的 redirect 白名單註冊（REQ-2026-015 掛賬前置項），原生登入不受影響

## 配套書籍及章節對映

> 同一案例倉後續接入其他書籍時，在此節下新增書籍小節。

### 書一《Flutter 從入門到專案實踐》（卷四）

- 書稿定位：xr-know-019，第 24、25、26、27 章正文程式碼塊掛本倉 `source=` 錨點
- 配套版本：`v0.2.1-20261011`（registry 凍結 tag，程式碼以此為準）

| 章 | 章題 | 對應原始檔 |
| :--- | :--- | :--- |
| 24 | 案例一：專案立項與架構設計 | `lib/core/auth/login_page.dart` + `lib/features/receipts/receipts_list_page.dart` |
| 25 | 案例一：接樣單業務 CRUD | `lib/features/receipts/receipts_list_page.dart` |
| 26 | 案例一：流程引擎七階段 | `lib/features/receipts/task_queue_page.dart` + `lib/features/receipts/task_assign_dialog.dart` + `lib/features/receipts/data_entry_queue_page.dart` + `lib/features/receipts/data_entry_sheet.dart` + `lib/features/receipts/report_phase_queue_page.dart` |
| 27 | 案例一：測試與交付 | — |

## 快速連結

- [CLAUDE.md](CLAUDE.md) — 開發約定與編碼規範
- [功能規格.md](docs/functions/function-tree.md) — 功能名稱、描述與驗收標準
- [未來開發計劃](PLAN.md) — 待辦與迭代方向
- [更新日誌](CHANGELOG.md) — 版本變更記錄
