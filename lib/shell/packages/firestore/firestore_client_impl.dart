import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pocket_wallet/core/network/network_executor.dart';
import '../../../core/network/app_result.dart';
import '../../../core/network/network_failure.dart';
import '../../../core/packages/nosql/nosql_client.dart';

class FirestoreClientImpl implements NoSqlClient {
  final NetworkExecutor _executor;
  final FirebaseFirestore _firestore;

  FirestoreClientImpl({
    required NetworkExecutor executor,
    FirebaseFirestore? firestore,
  })  : _executor = executor,
        _firestore = firestore ?? FirebaseFirestore.instance;

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FirebaseException catch (e) {
      throw AppFailure(e.message ?? 'Firestore error', code: e.code);
    }
  }

  @override
  Future<AppResult<String>> addDocument({
    required String collection,
    required Map<String, dynamic> data,
  }) {
    return _executor.execute(
      () => _guard(() async {
        final docRef = await _firestore.collection(collection).add(data);
        return docRef.id;
      }),
      fallbackMessage: 'Failed to add document.',
    );
  }

  @override
  Future<AppResult<Map<String, dynamic>?>> getDocument({
    required String collection,
    required String id,
  }) {
    return _executor.execute(
      () => _guard(() async {
        final snapshot = await _firestore.collection(collection).doc(id).get();
        final data = snapshot.data();
        if (data != null) {
          data['id'] = snapshot.id;
        }
        return data;
      }),
      fallbackMessage: 'Failed to fetch document.',
    );
  }

  @override
  Future<AppResult<List<Map<String, dynamic>>>> getDocuments({
    required String collection,
    Map<String, dynamic>? query,
    String? orderByField,
    bool descending = false,
  }) {
    return _executor.execute(
      () => _guard(() async {
        Query<Map<String, dynamic>> ref = _firestore.collection(collection);
        if (query != null) {
          query.forEach((key, value) {
            ref = ref.where(key, isEqualTo: value);
          });
        }
        
        if (orderByField != null) {
          ref = ref.orderBy(orderByField, descending: descending);
        }

        final snapshot = await ref.get();

        return snapshot.docs.map((doc) {
          final data = doc.data();
          data['id'] = doc.id;
          return data;
        }).toList();
      }),
      fallbackMessage: 'Failed to fetch documents.',
    );
  }

  @override
  Future<AppResult<void>> setDocument({
    required String collection,
    required String id,
    required Map<String, dynamic> data,
  }) {
    return _executor.execute(
      () => _guard(() => _firestore.collection(collection).doc(id).set(data)),
      fallbackMessage: 'Failed to save document.',
    );
  }

  @override
  Future<AppResult<void>> updateDocument({
    required String collection,
    required String id,
    required Map<String, dynamic> data,
  }) {
    return _executor.execute(
      () => _guard(() => _firestore.collection(collection).doc(id).update(data)),
      fallbackMessage: 'Failed to update document.',
    );
  }

  @override
  Future<AppResult<void>> deleteDocument({
    required String collection,
    required String id,
  }) {
    return _executor.execute(
      () => _guard(() => _firestore.collection(collection).doc(id).delete()),
      fallbackMessage: 'Failed to delete document.',
    );
  }
}
