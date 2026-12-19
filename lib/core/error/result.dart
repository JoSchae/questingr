/// Uniform result type for all repository / data-source operations.
/// UI and domain code never see exceptions from the storage layer —
/// they get a [Result] and can pattern-match on it.
sealed class Result<T> {
  const Result();

  R fold<R>(R Function(T value) ok, R Function(AppError error) err);

  bool get isOk => this is Ok<T>;
  bool get isErr => this is Err<T>;
  T? get valueOrNull => isOk ? (this as Ok<T>).value : null;
  AppError? get errorOrNull => isErr ? (this as Err<T>).error : null;
}

final class Ok<T> extends Result<T> {
  const Ok(this.value);
  final T value;
  @override
  R fold<R>(R Function(T value) ok, R Function(AppError error) err) => ok(value);
}

final class Err<T> extends Result<T> {
  const Err(this.error);
  final AppError error;
  @override
  R fold<R>(R Function(T value) ok, R Function(AppError error) err) => err(error);
}

/// Base type for all expected failure modes of the app.
sealed class AppError {
  const AppError(this.message);
  final String message;
}

final class NotFoundError extends AppError {
  const NotFoundError(super.message);
}

final class StorageError extends AppError {
  const StorageError(super.message);
}

final class ValidationError extends AppError {
  const ValidationError(super.message);
}

final class UnknownError extends AppError {
  const UnknownError(super.message);
}
