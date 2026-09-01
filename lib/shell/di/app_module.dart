import 'package:pocket_wallet/core/auth_manager/auth_manager.dart';
import 'package:pocket_wallet/core/di/service_locator.dart';
import 'package:pocket_wallet/core/network/network_executor.dart';
import 'package:pocket_wallet/shell/auth_manager/google_auth_manager_impl.dart';
import 'package:pocket_wallet/shell/network/firestore/firestore_network_creator.dart';
import 'package:pocket_wallet/shell/network/network_executor_impl.dart';
import '../../core/navigation/navigation_manager.dart';
import '../../core/packages/nosql/nosql_client.dart';
import '../navigation/navigation_manager_impl.dart';
import '../../core/repositories/expense_repo.dart';
import '../repositories/expense_repo_impl.dart';

void initDependencies(ServiceLocator sl) {

  sl.registerLazySingleton<AuthManager>(
    () => GoogleAuthManagerImpl(),
  );

  sl.registerLazySingleton<NavigationManager>(
    () => NavigationManagerImpl(),
  );

  sl.registerLazySingleton<NetworkExecutor>(
    () => NetworkExecutorImpl(),
  );

  sl.registerLazySingleton<NoSqlClient>(
    () => FirestoreNetworkCreator(executor: sl.get<NetworkExecutor>()).create(),
  );

  sl.registerLazySingleton<ExpenseRepo>(
    () => ExpenseRepoImpl(
      noSqlClient: sl.get<NoSqlClient>(),
      authManager: sl.get<AuthManager>(),
    ),
  );
}
