import 'package:flutter_test/flutter_test.dart';
import 'package:lab_4/core/error/exceptions.dart';
import 'package:lab_4/core/error/failures.dart';
import 'package:lab_4/core/result.dart';
import 'package:lab_4/data/datasources/feed_remote_data_source.dart';
import 'package:lab_4/data/models/home_feed_model.dart';
import 'package:lab_4/data/models/product_details_model.dart';
import 'package:lab_4/data/repositories/feed_repository_impl.dart';

import '../helpers.dart';

/// Hand-written fake: returns the fixtures or throws [error] if set.
class FakeRemoteDataSource implements FeedRemoteDataSource {
  Object? error;
  String? requestedProductId;

  @override
  Future<HomeFeedModel> fetchHomeFeed() async {
    if (error != null) throw error!;
    return HomeFeedModel.fromJson(fixtureJson('feed.json'));
  }

  @override
  Future<ProductDetailsModel> fetchProductDetails(String productId) async {
    requestedProductId = productId;
    if (error != null) throw error!;
    return ProductDetailsModel.fromJson(
      fixtureJson('details.json')['product'] as Map<String, dynamic>,
    );
  }
}

void main() {
  late FakeRemoteDataSource dataSource;
  late FeedRepositoryImpl repository;

  setUp(() {
    dataSource = FakeRemoteDataSource();
    repository = FeedRepositoryImpl(dataSource);
  });

  test('getHomeFeed returns Ok with the domain entity', () async {
    final result = await repository.getHomeFeed();

    expect(result, isA<Ok>());
    expect((result as Ok).value.storeName, 'GemStore');
  });

  test('getProductDetails forwards the id and returns Ok', () async {
    final result = await repository.getProductDetails('p001');

    expect(dataSource.requestedProductId, 'p001');
    expect(result, isA<Ok>());
  });

  final cases = <String, (Object, Matcher)>{
    'NetworkException': (const NetworkException(), isA<NetworkFailure>()),
    'RequestTimeoutException': (
      const RequestTimeoutException(),
      isA<TimeoutFailure>(),
    ),
    'ServerException 404': (const ServerException(404), isA<NotFoundFailure>()),
    'ServerException 500': (
      const ServerException(500),
      isA<ServerFailure>().having((f) => f.statusCode, 'statusCode', 500),
    ),
    'ParsingException': (const ParsingException(), isA<ParsingFailure>()),
    'any other error': (StateError('boom'), isA<UnexpectedFailure>()),
  };

  cases.forEach((name, testCase) {
    final (error, failureMatcher) = testCase;

    test('maps $name to the right Failure', () async {
      dataSource.error = error;

      final result = await repository.getHomeFeed();

      expect(result, isA<Err>());
      expect((result as Err).failure, failureMatcher);
    });
  });
}
