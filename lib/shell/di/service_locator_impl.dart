import 'package:get_it/get_it.dart';
import 'package:pocket_wallet/core/di/service_locator.dart';

final sLocator = ServiceLocatorImpl();

class ServiceLocatorImpl implements ServiceLocator {
  ServiceLocatorImpl({GetIt? getIt}) : _getIt = getIt ?? GetIt.instance;

  final GetIt _getIt;

  @override
  T get<T extends Object>() => _getIt.get<T>();

  @override
  void registerLazySingleton<T extends Object>(T Function() factory) {
    _getIt.registerLazySingleton<T>(factory);
  }

  @override
  void registerFactory<T extends Object>(T Function() factory) {
    _getIt.registerFactory<T>(factory);
  }
}
