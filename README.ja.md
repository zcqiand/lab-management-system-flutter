# 建築工事ラボ管理システム · Flutter クライアント

[English](README.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | 日本語

建築工事ラボ管理システムの Flutter クライアント（Android + Web）。ラーニングロードマップ（roadmap.sh/flutter）駆動。要件と API 基準 = `lab-management-system-shared` の TypeSpec SSOT。react リポジトリは UI/インタラクションの参照実装にすぎません。

API 面は `lab-management-system-shared` の TypeSpec 生成物（openapi.yaml → dart-dio クライアント）のみを認めます。バックエンドは nextjs / springboot / aspnetcore の間で差し替え可能です。

## クイックスタート

```bash
# 0) 中国向けミラー（PowerShell、ユーザーレベル env）
[Environment]::SetEnvironmentVariable('PUB_HOSTED_URL','https://pub.flutter-io.cn','User')
[Environment]::SetEnvironmentVariable('FLUTTER_STORAGE_BASE_URL','https://storage.flutter-io.cn','User')

# 1) Flutter SDK 3.47.6 stable をインストール（公式 zip:
#    https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.47.6-stable.zip
#    空白を含まないパス（例: %LOCALAPPDATA%\flutter）に展開し、flutter\bin を PATH に追加）
flutter doctor

# 2) プラットフォームディレクトリ（一度だけ。pubspec は上書きされないので git diff でレビュー。本リポジトリを fresh clone すれば既にルートにいるため cd 不要）
flutter create --platforms=android,web --project-name lab_management_system_flutter .

# 3) 依存関係
flutter pub get

# 4) 実行（web dev ポートは 5208 に固定 — ランダムポートは CORS ホワイトリストに入れない。セッションベース URL は dart-define ではなくログイン/設定画面の「切替後端」で選択 — 初回起動は設定画面。API_BASE_URL キーは 2026-12-13 で廃止）
flutter run -d chrome --web-port 5208 \
  --dart-define=RULES_API_BASE_URL=http://localhost:5214 \
  --dart-define=PRINT_API_BASE_URL=http://localhost:5215

# 5) クライアント生成（Node + Java + Dart が必要）
bash scripts/gen-shared.sh
```

> Phase 1 以降、ログインはネイティブ経路 `POST /api/auth/native-login` を使用します（ファミリー spec §7 の `/auth/login` 系はブラウザフォーム用エンドポイントで、誤記訂正は承認済み spec §1.3 を参照）。
> token の保存は `TokenStore` の継ぎ目（seam）を経由します: Android は Keystore レベル / **Web は localStorage レベル**
> （flutter_secure_storage の web 実装。react 参照実装と同レベル。正式な資格情報を接続する前にご留意ください）。

## 機能特性

lab-swift ツリーの M00/M01/M03 mirror 範囲をミラーします。M01 認証スライスは Phase 1 で着手済み: ネイティブログイン（native-login、clientId 不要）+ 401 seam + ログアウト、**開発中**。M00/M03 および M01 の残り行は未着手です（ラーニングロードマップの分割: Phase 1 認証 → Phase 2 受領登録 → Phase 3 SSO 踏み台）。

## 技術スタック

| 技術 | バージョン |
| :--- | :--- |
| Flutter | 3.47.6 stable |
| Dart | 3.13.5 |
| 状態管理 | flutter_riverpod 3.4.3 |
| ネットワーク | dio 5.11.1 |
| codegen | openapi-generator 7.25.0 dart-dio |
| 対象プラットフォーム | Android + Web（iOS は後回し） |

> 依存バージョンは `version-lock.json` の `version_lock` と一致させており、lock 外のライブラリは導入しません。

## 要件ベースライン

- **要件と API 基準 = `lab-management-system-shared` の TypeSpec SSOT**: 振る舞い仕様は `tsp/*.tsp` を読み、API クライアントは shared リポジトリの `generated/openapi/openapi.yaml` から生成した dart-dio コードのみを使用します（手書きインターフェース層は禁止、suite ハード規則 §4）。
- 範囲: M00 概要 / M01 / M03（lab-swift と同じソースからトリミング）。M/F 番号は react リポジトリの機能ツリー（同じ shared BASE の二重帳簿）を踏襲し、リポジトリ横断の対照を容易にします。
- UI/インタラクション参照: `../lab-management-system-react`（参照実装であり、ベースラインではありません）。

## 本番デプロイ

- prod アドレス: `https://lab-flutter.xiangru.uk`（静的 SPA コンテナ: コンテナ内 :80 → VPS `127.0.0.1:5208`、nginx リバースプロキシ。構成は saas-flutter の先例に準拠）
- デプロイ = タグを打って CI を通す: `git tag v<X.Y.Z>-<YYYYMMDD> && git push origin <tag>`（全量リグレッションがグリーンになってからタグを打つ — タグ鉄則）
- 必要な GitHub Secrets（5 つ、値はファミリーと同源）: `DOCKER_USERNAME` / `DOCKER_PASSWORD` / `VPS_HOST` / `VPS_USER` / `VPS_SSH_KEY`
- prod 設定：rules/print の 2 ドメインキーは Dockerfile に焼き込み（`--dart-define`: RULES_API_BASE_URL=`https://lab-rules.xiangru.uk`、PRINT_API_BASE_URL=`https://lab-print.xiangru.uk`、SAAS_CLIENT_ID=`lab-management`）。セッションベース URL は焼き込まず、release ビルドではバックエンドセレクタがレジストリの prod ドメイン表から解決（既定 `https://lab-nextjs.xiangru.uk`）。ロールバック = VPS で旧タグを付けて deploy スクリプトを再実行
- SSO ボタンは saas IdP 側の lab-management redirect ホワイトリスト登録に依存します（REQ-2026-015 の未消化の前提項目）。ネイティブログインは影響を受けません

## 関連書籍および章マッピング

> 同一ケースリポジトリに他の書籍が後から接続する場合は、この節の下に書籍小節を追加します。

### 書籍一『Flutter 基礎から実プロジェクトまで』（巻四）

- 書稿位置づけ: xr-know-019。第 24・25・26・27 章の本文コードブロックが本リポジトリの `source=` アンカーに紐づく
- 関連バージョン: `v0.2.1-20261011`（registry 凍結タグ。コードはこれを正とする）

| 章 | 章題 | 対応ソースファイル |
| :--- | :--- | :--- |
| 24 | ケース一: プロジェクト立ち上げとアーキテクチャ設計 | `lib/core/auth/login_page.dart` + `lib/features/receipts/receipts_list_page.dart` |
| 25 | ケース一: 受領単ビジネス CRUD | `lib/features/receipts/receipts_list_page.dart` |
| 26 | ケース一: フロー エンジン七段階 | `lib/features/receipts/task_queue_page.dart` + `lib/features/receipts/task_assign_dialog.dart` + `lib/features/receipts/data_entry_queue_page.dart` + `lib/features/receipts/data_entry_sheet.dart` + `lib/features/receipts/report_phase_queue_page.dart` |
| 27 | ケース一: テストと納品 | — |

## クイックリンク

- [CLAUDE.md](CLAUDE.md) — 開発規約とコーディング規範
- [機能仕様](docs/functions/function-tree.md) — 機能名・説明・受入基準
- [今後の開発計画](PLAN.md) — TODO とイテレーション方針
- [変更履歴](CHANGELOG.md) — バージョンごとの変更記録
