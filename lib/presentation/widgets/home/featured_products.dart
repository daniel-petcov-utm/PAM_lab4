import 'package:flutter/material.dart';

import '../../../domain/entities/product.dart';
import '../../pages/product_page.dart';
import '../common/app_network_image.dart';
import '../common/price_text.dart';
import '../common/section_header.dart';

/// "Feature Products" section: horizontal list of large product cards.
class FeaturedProducts extends StatelessWidget {
  final List<Product> products;

  const FeaturedProducts({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Feature Products'),

          const SizedBox(height: 20),

          if (products.isEmpty)
            const SizedBox(
              height: 100,
              child: Center(child: Text('No featured products available.')),
            )
          else
            SizedBox(
              height: 310,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: products.length,
                padding: EdgeInsets.zero,
                separatorBuilder: (context, index) => const SizedBox(width: 24),
                itemBuilder: (context, index) =>
                    _ProductCard(product: products[index]),
              ),
            ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Product product;

  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 165,
      child: InkWell(
        onTap: () => ProductPage.open(context, product.id),
        borderRadius: BorderRadius.circular(13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product image.
            ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: SizedBox(
                width: 165,
                height: 225,
                child: AppNetworkImage(product.imageUrl),
              ),
            ),

            const SizedBox(height: 17),

            // Product name.
            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Color(0xFF222222),
              ),
            ),

            const SizedBox(height: 7),

            // Product price.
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
    );
  }
}
