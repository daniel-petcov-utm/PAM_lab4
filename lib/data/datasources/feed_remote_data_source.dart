import '../../core/constants/api_constants.dart';
import '../../core/error/exceptions.dart';
import '../../core/network/api_client.dart';
import '../models/home_feed_model.dart';
import '../models/json_utils.dart';
import '../models/product_details_model.dart';

/// Talks to the GemStore REST API and returns JSON models.
///
/// Throws an [ApiException] when the request or the deserialization fails.
abstract interface class FeedRemoteDataSource {
  Future<HomeFeedModel> fetchHomeFeed();

  Future<ProductDetailsModel> fetchProductDetails(String productId);
}

class FeedRemoteDataSourceImpl implements FeedRemoteDataSource {
  final ApiClient _apiClient;

  const FeedRemoteDataSourceImpl(this._apiClient);

  @override
  Future<HomeFeedModel> fetchHomeFeed() async {
    final json = await _apiClient.getJson(ApiConstants.feedPath);
    return _deserialize(() => HomeFeedModel.fromJson(json));
  }

  @override
  Future<ProductDetailsModel> fetchProductDetails(String productId) async {
    final json = await _apiClient.getJson(
      ApiConstants.productDetailsPath,
      queryParameters: {'id': productId},
    );
    return _deserialize(
      () => ProductDetailsModel.fromJson(json['product'] as JsonMap),
    );
  }

  /// A wrong JSON shape makes the `as` casts in `fromJson` throw a
  /// [TypeError]. We turn it into a [ParsingException].
  T _deserialize<T>(T Function() parse) {
    try {
      return parse();
    } on TypeError catch (error) {
      throw ParsingException(error.toString());
    }
  }
}
