import '../../domain/entities/product_details.dart';
import 'json_utils.dart';
import 'product_model.dart';

/// JSON representation of the `product` object returned by
/// `GET /feed/details`.
class ProductDetailsModel {
  final String id;
  final String name;
  final double price;
  final String currency;
  final String mainImageUrl;
  final List<String> galleryImageUrls;
  final double rating;
  final int ratingCount;
  final int reviewCount;
  final String description;
  final bool descriptionExpanded;
  final List<ProductColorModel> availableColors;
  final String selectedColor;
  final List<String> availableSizes;
  final String selectedSize;
  final Map<String, bool> sizeAvailability;
  final List<RatingBreakdownItemModel> ratingBreakdown;
  final List<ProductReviewModel> reviews;
  final List<ProductModel> similarProducts;
  final ProductActionsModel actions;

  const ProductDetailsModel({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.mainImageUrl,
    required this.galleryImageUrls,
    required this.rating,
    required this.ratingCount,
    required this.reviewCount,
    required this.description,
    required this.descriptionExpanded,
    required this.availableColors,
    required this.selectedColor,
    required this.availableSizes,
    required this.selectedSize,
    required this.sizeAvailability,
    required this.ratingBreakdown,
    required this.reviews,
    required this.similarProducts,
    required this.actions,
  });

  factory ProductDetailsModel.fromJson(JsonMap json) {
    final mainImageUrl = json['mainImageUrl'] as String;
    final availability = json['sizeAvailability'] as JsonMap? ?? const {};

    return ProductDetailsModel(
      id: json['id'] as String,
      name: json['name'] as String,
      price: parseDouble(json['price']),
      currency: json['currency'] as String? ?? 'USD',
      mainImageUrl: mainImageUrl,
      galleryImageUrls:
          (json['galleryImageUrls'] as List<dynamic>?)?.cast<String>() ??
          [mainImageUrl],
      rating: parseDouble(json['rating']),
      ratingCount: json['ratingCount'] as int? ?? 0,
      reviewCount: json['reviewCount'] as int? ?? 0,
      description:
          json['description'] as String? ?? 'A GemStore collection item.',
      descriptionExpanded: json['descriptionExpanded'] as bool? ?? false,
      availableColors: parseList(
        json,
        'availableColors',
        ProductColorModel.fromJson,
      ),
      selectedColor: json['selectedColor'] as String? ?? '',
      availableSizes: (json['availableSizes'] as List<dynamic>? ?? const [])
          .cast<String>(),
      selectedSize: json['selectedSize'] as String? ?? '',
      sizeAvailability: availability.map(
        (size, available) => MapEntry(size, available as bool),
      ),
      ratingBreakdown: parseList(
        json,
        'ratingBreakdown',
        RatingBreakdownItemModel.fromJson,
      ),
      reviews: parseList(json, 'reviews', ProductReviewModel.fromJson),
      similarProducts: parseList(
        json,
        'similarProducts',
        ProductModel.fromJson,
      ),
      actions: ProductActionsModel.fromJson(
        json['actions'] as JsonMap? ?? const {},
      ),
    );
  }

  JsonMap toJson() => {
    'id': id,
    'name': name,
    'price': price,
    'currency': currency,
    'mainImageUrl': mainImageUrl,
    'galleryImageUrls': galleryImageUrls,
    'rating': rating,
    'ratingCount': ratingCount,
    'reviewCount': reviewCount,
    'description': description,
    'descriptionExpanded': descriptionExpanded,
    'availableColors': availableColors.map((item) => item.toJson()).toList(),
    'selectedColor': selectedColor,
    'availableSizes': availableSizes,
    'selectedSize': selectedSize,
    'sizeAvailability': sizeAvailability,
    'ratingBreakdown': ratingBreakdown.map((item) => item.toJson()).toList(),
    'reviews': reviews.map((item) => item.toJson()).toList(),
    'similarProducts': similarProducts.map((item) => item.toJson()).toList(),
    'actions': actions.toJson(),
  };

