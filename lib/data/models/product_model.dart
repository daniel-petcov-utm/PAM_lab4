import '../../domain/entities/product.dart';
import 'json_utils.dart';

/// JSON representation of a product summary
/// (`featureProducts`, `recommended`, `similarProducts` items).
class ProductModel {
  final String id;
  final String name;
  final double price;
  final String currency;
  final String imageUrl;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.imageUrl,
  });

  factory ProductModel.fromJson(JsonMap json) => ProductModel(
    id: json['id'] as String,
    name: json['name'] as String,
    price: parseDouble(json['price']),
    currency: json['currency'] as String? ?? 'USD',
    imageUrl: json['imageUrl'] as String,
  );

  JsonMap toJson() => {
    'id': id,
    'name': name,
    'price': price,
    'currency': currency,
    'imageUrl': imageUrl,
  };

  Product toEntity() => Product(
    id: id,
    name: name,
    price: price,
    currency: currency,
    imageUrl: imageUrl,
  );
}
