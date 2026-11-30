/// Failures understood by the DOMAIN and PRESENTATION layers.
///
/// Each failure carries a user-friendly [message] that the UI can show as is.
sealed class Failure {
  final String message;

  const Failure(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message = 'No internet connection. Check your network and try again.',
  ]);
}

class TimeoutFailure extends Failure {
  const TimeoutFailure([
    super.message = 'The server is taking too long to respond. Please retry.',
  ]);
}

class ServerFailure extends Failure {
  final int statusCode;

  const ServerFailure(
    this.statusCode, [
    super.message = 'The server returned an error. Please try again later.',
  ]);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'The requested item was not found.']);
}

class ParsingFailure extends Failure {
  const ParsingFailure([
    super.message = 'Received unexpected data from the server.',
  ]);
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'Something went wrong.']);
}
