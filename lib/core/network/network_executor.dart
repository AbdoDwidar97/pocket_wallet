import 'package:pocket_wallet/core/network/app_result.dart';

abstract interface class NetworkExecutor {
  Future<AppResult<T>> execute<T>(
    Future<T> Function() action, {
    String fallbackMessage = 'Network request failed.',
  });
}
