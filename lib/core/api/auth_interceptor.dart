import 'package:dio/dio.dart';

import 'session_guard.dart';

/// 401 会话 refresh 回调契约：换发成功返回新 accessToken；无 RT/换发失败/
/// 响应缺令牌一律返回 null（禁 throw）。null → 拦截器落 guard 清会话。
/// 域绑定由构造方闭包决定——rules/print 独立 dio 一律绑会话基址
/// （android bearerClientConfig(tokens, sessionBaseUrl) 镜像：
/// refresh 请求永不打 rules/print 各自域）。
typedef SessionRefresh = Future<String?> Function();

/// 请求侧：非空 token 加 `Authorization: Bearer <token>`；
/// 响应侧：401 且非 auth 端点自身 → 先走 refresh 回调（给了就换发+重放一次，
/// 并发 401 单飞共享同一换发），换发不成 → guard.fire()（清会话回登录页）
/// 再原样上抛。auth 路径排除：登录自身 401（错凭据）不能触发会话失效回路
/// （react 先例）。本层不感知 Widget/路由。
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.readAccessToken,
    required this.guard,
    this.refresh,
  });

  final Future<String?> Function() readAccessToken;
  final SessionGuard guard;

  /// 可选 401 refresh 缝：会话 dio（dioProvider）不挂——401 直接清会话；
  /// rules/print 独立 dio 挂（refresh 域=会话基址）。
  final SessionRefresh? refresh;

  /// buildDio 装配处回填：重放需经同一 dio 走完整拦截器链。
  Dio? _client;
  void attach(Dio dio) => _client = dio;

  /// 重放防死循环旗标：重放后的请求再 401 不再二次换发（extra 面随请求走）。
  static const String refreshRetriedExtraKey = 'lab_refresh_retried';

  /// 并发 401 单飞：共享同一换发 Future（saas 轮换后第二个 refresh 携已废
  /// RT 必 401——react/vue/nextjs 拦截器同纪律）。
  Future<String?>? _inflightRefresh;

  /// auth 端点自身不参与 401 会话失效（react http-client 排除段同形）。
  static bool isAuthPath(String path) => path.contains('/api/auth/');

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    String? token;
    try {
      token = await readAccessToken();
    } catch (_) {
      // 存储读失败不挂死请求：无头继续，服务端 401 经 onError 缝自愈清会话（R6 形态）。
      token = null;
    }
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final isAuth = isAuthPath(err.requestOptions.path);
    if (err.response?.statusCode == 401 && !isAuth) {
      final replayed = await _refreshAndReplay(err);
      if (replayed != null) {
        handler.resolve(replayed);
        return;
      }
      guard.fire();
    }
    handler.next(err);
  }

  /// 换发 + 单次重放；任何一步不成返回 null（落 guard 清会话）。
  Future<Response<dynamic>?> _refreshAndReplay(DioException err) async {
    final cb = refresh;
    final client = _client;
    if (cb == null || client == null) return null;
    final opts = err.requestOptions;
    if (opts.extra[refreshRetriedExtraKey] == true) return null;
    final newToken = await _refreshOnce(cb);
    if (newToken == null || newToken.isEmpty) return null;
    try {
      opts.extra[refreshRetriedExtraKey] = true;
      opts.headers['Authorization'] = 'Bearer $newToken';
      return await client.fetch<dynamic>(opts);
    } catch (_) {
      return null;
    }
  }

  Future<String?> _refreshOnce(SessionRefresh cb) {
    final inflight = _inflightRefresh;
    if (inflight != null) return inflight;
    final f = cb();
    _inflightRefresh = f;
    // 换发完成即腾位：后续新 401 可再换发（token 已新，不属并发批）。
    f.whenComplete(() {
      if (identical(_inflightRefresh, f)) _inflightRefresh = null;
    });
    return f;
  }
}
