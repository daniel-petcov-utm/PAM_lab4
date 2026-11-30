import 'error/failures.dart';

/// The outcome of an operation that can fail: either [Ok] with a value
/// or [Err] with a [Failure].
///
/// Returning a [Result] (instead of throwing) makes the possible failure
/// explicit in the method signature, and Dart's `switch` forces the caller
/// to handle both cases.
sealed class Result<T> {
  const Result();
}

final class Ok<T> extends Result<T> {
  final T value;

  const Ok(this.value);
}

final class Err<T> extends Result<T> {
  final Failure failure;

  const Err(this.failure);
}
