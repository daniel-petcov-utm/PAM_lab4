import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lab_3/core/error/exceptions.dart';
import 'package:lab_3/core/network/api_client.dart';

ApiClient clientReturning(
  Future<http.Response> Function(http.Request request) handler, {
  Duration timeout = const Duration(seconds: 5),
}) => ApiClient(
  client: MockClient(handler),
  baseUrl: 'https://example.com/v1',
  timeout: timeout,
);

void main() {
  test('builds the URL with path and query parameters', () async {
    late Uri requested;
    final client = clientReturning((request) async {
      requested = request.url;
      return http.Response('{}', 200);
    });

    await client.getJson('/feed/details', queryParameters: {'id': 'p001'});

    expect(requested.toString(), 'https://example.com/v1/feed/details?id=p001');
  });

  test('decodes a JSON object body', () async {
    final client = clientReturning(
      (_) async => http.Response('{"storeName":"GemStore"}', 200),
    );

    expect(await client.getJson('/feed'), {'storeName': 'GemStore'});
  });

  test('throws ServerException with the status code on non-2xx', () async {
    final client = clientReturning(
      (_) async => http.Response('Page not found', 404),
    );

    expect(
      client.getJson('/missing'),
      throwsA(isA<ServerException>().having((e) => e.statusCode, 'code', 404)),
    );
  });

  test('throws ParsingException on invalid JSON', () async {
    final client = clientReturning((_) async => http.Response('<html>', 200));

    expect(client.getJson('/feed'), throwsA(isA<ParsingException>()));
  });

  test('throws ParsingException when the body is not a JSON object', () async {
    final client = clientReturning((_) async => http.Response('[1, 2]', 200));

    expect(client.getJson('/feed'), throwsA(isA<ParsingException>()));
  });

  test('throws NetworkException when the connection fails', () async {
    final client = clientReturning(
      (_) async => throw http.ClientException('Connection refused'),
    );

    expect(client.getJson('/feed'), throwsA(isA<NetworkException>()));
  });

  test('throws RequestTimeoutException when the server is too slow', () async {
    final client = clientReturning((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 200));
      return http.Response('{}', 200);
    }, timeout: const Duration(milliseconds: 20));

    expect(client.getJson('/feed'), throwsA(isA<RequestTimeoutException>()));
  });
}
