sealed class Result<S, E> {
  const Result();
}

final class Success<S, E> extends Result<S, E> {
  const Success(this.value);
  final S value;
}

final class Failure<S, E> extends Result<S, E> {
  const Failure(this.exception);
  final E exception;
}

/// Convenience alias used across the app.
typedef EitherResponse<T> = Result<T, ApiException>;

class ApiException implements Exception {
  String message;
  String? errorType;
  ApiException(this.message, [this.errorType]);

  @override
  String toString() => message;
}
