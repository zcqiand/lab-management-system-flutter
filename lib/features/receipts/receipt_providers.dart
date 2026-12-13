import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lab_management_system_flutter/generated/rules_api/lab_rules_generated.dart'
    hide standardSerializers;
// rules 生成物是独立 dart-dio 包：rules 模型只在其本包 serializers 注册，
// 构造 rules API 必须传 rules_serializers.standardSerializers——传 shared 的
// 解码即空列表（L4 实锤 2026-12-14）。
import 'package:lab_management_system_flutter/generated/rules_api/serializers.dart'
    as rules_serializers;
import 'package:lab_management_system_flutter/core/api/api_client.dart';
import 'package:lab_management_system_flutter/core/api/auth_interceptor.dart';
import 'package:lab_management_system_flutter/core/auth/providers.dart';
import 'package:lab_management_system_flutter/core/auth/token_store.dart';
import 'package:lab_management_system_flutter/core/config/app_config.dart';
import 'package:lab_management_system_flutter/generated/lab_shared_generated.dart'
    hide AuthState;

/// 会话 dio 面（复用 Phase 1 链与测试 override 缝）。
final receiptsApiProvider = Provider<ReceiptsApi>(
  (ref) => ReceiptsApi(ref.watch(dioProvider), standardSerializers),
);

/// 合同 client（表单合同下拉/EDIT contractSummary 带出真源；android
/// loadFormContracts 同源）。
final contractsApiProvider = Provider<ContractsApi>(
  (ref) => ContractsApi(ref.watch(dioProvider), standardSerializers),
);

final samplesApiProvider = Provider<SamplesApi>(
  (ref) => SamplesApi(ref.watch(dioProvider), standardSerializers),
);

final testRecordsApiProvider = Provider<TestRecordsApi>(
  (ref) => TestRecordsApi(ref.watch(dioProvider), standardSerializers),
);

/// rules/print 独立基址缝：生产吃 dart-define（AppConfig），测试 override
/// 假 URL 钉 baseUrl 接线（真断言，非空对空）。
final rulesBaseUrlProvider = Provider<String>((ref) => AppConfig.rulesBaseUrl);

final printBaseUrlProvider = Provider<String>((ref) => AppConfig.printBaseUrl);

/// rules 域独立 dio（report-names/参数字典/技术要求三 client 挂此）：
/// 基址=rulesBaseUrl；AuthInterceptor 实例同 store/guard，refresh 回调绑
/// 会话 dio——刷新域=会话基址硬不变式（android PrintWire.kt/
/// ReportPdfPreviewWire.kt 镜像：refresh 打会话后端，不打 rules/print 域）。
final rulesDioProvider = Provider<Dio>(
  (ref) => _independentDio(ref, ref.watch(rulesBaseUrlProvider)),
);

/// print 域独立 dio（printApiProvider 挂此）：同 rules 形状，基址=printBaseUrl。
final printDioProvider = Provider<Dio>(
  (ref) => _independentDio(ref, ref.watch(printBaseUrlProvider)),
);

Dio _independentDio(Ref ref, String baseUrl) {
  final store = ref.watch(tokenStoreProvider);
  final sessionDio = ref.watch(dioProvider);
  return buildDio(
    baseUrl: baseUrl,
    interceptor: AuthInterceptor(
      readAccessToken: store.readAccessToken,
      guard: ref.watch(sessionGuardProvider),
      refresh: () => refreshSessionTokens(store, sessionDio),
    ),
  );
}

/// 会话 refresh 回调（rules/print 独立 dio 共用）：POST /api/auth/refresh 走
/// 会话 dio（基址=后端选择器选定项派生）——刷新域=会话基址不变式的唯一落点。
/// **跨 dio 共享单飞**（2026-12-13 评审 Important 2）：按 store 实例去重——
/// rules/print 两条 dio 并发 401 共用同一把 inflight，第二把等第一把的
/// 结果（saas RT 轮换契约下第二个独立 refresh 携已废 RT 必 401 → 误清
/// 成功会话）。成功：新 token 对落 store，返回新 access；无 RT/换发失败/
/// 读 RT 抛错/响应缺令牌一律返回 null（拦截器落 guard 清会话），本回调
/// 不 throw（SessionRefresh 契约，2026-12-13 评审 Important 1）。
final Map<TokenStore, Future<String?>> _refreshInflights =
    <TokenStore, Future<String?>>{};

Future<String?> refreshSessionTokens(TokenStore store, Dio sessionDio) {
  final inflight = _refreshInflights[store];
  if (inflight != null) return inflight;
  final f = _doRefreshSessionTokens(store, sessionDio);
  _refreshInflights[store] = f;
  // 换发完成即腾位：后续新 401 可再换发（token 已新，不属并发批）。
  f.whenComplete(() {
    if (identical(_refreshInflights[store], f)) _refreshInflights.remove(store);
  });
  return f;
}

Future<String?> _doRefreshSessionTokens(
  TokenStore store,
  Dio sessionDio,
) async {
  try {
    final refreshToken = await store.readRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) return null;
    final resp = await AuthApi(sessionDio, standardSerializers).authRefresh(
      refreshTokenRequest: RefreshTokenRequest(
        (b) => b..refreshToken = refreshToken,
      ),
    );
    final body = resp.data;
    final access = body?.token;
    if (body == null || access == null || access.isEmpty) return null;
    await store.save(accessToken: access, refreshToken: body.refreshToken);
    return access;
  } catch (_) {
    // 读 RT 存储平台异常也归 null（同 AuthInterceptor.onRequest 无头继续形态）。
    return null;
  }
}

/// rules 域四 client（report-names/参数字典/四码表/技术要求）：字典 provider 重挂
/// rulesDio——nextjs 同名路由 2026-11-24 物理删除，会话 dio 是死路径。
/// REQ-2026-044 批②：四类 client 随摘面改由 rules 源生成（lib/generated/rules_api/），
/// 构造传 rules 包 serializers（rules 模型只在 rules 包注册，shared 的解码即空）。
final reportNamesApiProvider = Provider<ReportNamesApi>(
  (ref) => ReportNamesApi(
    ref.watch(rulesDioProvider),
    rules_serializers.standardSerializers,
  ),
);

final inspectionDictionaryApiProvider = Provider<InspectionDictionaryApi>(
  (ref) => InspectionDictionaryApi(
    ref.watch(rulesDioProvider),
    rules_serializers.standardSerializers,
  ),
);

/// 四码表 client（样品编辑器四下拉选项源；rules 域直连——android
/// SampleManagerApis 镜像：catalog/report-names 走 rules 基址，samples 走会话基址，
/// 会话基址打 rules 路由=catch-all HTML 静默空选项 T7 live 指纹）。
final inspectionCatalogApiProvider = Provider<InspectionCatalogApi>(
  (ref) => InspectionCatalogApi(
    ref.watch(rulesDioProvider),
    rules_serializers.standardSerializers,
  ),
);

final technicalRequirementsApiProvider = Provider<TechnicalRequirementsApi>(
  (ref) => TechnicalRequirementsApi(
    ref.watch(rulesDioProvider),
    rules_serializers.standardSerializers,
  ),
);

/// print 域 client（PDF 预览三步链：manifest → schema → render）。
final printApiProvider = Provider<PrintApi>(
  (ref) => PrintApi(ref.watch(printDioProvider), standardSerializers),
);
