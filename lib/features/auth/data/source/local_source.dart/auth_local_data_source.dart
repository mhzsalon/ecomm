import 'package:ecomm/core/error/exceptions.dart';
import 'package:ecomm/core/storage/hive_local_storage.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUserId(String userId);
  Future<String?> getCachedUserId();
  Future<void> deleteCachedUserId();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final HiveLocalStorage storage;
  static const _userIdKey = 'userId';

  AuthLocalDataSourceImpl(this.storage);

  @override
  Future<void> cacheUserId(String userId) async {
    try {
      await storage.put(_userIdKey, userId);
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<String?> getCachedUserId() async {
    try {
      return await storage.get<String>(_userIdKey);
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> deleteCachedUserId() async {
    try {
      await storage.delete(_userIdKey);
    } catch (e) {
      throw CacheException(e.toString());
    }
  }
}
