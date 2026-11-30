import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lab_3/core/constants/api_constants.dart';
import 'package:lab_3/core/error/exceptions.dart';
import 'package:lab_3/core/network/api_client.dart';
import 'package:lab_3/data/datasources/feed_remote_data_source.dart';

import '../helpers.dart';

void main() {
  late List<Uri> requests;

  FeedRemoteDataSource dataSourceReturning(String body, [int status = 200]) {
    requests = [];
    return FeedRemoteDataSourceImpl(
      ApiClient(
        client: MockClient((request) async {
          requests.add(request.url);
          return http.Response(body, status);
        }),
        baseUrl: ApiConstants.baseUrl,
        timeout: const Duration(seconds: 5),
      ),
    );
  }

  test('fetchHomeFeed calls GET /feed and parses the body', () async {
    final dataSource = dataSourceReturning(fixture('feed.json'));

    final feed = await dataSource.fetchHomeFeed();

    expect(requests.single.toString(), '${ApiConstants.baseUrl}/feed');
    expect(feed.storeName, 'GemStore');
  });

  test(
    'fetchProductDetails sends the product id as a query parameter',
    () async {
      final dataSource = dataSourceReturning(fixture('details.json'));

      final product = await dataSource.fetchProductDetails('p001');

      expect(requests.single.path, '/lab2026/v1/feed/details');
      expect(requests.single.queryParameters, {'id': 'p001'});
      // The lab API always answers with the same product.
      expect(product.id, 'p003');
    },
  );

  test('throws ParsingException when the JSON shape is wrong', () async {
    final dataSource = dataSourceReturning('{"storeName": 42}');

    expect(dataSource.fetchHomeFeed(), throwsA(isA<ParsingException>()));
  });

  test('throws ParsingException when "product" is missing', () async {
    final dataSource = dataSourceReturning('{}');

    expect(
      dataSource.fetchProductDetails('p001'),
      throwsA(isA<ParsingException>()),
    );
  });

  test('propagates ServerException from the API client', () async {
    final dataSource = dataSourceReturning('oops', 500);

    expect(dataSource.fetchHomeFeed(), throwsA(isA<ServerException>()));
  });
}
