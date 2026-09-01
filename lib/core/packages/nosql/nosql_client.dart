import 'package:pocket_wallet/core/network/app_result.dart';

abstract interface class NoSqlClient {
  Future<AppResult<Map<String, dynamic>?>> getDocument({
    required String collection,
    required String id,
  });

  Future<AppResult<List<Map<String, dynamic>>>> getDocuments({
    required String collection,
    Map<String, dynamic>? query,
    String? orderByField,
    bool descending = false,
  });

  Future<AppResult<String>> addDocument({
    required String collection,
    required Map<String, dynamic> data,
  });

  Future<AppResult<void>> setDocument({
    required String collection,
    required String id,
    required Map<String, dynamic> data,
  });

  Future<AppResult<void>> updateDocument({
    required String collection,
    required String id,
    required Map<String, dynamic> data,
  });

  Future<AppResult<void>> deleteDocument({
    required String collection,
    required String id,
  });
}
