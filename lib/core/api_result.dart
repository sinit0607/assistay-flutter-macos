sealed class ApiResult<T> {
  const ApiResult();

  bool get isSuccess => this is ApiSuccess<T>;
  bool get isFailure => this is ApiFailure<T>;

  int? get statusCode => switch (this) {
        ApiSuccess<T>(:final statusCode) => statusCode,
        ApiFailure<T>(:final statusCode) => statusCode,
      };

  T? get dataOrNull => switch (this) {
        ApiSuccess<T>(:final data) => data,
        ApiFailure<T>(:final error) => (error is T ? error : null),
      };

  String? get errorMessage => switch (this) {
        ApiFailure<T>(:final message) => message,
        _ => null,
      };

  // The raw error body from a failed call (e.g. the API's {status, msg} payload),
  // so api-fail branches can read the server error like they read success data.
  Object? get errorOrNull => switch (this) {
        ApiFailure<T>(:final error) => error,
        _ => null,
      };
}

class ApiSuccess<T> extends ApiResult<T> {
  final T data;
  final int? statusCode;

  const ApiSuccess(this.data, {this.statusCode});
}

class ApiFailure<T> extends ApiResult<T> {
  final String message;
  final Object? error;
  final StackTrace? stackTrace;
  final int? statusCode;

  const ApiFailure({
    required this.message,
    this.error,
    this.stackTrace,
    this.statusCode,
  });
}
