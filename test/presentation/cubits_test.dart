import 'package:flutter_test/flutter_test.dart';
import 'package:lab_4/core/error/failures.dart';
import 'package:lab_4/core/result.dart';
import 'package:lab_4/data/models/home_feed_model.dart';
import 'package:lab_4/data/models/product_details_model.dart';
import 'package:lab_4/domain/entities/home_feed.dart';
import 'package:lab_4/domain/entities/product_details.dart';
import 'package:lab_4/domain/repositories/feed_repository.dart';
import 'package:lab_4/domain/usecases/get_home_feed.dart';
import 'package:lab_4/domain/usecases/get_product_details.dart';
import 'package:lab_4/presentation/cubits/favorites_cubit.dart';
import 'package:lab_4/presentation/cubits/home_cubit.dart';
import 'package:lab_4/presentation/cubits/product_cubit.dart';

import '../helpers.dart';

/// Fake repository whose answers are set by each test.
class FakeFeedRepository implements FeedRepository {
  Result<HomeFeed> homeResult = Ok(
    HomeFeedModel.fromJson(fixtureJson('feed.json')).toEntity(),
  );
  Result<ProductDetails> productResult = Ok(
    ProductDetailsModel.fromJson(
      fixtureJson('details.json')['product'] as Map<String, dynamic>,
    ).toEntity(),
  );

  @override
  Future<Result<HomeFeed>> getHomeFeed() async => homeResult;

  @override
  Future<Result<ProductDetails>> getProductDetails(String productId) async =>
      productResult;
}

void main() {
  late FakeFeedRepository repository;

  setUp(() => repository = FakeFeedRepository());

  group('HomeCubit', () {
    test('load emits Loading then Loaded', () async {
      final cubit = HomeCubit(GetHomeFeed(repository));
      final states = expectLater(
        cubit.stream,
        emitsInOrder([isA<HomeLoading>(), isA<HomeLoaded>()]),
      );

      await cubit.load();

      await states;
      expect((cubit.state as HomeLoaded).feed.storeName, 'GemStore');
    });

    test('load emits Error with the failure message', () async {
      repository.homeResult = const Err(NetworkFailure());
      final cubit = HomeCubit(GetHomeFeed(repository));

      await cubit.load();

      expect(cubit.state, isA<HomeError>());
      expect(
        (cubit.state as HomeError).message,
        const NetworkFailure().message,
      );
    });

    test('load emits Empty when the feed has no products', () async {
      final feed = (repository.homeResult as Ok<HomeFeed>).value;
      repository.homeResult = Ok(
        HomeFeed(
          storeName: feed.storeName,
          categories: feed.categories,
          heroBanner: feed.heroBanner,
          featureProducts: const [],
          newCollection: feed.newCollection,
          recommended: const [],
          topCollections: feed.topCollections,
          categoryPromos: feed.categoryPromos,
        ),
      );
      final cubit = HomeCubit(GetHomeFeed(repository));

      await cubit.load();

      expect(cubit.state, isA<HomeEmpty>());
    });

    test('a failed refresh keeps the old data and reports the error', () async {
      final cubit = HomeCubit(GetHomeFeed(repository));
      await cubit.load();
      final oldFeed = (cubit.state as HomeLoaded).feed;

      repository.homeResult = const Err(TimeoutFailure());
      await cubit.refresh();

      final state = cubit.state as HomeLoaded;
      expect(state.feed, same(oldFeed));
      expect(state.refreshError, const TimeoutFailure().message);
    });
  });

  group('ProductCubit', () {
    test('load emits Loading then Loaded', () async {
      final cubit = ProductCubit(GetProductDetails(repository));
      final states = expectLater(
        cubit.stream,
        emitsInOrder([isA<ProductLoading>(), isA<ProductLoaded>()]),
      );

      await cubit.load('p003');

      await states;
    });

    test('NotFoundFailure becomes ProductNotFound', () async {
      repository.productResult = const Err(NotFoundFailure());
      final cubit = ProductCubit(GetProductDetails(repository));

      await cubit.load('p999');

      expect(cubit.state, isA<ProductNotFound>());
    });

    test('other failures become ProductError', () async {
      repository.productResult = const Err(ServerFailure(500));
      final cubit = ProductCubit(GetProductDetails(repository));

      await cubit.load('p003');

      expect(cubit.state, isA<ProductError>());
    });

    test('a product the server does not have is unavailable', () async {
      // The fake (like the real API) always answers with product p003.
      final cubit = ProductCubit(GetProductDetails(repository));

      await cubit.load('p001');

      expect(cubit.state, isA<ProductNotFound>());
    });

    test('an empty id is rejected by the use case', () async {
      final cubit = ProductCubit(GetProductDetails(repository));

      await cubit.load('  ');

      expect(cubit.state, isA<ProductNotFound>());
    });
  });

  group('FavoritesCubit', () {
    test('keeps one shared toggle state per product', () {
      final cubit = FavoritesCubit({'p003'});

      cubit.toggle('p001');
      expect(cubit.state, containsAll(<String>['p003', 'p001']));

      cubit.toggle('p003');
      expect(cubit.state, isNot(contains('p003')));
      expect(cubit.state, contains('p001'));
    });
  });
}
