import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../error/exceptions.dart';

/// Thin wrapper around [http.Client] that performs GET requests and
/// deserializes the JSON body.
///
/// It converts every low-level problem into an [ApiException], so the
/// layers above never have to deal with `http`/`dart:io` specific errors.
class ApiClient {
  final http.Client _client;
  final String baseUrl;
  final Duration timeout;

  ApiClient({
    required this._client,
    required this.baseUrl,
    required this.timeout,
  });

  /// Sends `GET {baseUrl}{path}?{queryParameters}` and returns the decoded
  /// JSON object.
  Future<Map<String, dynamic>> getJson(
    String path, {
    Map<String, String>? queryParameters,
  }) async {
    final uri = Uri.parse('$baseUrl$path').replace(
      queryParameters: (queryParameters?.isEmpty ?? true)
          ? null
          : queryParameters,
    );

    final http.Response response;
    try {
      response = await _client
          .get(uri, headers: const {'Accept': 'application/json'})
          .timeout(timeout);
    } on TimeoutException {
      throw const RequestTimeoutException();
    } on http.ClientException catch (error) {
      throw NetworkException(error.message);
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ServerException(
        response.statusCode,
        'GET $uri failed with status ${response.statusCode}',
      );
    }

    try {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) {
        throw const ParsingException('Expected a JSON object');
      }
      return decoded;
    } on FormatException catch (error) {
      throw ParsingException(error.message);
    }
  }

  void close() => _client.close();
}
