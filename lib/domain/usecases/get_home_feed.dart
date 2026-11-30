import '../../core/result.dart';
import '../entities/home_feed.dart';
import '../repositories/feed_repository.dart';

/// Use case: load everything the home screen needs.
class GetHomeFeed {
  final FeedRepository _repository;

  const GetHomeFeed(this._repository);

  Future<Result<HomeFeed>> call() => _repository.getHomeFeed();
}
