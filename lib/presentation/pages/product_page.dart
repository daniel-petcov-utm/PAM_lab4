import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product_details.dart';
import '../../domain/usecases/get_product_details.dart';
import '../cubits/product_cubit.dart';
import '../widgets/common/error_view.dart';
import '../widgets/common/loading_view.dart';
import '../widgets/product/add_to_cart_button.dart';
import '../widgets/product/product_description.dart';
import '../widgets/product/product_image_gallery.dart';
import '../widgets/product/product_info_panel.dart';
import '../widgets/product/product_reviews.dart';
import '../widgets/product/similar_products.dart';

class ProductPage extends StatelessWidget {
  final String productId;

  const ProductPage({super.key, required this.productId});

  /// Navigates to the details screen of [productId].
  static Future<void> open(BuildContext context, String productId) {
    return Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ProductPage(productId: productId)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // The use case is provided once in main.dart (dependency injection).
      create: (context) =>
          ProductCubit(context.read<GetProductDetails>())..load(productId),
      child: _ProductView(productId: productId),
    );
  }
}

class _ProductView extends StatelessWidget {
  final String productId;

  const _ProductView({required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) => switch (state) {
        ProductLoading() => const Scaffold(
          body: LoadingView(message: 'Loading product...'),
        ),
        ProductError(:final message) => Scaffold(
          appBar: AppBar(backgroundColor: Colors.white),
          body: ErrorView(
            message: message,
            onAction: () => context.read<ProductCubit>().load(productId),
          ),
        ),
        ProductNotFound() => Scaffold(
          appBar: AppBar(backgroundColor: Colors.white),
          body: ErrorView(
            message:
                'This product is unavailable right now.\n'
                'Please check out our other products.',
            icon: Icons.remove_shopping_cart_outlined,
            actionLabel: 'Back to shop',
            actionIcon: Icons.arrow_back_rounded,
            onAction: () => Navigator.of(context).maybePop(),
          ),
        ),
        ProductLoaded(:final product) => _ProductContent(product: product),
      },
    );
  }
}

class _ProductContent extends StatelessWidget {
  final ProductDetails product;

  const _ProductContent({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFCFB),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.only(top: 12),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              boxShadow: [
                BoxShadow(
                  color: Color(0x18000000),
                  blurRadius: 16,
                  spreadRadius: 1,
                  offset: Offset(0, -4),
                ),
              ],
            ),
            child: Column(
              children: [
                ProductImageGallery(
                  product: product,
                  onBack: () => Navigator.of(context).maybePop(),
                ),

                ProductInfoPanel(product: product),

                ProductDescription(
                  description: product.description,
                  initiallyExpanded: product.descriptionExpanded,
                ),

                ProductReviews(product: product),

                SimilarProducts(products: product.similarProducts),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: AddToCartButton(
        label: product.addToCartLabel,
        enabled: product.canAddToCart,
      ),
    );
  }
}
