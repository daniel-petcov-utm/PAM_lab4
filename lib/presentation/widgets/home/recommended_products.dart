import 'package:flutter/material.dart';

import '../../../domain/entities/product.dart';
import '../../pages/product_page.dart';
import '../common/app_network_image.dart';
import '../common/price_text.dart';
import '../common/section_header.dart';

/// "Recommended" section: horizontal list of compact product cards.
class RecommendedProducts extends StatelessWidget {
  final List<Product> products;

  const RecommendedProducts({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Recommended'),

          const SizedBox(height: 22),

          if (products.isEmpty)
            const SizedBox(
              height: 88,
              child: Center(child: Text('No recommended products available.')),
            )
          else
            SizedBox(
              height: 88,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: products.length,
                separatorBuilder: (context, index) => const SizedBox(width: 18),
                itemBuilder: (context, index) =>
                    _RecommendedProductCard(product: products[index]),
              ),
            ),
        ],
      ),
    );
  }
}

class _RecommendedProductCard extends StatelessWidget {
  final Product product;

  const _RecommendedProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 278,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        child: InkWell(
          borderRadius: BorderRadius.circular(13),
          onTap: () => ProductPage.open(context, product.id),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13),
              border: Border.all(color: const Color(0xFFF1F1F1), width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 13,
                  offset: const Offset(0, 4),
                  spreadRadius: 0,
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: Row(
              children: [
                // Product thumbnail.
                SizedBox(
                  width: 86,
                  height: 88,
                  child: AppNetworkImage(product.imageUrl, iconSize: 24),
                ),

                // Product information.
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          product.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF222222),
                          ),
                        ),
                        const SizedBox(height: 8),
                        PriceText(
                          price: product.price,
                          currency: product.currency,
                          style: const TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF222222),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
