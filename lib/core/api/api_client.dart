import 'package:dio/dio.dart';

import 'auth_interceptor.dart';

/// Dio 构建缝：测试经 providers override 整体替换，不走此函数。
Dio buildDio({required String baseUrl, required Interceptor interceptor}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );
  // 401 重放需经同一 dio 走完整拦截器链，装配处回填（非 AuthInterceptor 无此缝）。
  if (interceptor is AuthInterceptor) interceptor.attach(dio);
  dio.interceptors.add(interceptor);
  return dio;
}
