import 'package:lab_management_system_flutter/core/backend/backend_selector.dart';

/// 测试专用内存 fake：BackendPrefs 契约的确定性实现（键名语义同生产，
/// 实现为字段不引常量——in_memory_token_store 同款纪律）。
class InMemoryBackendPrefs implements BackendPrefs {
  final Map<String, String> map = <String, String>{};

  @override
  String? getString(String key) => map[key];

  @override
  Future<void> setString(String key, String value) async {
    map[key] = value;
  }
}
