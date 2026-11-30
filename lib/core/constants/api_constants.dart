/// Endpoints of the GemStore REST API provided for the lab.
abstract final class ApiConstants {
  static const String baseUrl = 'https://test-api-jlbn.onrender.com/lab2026/v1';

  /// Home screen feed (store name, categories, banners, products...).
  static const String feedPath = '/feed';

  /// Product details. Receives the product id as the `id` query parameter.
  static const String productDetailsPath = '/feed/details';

  /// The API is hosted on Render's free tier, which "sleeps" when idle.
  /// The first request after a pause can take up to ~50 seconds.
  static const Duration requestTimeout = Duration(seconds: 60);
}
