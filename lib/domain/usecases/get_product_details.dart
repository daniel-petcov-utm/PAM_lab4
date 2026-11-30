import '../../core/error/failures.dart';
import '../../core/result.dart';
import '../entities/product_details.dart';
import '../repositories/feed_repository.dart';

/// Use case: load the details of a single product.
///
/// Business rule: the details must belong to the product that was asked
/// for. If the server answers with a different product (the lab API always
/// returns the same one), the requested product is treated as unavailable.
class GetProductDetails {
  final FeedRepository _repository;

  const GetProductDetails(this._repository);

  Future<Result<ProductDetails>> call(String productId) async {
    if (productId.trim().isEmpty) {
      return const Err(NotFoundFailure());
    }

    final result = await _repository.getProductDetails(productId);

    return switch (result) {
      Ok(value: final product) when product.id != productId => const Err(
        NotFoundFailure(),
      ),
      _ => result,
    };
  }
}
