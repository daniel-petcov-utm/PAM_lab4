/// Exceptions thrown by the DATA layer (API client and data sources).
///
/// They describe *technical* problems. The repository converts them into
/// [Failure]s (see failures.dart) before they reach the domain/presentation.
sealed class ApiException implements Exception {
  final String message;

  const ApiException(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

/// No connection, DNS failure, connection reset...
class NetworkException extends ApiException {
  const NetworkException([super.message = 'Network error']);
}

/// The server did not answer in time.
class RequestTimeoutException extends ApiException {
  const RequestTimeoutException([super.message = 'Request timed out']);
}

/// The server answered with a non-2xx HTTP status code.
class ServerException extends ApiException {
  final int statusCode;

  const ServerException(this.statusCode, [super.message = 'Server error']);
}

/// The response body is not the JSON we expected.
class ParsingException extends ApiException {
  const ParsingException([super.message = 'Invalid response format']);
}
