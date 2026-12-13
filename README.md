# Construction Engineering Laboratory Management System · Flutter Client

English | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [日本語](README.ja.md)

The Flutter client (Android + Web) of the Construction Engineering Laboratory Management System. Driven by a learning roadmap (roadmap.sh/flutter); the requirements and API baseline = the `lab-management-system-shared` TypeSpec SSOT; the react repo exists only as a UI/interaction reference implementation.

The API surface recognizes only artifacts generated from the `lab-management-system-shared` TypeSpec (openapi.yaml → dart-dio client); the backend can be swapped among nextjs / springboot / aspnetcore.

## Quick Start

```bash
# 0) China mirrors (PowerShell, user-level env)
[Environment]::SetEnvironmentVariable('PUB_HOSTED_URL','https://pub.flutter-io.cn','User')
[Environment]::SetEnvironmentVariable('FLUTTER_STORAGE_BASE_URL','https://storage.flutter-io.cn','User')

# 1) Install Flutter SDK 3.47.6 stable (official zip:
#    https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.47.6-stable.zip
#    extract to a space-free path such as %LOCALAPPDATA%\flutter, and add flutter\bin to PATH)
flutter doctor

# 2) Platform directories (once; pubspec will not be overwritten, review via git diff; after a fresh clone of this repo you are already at the repo root, no cd needed)
flutter create --platforms=android,web --project-name lab_management_system_flutter .

# 3) Dependencies
flutter pub get

# 4) Run (web dev port pinned to 5208 — random ports are rejected by the CORS whitelist; the session base URL is picked in-app via the backend selector on the login/config screen — first launch opens the config screen, no API_BASE_URL dart-define since 2026-12-13)
flutter run -d chrome --web-port 5208 \
  --dart-define=RULES_API_BASE_URL=http://localhost:5214 \
  --dart-define=PRINT_API_BASE_URL=http://localhost:5215

# 5) Generate the client (requires Node + Java + Dart)
bash scripts/gen-shared.sh
```

> From Phase 1 onward, login goes through the native channel `POST /api/auth/native-login` (the `/auth/login` family in the family spec §7 are browser form endpoints; see the approved spec §1.3 erratum).
> Token storage goes through the `TokenStore` seam: Android Keystore level / **Web localStorage level**
> (the flutter_secure_storage web implementation, same level as the react reference — be aware of this before wiring in real credentials).

## Features

Mirrors the M00/M01/M03 mirror scope of the lab-swift tree. The M01 auth slice landed in Phase 1: native login (native-login, no clientId) + 401 seam + logout, **in development**; M00/M03 and the remaining M01 rows are still planned (learning roadmap phasing: Phase 1 auth → Phase 2 receipt intake → Phase 3 SSO springboard).

## Tech Stack

| Technology | Version |
| :--- | :--- |
| Flutter | 3.47.6 stable |
| Dart | 3.13.5 |
| State management | flutter_riverpod 3.4.3 |
| Networking | dio 5.11.1 |
| codegen | openapi-generator 7.25.0 dart-dio |
| Target platforms | Android + Web (iOS deferred) |

> Dependency versions match the `version_lock` in `version-lock.json`; do not introduce libraries outside the lock.

## Requirements Baseline

- **Requirements and API baseline = the `lab-management-system-shared` TypeSpec SSOT**: read the behavior spec from `tsp/*.tsp`; the API client uses only dart-dio code generated from the shared repo's `generated/openapi/openapi.yaml` (hand-written interface layers are forbidden, suite hard rule §4).
- Scope: M00 overview / M01 / M03 (trimmed from the same source as lab-swift); M/F numbering follows the react repo's function tree (same shared BASE double ledger) for easy cross-repo comparison.
- UI/interaction reference: `../lab-management-system-react` (reference implementation, not the baseline).

## Production Deployment

- prod address: `https://lab-flutter.xiangru.uk` (static SPA container: in-container :80 → VPS `127.0.0.1:5208`, nginx reverse proxy; modeled on the saas-flutter precedent)
- Deployment = cut a tag and let CI run: `git tag v<X.Y.Z>-<YYYYMMDD> && git push origin <tag>` (cut only after the full regression is green — the tag iron rule)
- Required GitHub Secrets (5, values same-source as the family): `DOCKER_USERNAME` / `DOCKER_PASSWORD` / `VPS_HOST` / `VPS_USER` / `VPS_SSH_KEY`
- prod config: rules/print domain keys baked into the Dockerfile (`--dart-define`: RULES_API_BASE_URL=`https://lab-rules.xiangru.uk`, PRINT_API_BASE_URL=`https://lab-print.xiangru.uk`, SAAS_CLIENT_ID=`lab-management`); the session base URL is NOT baked — the backend selector resolves it from the registry's prod domain table in release builds (default `https://lab-nextjs.xiangru.uk`); rollback = re-run the deploy script on the VPS with the old tag
- The SSO button depends on the lab-management redirect whitelist registration on the saas IdP side (REQ-2026-015 outstanding prerequisite); native login is unaffected

## Companion Books and Chapter Mapping

> When other books adopt this case repo later, add a new book subsection under this section.

### Book 1 "Flutter: From Basics to Real-World Projects" (Volume 4)

- Book positioning: xr-know-019; the body code blocks of chapters 24, 25, 26, and 27 are anchored to this repo via `source=`
- Companion version: `v0.2.1-20261011` (registry-frozen tag; the code defers to it)

| Chapter | Chapter Title | Source Files |
| :--- | :--- | :--- |
| 24 | Case 1: Project Initiation and Architecture Design | `lib/core/auth/login_page.dart` + `lib/features/receipts/receipts_list_page.dart` |
| 25 | Case 1: Receipt Business CRUD | `lib/features/receipts/receipts_list_page.dart` |
| 26 | Case 1: The Seven-Stage Workflow Engine | `lib/features/receipts/task_queue_page.dart` + `lib/features/receipts/task_assign_dialog.dart` + `lib/features/receipts/data_entry_queue_page.dart` + `lib/features/receipts/data_entry_sheet.dart` + `lib/features/receipts/report_phase_queue_page.dart` |
| 27 | Case 1: Testing and Delivery | — |

## Quick Links

- [CLAUDE.md](CLAUDE.md) — development conventions and coding standards
- [Function Spec](docs/functions/function-tree.md) — function names, descriptions, and acceptance criteria
- [Future Development Plan](PLAN.md) — to-dos and iteration direction
- [Changelog](CHANGELOG.md) — version change history
