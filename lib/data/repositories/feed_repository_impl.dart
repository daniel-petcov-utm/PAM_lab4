import 'dart:developer' as developer;

import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../core/result.dart';
import '../../domain/entities/home_feed.dart';
import '../../domain/entities/product_details.dart';
import '../../domain/repositories/feed_repository.dart';
import '../datasources/feed_remote_data_source.dart';

/// DATA layer implementation of [FeedRepository].
///
/// 1. asks the remote data source for JSON models,
/// 2. converts the models into domain entities (`toEntity()`),
/// 3. converts exceptions into [Failure]s, wrapped in a [Result].
class FeedRepositoryImpl implements FeedRepository {
  final FeedRemoteDataSource _remoteDataSource;

  const FeedRepositoryImpl(this._remoteDataSource);

  @override
  Future<Result<HomeFeed>> getHomeFeed() => _guard(() async {
    final model = await _remoteDataSource.fetchHomeFeed();
    return model.toEntity();
  });

  @override
  Future<Result<ProductDetails>> getProductDetails(String productId) =>
      _guard(() async {
        final model = await _remoteDataSource.fetchProductDetails(productId);
        return model.toEntity();
      });

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Ok(await action());
    } on ApiException catch (error) {
      developer.log('API error', name: 'FeedRepository', error: error);
      return Err(_mapException(error));
    } catch (error, stackTrace) {
      developer.log(
        'Unexpected error',
        name: 'FeedRepository',
        error: error,
        stackTrace: stackTrace,
      );
      return const Err(UnexpectedFailure());
    }
  }

  Failure _mapException(ApiException exception) => switch (exception) {
    NetworkException() => const NetworkFailure(),
    RequestTimeoutException() => const TimeoutFailure(),
    ServerException(statusCode: 404) => const NotFoundFailure(),
    ServerException(:final statusCode) => ServerFailure(statusCode),
    ParsingException() => const ParsingFailure(),
  };
}
