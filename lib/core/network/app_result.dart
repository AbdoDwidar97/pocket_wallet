sealed class AppResult<T> {
  const AppResult();

  R when<R>({
    required R Function(T data) onSuccess,
    required R Function(String message) onFailure,
  }) {
    if (this is Success<T>) {
      return onSuccess((this as Success<T>).data);
    } else if (this is Failure<T>) {
      return onFailure((this as Failure<T>).message);
    }
    throw Exception('Unhandled AppResult state');
  }
}

final class Success<T> extends AppResult<T> {
  const Success(this.data);

  final T data;
}

final class Failure<T> extends AppResult<T> {
  const Failure(this.message);

  final String message;
}
