import 'package:pocket_wallet/core/network/network_creator.dart';
import 'package:pocket_wallet/core/network/network_executor.dart';
import 'package:pocket_wallet/core/packages/firestore/firestore_client.dart';
import 'package:pocket_wallet/shell/packages/firestore/firestore_client_impl.dart';

class FirestoreNetworkCreator implements NetworkCreator<FirestoreClient> {
  FirestoreNetworkCreator({required NetworkExecutor executor})
      : _executor = executor;

  final NetworkExecutor _executor;

  @override
  FirestoreClient create() {
    return FirestoreClientImpl(executor: _executor);
  }
}
