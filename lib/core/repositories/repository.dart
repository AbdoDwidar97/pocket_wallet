import 'package:pocket_wallet/core/network/app_result.dart';

abstract interface class Repository<T> {
  Future<AppResult<T>> getById(String id);

  Future<AppResult<List<T>>> getAll();

  Future<AppResult<void>> save(T item);

  Future<AppResult<void>> delete(String id);
}
