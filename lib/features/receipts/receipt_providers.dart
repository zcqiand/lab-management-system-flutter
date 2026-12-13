import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
/// 会话 dio（基址=API_BASE_URL 域）——刷新域=会话基址不变式的唯一落点。
/// 成功：新 token 对落 store，返回新 access；无 RT/换发失败/响应缺令牌一律
/// 返回 null（拦截器落 guard 清会话），本回调不 throw（SessionRefresh 契约）。
Future<String?> refreshSessionTokens(TokenStore store, Dio sessionDio) async {
  final refreshToken = await store.readRefreshToken();
  if (refreshToken == null || refreshToken.isEmpty) return null;
  try {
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
    return null;
  }
}

/// rules 域三 client（report-names/参数字典/技术要求）：字典 provider 重挂
/// rulesDio——nextjs 同名路由 2026-11-24 物理删除，会话 dio 是死路径。
final reportNamesApiProvider = Provider<ReportNamesApi>(
  (ref) => ReportNamesApi(ref.watch(rulesDioProvider), standardSerializers),
);

final inspectionDictionaryApiProvider = Provider<InspectionDictionaryApi>(
  (ref) =>
      InspectionDictionaryApi(ref.watch(rulesDioProvider), standardSerializers),
);

final technicalRequirementsApiProvider = Provider<TechnicalRequirementsApi>(
  (ref) => TechnicalRequirementsApi(
    ref.watch(rulesDioProvider),
    standardSerializers,
  ),
);

/// print 域 client（PDF 预览三步链：manifest → schema → render）。
final printApiProvider = Provider<PrintApi>(
  (ref) => PrintApi(ref.watch(printDioProvider), standardSerializers),
);
