import '../../domain/entities/home_feed.dart';
import 'json_utils.dart';
import 'product_model.dart';

/// JSON representation of the `GET /feed` response.
class HomeFeedModel {
  final String storeName;
  final List<ProductCategoryModel> categories;
  final HeroBannerModel heroBanner;
  final List<ProductModel> featureProducts;
  final NewCollectionModel newCollection;
  final List<ProductModel> recommended;
  final List<TopCollectionModel> topCollections;
  final List<CategoryPromoModel> categoryPromos;

  const HomeFeedModel({
    required this.storeName,
    required this.categories,
    required this.heroBanner,
    required this.featureProducts,
    required this.newCollection,
    required this.recommended,
    required this.topCollections,
    required this.categoryPromos,
  });

  factory HomeFeedModel.fromJson(JsonMap json) => HomeFeedModel(
    storeName: json['storeName'] as String,
    categories: parseList(json, 'categories', ProductCategoryModel.fromJson),
    heroBanner: HeroBannerModel.fromJson(json['heroBanner'] as JsonMap),
    featureProducts: parseList(json, 'featureProducts', ProductModel.fromJson),
    newCollection: NewCollectionModel.fromJson(
      json['newCollection'] as JsonMap,
    ),
    recommended: parseList(json, 'recommended', ProductModel.fromJson),
    topCollections: parseList(
      json,
      'topCollections',
      TopCollectionModel.fromJson,
    ),
    categoryPromos: parseList(
      json,
      'categoryPromos',
      CategoryPromoModel.fromJson,
    ),
  );

  JsonMap toJson() => {
    'storeName': storeName,
    'categories': categories.map((item) => item.toJson()).toList(),
    'heroBanner': heroBanner.toJson(),
    'featureProducts': featureProducts.map((item) => item.toJson()).toList(),
    'newCollection': newCollection.toJson(),
    'recommended': recommended.map((item) => item.toJson()).toList(),
    'topCollections': topCollections.map((item) => item.toJson()).toList(),
    'categoryPromos': categoryPromos.map((item) => item.toJson()).toList(),
  };

  HomeFeed toEntity() => HomeFeed(
    storeName: storeName,
    categories: categories.map((item) => item.toEntity()).toList(),
    heroBanner: heroBanner.toEntity(),
    featureProducts: featureProducts.map((item) => item.toEntity()).toList(),
    newCollection: newCollection.toEntity(),
    recommended: recommended.map((item) => item.toEntity()).toList(),
    topCollections: topCollections.map((item) => item.toEntity()).toList(),
    categoryPromos: categoryPromos.map((item) => item.toEntity()).toList(),
  );
}

class ProductCategoryModel {
  final String id;
  final String name;
  final bool selected;
  final String iconUrl;

  const ProductCategoryModel({
    required this.id,
    required this.name,
    required this.selected,
    required this.iconUrl,
  });

  factory ProductCategoryModel.fromJson(JsonMap json) => ProductCategoryModel(
    id: json['id'] as String,
    name: json['name'] as String,
    selected: json['selected'] as bool? ?? false,
    iconUrl: json['iconUrl'] as String,
  );

  JsonMap toJson() => {
    'id': id,
    'name': name,
    'selected': selected,
    'iconUrl': iconUrl,
  };

  ProductCategory toEntity() =>
      ProductCategory(id: id, name: name, selected: selected, iconUrl: iconUrl);
}

class HeroBannerModel {
  final String id;
  final String title;
  final String imageUrl;
  final String action;
  final int slides;
  final int activeSlide;

  const HeroBannerModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.action,
    required this.slides,
    required this.activeSlide,
  });

  factory HeroBannerModel.fromJson(JsonMap json) => HeroBannerModel(
    id: json['id'] as String,
    title: json['title'] as String,
    imageUrl: json['imageUrl'] as String,
    action: json['action'] as String? ?? '',
    slides: json['slides'] as int? ?? 1,
    activeSlide: json['activeSlide'] as int? ?? 0,
  );

  JsonMap toJson() => {
    'id': id,
    'title': title,
    'imageUrl': imageUrl,
    'action': action,
    'slides': slides,
    'activeSlide': activeSlide,
  };

  HeroBanner toEntity() => HeroBanner(
    id: id,
    title: title,
    imageUrl: imageUrl,
    action: action,
    slides: slides,
    activeSlide: activeSlide,
  );
}

class NewCollectionModel {
  final String label;
  final String title;
  final String imageUrl;

  const NewCollectionModel({
    required this.label,
    required this.title,
    required this.imageUrl,
  });

  factory NewCollectionModel.fromJson(JsonMap json) => NewCollectionModel(
    label: json['label'] as String,
    title: json['title'] as String,
    imageUrl: json['imageUrl'] as String,
  );

  JsonMap toJson() => {'label': label, 'title': title, 'imageUrl': imageUrl};

  NewCollection toEntity() =>
      NewCollection(label: label, title: title, imageUrl: imageUrl);
}

class TopCollectionModel {
  final String id;
  final String label;
  final String title;
  final String imageUrl;

  const TopCollectionModel({
    required this.id,
    required this.label,
    required this.title,
    required this.imageUrl,
  });

  factory TopCollectionModel.fromJson(JsonMap json) => TopCollectionModel(
    id: json['id'] as String,
    label: json['label'] as String,
    title: json['title'] as String,
    imageUrl: json['imageUrl'] as String,
  );

  JsonMap toJson() => {
    'id': id,
    'label': label,
    'title': title,
    'imageUrl': imageUrl,
  };

  TopCollection toEntity() =>
      TopCollection(id: id, label: label, title: title, imageUrl: imageUrl);
}

class CategoryPromoModel {
  final String id;
  final String category;
  final String title;
  final String imageUrl;

  const CategoryPromoModel({
    required this.id,
    required this.category,
    required this.title,
    required this.imageUrl,
  });

  factory CategoryPromoModel.fromJson(JsonMap json) => CategoryPromoModel(
    id: json['id'] as String,
    category: json['category'] as String,
    title: json['title'] as String,
    imageUrl: json['imageUrl'] as String,
  );

  JsonMap toJson() => {
    'id': id,
    'category': category,
    'title': title,
    'imageUrl': imageUrl,
  };

  CategoryPromo toEntity() => CategoryPromo(
    id: id,
    category: category,
    title: title,
    imageUrl: imageUrl,
  );
}
