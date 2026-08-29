import 'package:pocket_wallet/core/network/network_creator.dart';
import 'package:pocket_wallet/core/network/network_executor.dart';
import 'package:pocket_wallet/shell/packages/firestore/firestore_client_impl.dart';

import '../../../core/packages/nosql/nosql_client.dart';

class FirestoreNetworkCreator implements NetworkCreator<NoSqlClient> {
  FirestoreNetworkCreator({required NetworkExecutor executor})
      : _executor = executor;

  final NetworkExecutor _executor;

  @override
  NoSqlClient create() {
    return FirestoreClientImpl(executor: _executor);
  }
}
