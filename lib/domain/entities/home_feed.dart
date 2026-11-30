import 'product.dart';

/// Everything the home screen displays, as returned by `GET /feed`.
class HomeFeed {
  final String storeName;
  final List<ProductCategory> categories;
  final HeroBanner heroBanner;
  final List<Product> featureProducts;
  final NewCollection newCollection;
  final List<Product> recommended;
  final List<TopCollection> topCollections;
  final List<CategoryPromo> categoryPromos;

  const HomeFeed({
    required this.storeName,
    required this.categories,
    required this.heroBanner,
    required this.featureProducts,
    required this.newCollection,
    required this.recommended,
    required this.topCollections,
    required this.categoryPromos,
  });

  bool get hasProducts => featureProducts.isNotEmpty || recommended.isNotEmpty;
}

class ProductCategory {
  final String id;
  final String name;
  final bool selected;
  final String iconUrl;

  const ProductCategory({
    required this.id,
    required this.name,
    required this.selected,
    required this.iconUrl,
  });
}

class HeroBanner {
  final String id;
  final String title;
  final String imageUrl;
  final String action;
  final int slides;
  final int activeSlide;

  const HeroBanner({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.action,
    required this.slides,
    required this.activeSlide,
  });
}

class NewCollection {
  final String label;
  final String title;
  final String imageUrl;

  const NewCollection({
    required this.label,
    required this.title,
    required this.imageUrl,
  });
}

class TopCollection {
  final String id;
  final String label;
  final String title;
  final String imageUrl;

  const TopCollection({
    required this.id,
    required this.label,
    required this.title,
    required this.imageUrl,
  });
}

class CategoryPromo {
  final String id;
  final String category;
  final String title;
  final String imageUrl;

  const CategoryPromo({
    required this.id,
    required this.category,
    required this.title,
    required this.imageUrl,
  });
}
