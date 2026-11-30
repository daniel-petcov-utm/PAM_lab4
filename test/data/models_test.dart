import 'package:flutter_test/flutter_test.dart';
import 'package:lab_3/data/models/home_feed_model.dart';
import 'package:lab_3/data/models/product_details_model.dart';

import '../helpers.dart';

void main() {
  group('HomeFeedModel', () {
    test('deserializes the real /feed response', () {
      final feed = HomeFeedModel.fromJson(fixtureJson('feed.json'));

      expect(feed.storeName, 'GemStore');
      expect(feed.categories, hasLength(4));
      expect(feed.categories.first.selected, isTrue);
      expect(feed.heroBanner.slides, 3);
      expect(feed.featureProducts.map((p) => p.id), ['p001', 'p002', 'p003']);
      expect(feed.featureProducts[1].price, 45.0);
      expect(feed.recommended, hasLength(2));
      expect(feed.topCollections, hasLength(2));
      expect(feed.categoryPromos, hasLength(2));
    });

    test('toJson produces the same JSON it was parsed from', () {
      final json = fixtureJson('feed.json');

      expect(HomeFeedModel.fromJson(json).toJson(), json);
    });

    test('toEntity keeps all the data', () {
      final entity = HomeFeedModel.fromJson(fixtureJson('feed.json'))
          .toEntity();

      expect(entity.storeName, 'GemStore');
      expect(entity.featureProducts.first.name, 'Turtleneck Sweater');
      expect(entity.newCollection.title, 'HANG OUT & PARTY');
      expect(entity.hasProducts, isTrue);
    });
  });

  group('ProductDetailsModel', () {
    Map<String, dynamic> productJson() =>
        fixtureJson('details.json')['product'] as Map<String, dynamic>;

    test('deserializes the real /feed/details response', () {
      final product = ProductDetailsModel.fromJson(productJson());

      expect(product.id, 'p003');
      expect(product.name, 'Sportwear Set');
      expect(product.galleryImageUrls, hasLength(2));
      expect(product.availableColors.map((c) => c.id), [
        'beige',
        'black',
        'coral',
      ]);
      expect(product.sizeAvailability, {'S': false, 'M': false, 'L': true});
      expect(product.ratingBreakdown.first.percentage, 80);
      expect(product.reviews.first.author, 'Jennifer Rose');
      expect(product.similarProducts, hasLength(3));
      expect(product.actions.isFavorite, isTrue);
      expect(product.actions.addToCartLabel, 'Add To Cart');
    });

    test('toJson produces the same JSON it was parsed from', () {
      final json = productJson();

      expect(ProductDetailsModel.fromJson(json).toJson(), json);
    });

    test('toEntity flattens the actions object', () {
      final entity = ProductDetailsModel.fromJson(productJson()).toEntity();

      expect(entity.isFavorite, isTrue);
      expect(entity.canAddToCart, isTrue);
      expect(entity.addToCartLabel, 'Add To Cart');
    });

    test('supplies safe defaults for optional sections', () {
      final product = ProductDetailsModel.fromJson({
        'id': 'p001',
        'name': 'Turtleneck Sweater',
        'price': 39.99,
        'currency': 'USD',
        'mainImageUrl': 'https://example.com/product.jpg',
      }).toEntity();

      expect(product.galleryImageUrls, ['https://example.com/product.jpg']);
      expect(product.availableSizes, isEmpty);
      expect(product.similarProducts, isEmpty);
      expect(product.isFavorite, isFalse);
      expect(product.canAddToCart, isTrue);
    });

    test('accepts integer prices', () {
      final product = ProductDetailsModel.fromJson({
        'id': 'p1',
        'name': 'Shirt',
        'price': 45,
        'mainImageUrl': 'https://example.com/a.jpg',
      });

      expect(product.price, 45.0);
    });
  });
}
