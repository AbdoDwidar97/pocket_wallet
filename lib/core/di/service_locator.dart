abstract interface class ServiceLocator {
  T get<T extends Object>();

  void registerLazySingleton<T extends Object>(T Function() factory);

  void registerFactory<T extends Object>(T Function() factory);
}