  ProductDetails toEntity() => ProductDetails(
    id: id,
    name: name,
    price: price,
    currency: currency,
    mainImageUrl: mainImageUrl,
    galleryImageUrls: galleryImageUrls,
    rating: rating,
    ratingCount: ratingCount,
    reviewCount: reviewCount,
    description: description,
    descriptionExpanded: descriptionExpanded,
    availableColors: availableColors.map((item) => item.toEntity()).toList(),
    selectedColor: selectedColor,
    availableSizes: availableSizes,
    selectedSize: selectedSize,
    sizeAvailability: sizeAvailability,
    ratingBreakdown: ratingBreakdown.map((item) => item.toEntity()).toList(),
    reviews: reviews.map((item) => item.toEntity()).toList(),
    similarProducts: similarProducts.map((item) => item.toEntity()).toList(),
    isFavorite: actions.isFavorite,
    canAddToCart: actions.canAddToCart,
    addToCartLabel: actions.addToCartLabel,
  );
}

class ProductColorModel {
  final String id;
  final String name;
  final String value;

  const ProductColorModel({
    required this.id,
    required this.name,
    required this.value,
  });

  factory ProductColorModel.fromJson(JsonMap json) => ProductColorModel(
    id: json['id'] as String,
    name: json['name'] as String,
    value: json['value'] as String,
  );

  JsonMap toJson() => {'id': id, 'name': name, 'value': value};

  ProductColor toEntity() => ProductColor(id: id, name: name, value: value);
}

class RatingBreakdownItemModel {
  final int stars;
  final int percentage;

  const RatingBreakdownItemModel({
    required this.stars,
    required this.percentage,
  });

  factory RatingBreakdownItemModel.fromJson(JsonMap json) =>
      RatingBreakdownItemModel(
        stars: json['stars'] as int,
        percentage: json['percentage'] as int,
      );

  JsonMap toJson() => {'stars': stars, 'percentage': percentage};

  RatingBreakdownItem toEntity() =>
      RatingBreakdownItem(stars: stars, percentage: percentage);
}

class ProductReviewModel {
  final String id;
  final String author;
  final String avatarUrl;
  final double rating;
  final String createdAtLabel;
  final String text;

  const ProductReviewModel({
    required this.id,
    required this.author,
    required this.avatarUrl,
    required this.rating,
    required this.createdAtLabel,
    required this.text,
  });

  factory ProductReviewModel.fromJson(JsonMap json) => ProductReviewModel(
    id: json['id'] as String,
    author: json['author'] as String,
    avatarUrl: json['avatarUrl'] as String,
    rating: parseDouble(json['rating']),
    createdAtLabel: json['createdAtLabel'] as String? ?? '',
    text: json['text'] as String,
  );

  JsonMap toJson() => {
    'id': id,
    'author': author,
    'avatarUrl': avatarUrl,
    'rating': rating,
    'createdAtLabel': createdAtLabel,
    'text': text,
  };

  ProductReview toEntity() => ProductReview(
    id: id,
    author: author,
    avatarUrl: avatarUrl,
    rating: rating,
    createdAtLabel: createdAtLabel,
    text: text,
  );
}

/// The `actions` object: what the user can do with the product.
class ProductActionsModel {
  final bool isFavorite;
  final bool canAddToCart;
  final String addToCartLabel;

  const ProductActionsModel({
    required this.isFavorite,
    required this.canAddToCart,
    required this.addToCartLabel,
  });

  factory ProductActionsModel.fromJson(JsonMap json) => ProductActionsModel(
    isFavorite: json['isFavorite'] as bool? ?? false,
    canAddToCart: json['canAddToCart'] as bool? ?? true,
    addToCartLabel: json['addToCartLabel'] as String? ?? 'Add To Cart',
  );

  JsonMap toJson() => {
    'isFavorite': isFavorite,
    'canAddToCart': canAddToCart,
    'addToCartLabel': addToCartLabel,
  };
}
