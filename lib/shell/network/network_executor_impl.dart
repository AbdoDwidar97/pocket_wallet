import 'dart:async';
import 'dart:io';

import 'package:pocket_wallet/core/network/app_result.dart';
import 'package:pocket_wallet/core/network/network_executor.dart';
import 'package:pocket_wallet/core/network/network_failure.dart';

class NetworkExecutorImpl implements NetworkExecutor {
  @override
  Future<AppResult<T>> execute<T>(
    Future<T> Function() action, {
    String fallbackMessage = 'Network request failed.',
  }) async {
    try {
      final data = await action();
      return Success(data);
    } on AppFailure catch (error) {
      return Failure(error.message);
    } on SocketException {
      return Failure('No internet connection.');
    } on TimeoutException {
      return Failure('Request timed out. Please try again.');
    } on HttpException {
      return Failure('Server error. Please try again later.');
    } catch (_) {
      return Failure(fallbackMessage);
    }
  }
}

