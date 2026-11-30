import '../../core/result.dart';
import '../entities/home_feed.dart';
import '../entities/product_details.dart';

/// Contract the DOMAIN layer needs for reading store data.
///
/// The domain only knows this interface. The DATA layer provides the
/// implementation (FeedRepositoryImpl), so the business logic does not
/// depend on HTTP, JSON or any specific API.
abstract interface class FeedRepository {
  Future<Result<HomeFeed>> getHomeFeed();

  Future<Result<ProductDetails>> getProductDetails(String productId);
}
