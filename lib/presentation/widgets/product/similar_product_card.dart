import 'package:flutter/material.dart';

import '../../../domain/entities/product.dart';
import '../common/app_network_image.dart';
import '../common/price_text.dart';

class SimilarProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const SimilarProductCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 122,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: SizedBox(
                width: 122,
                height: 167,
                child: AppNetworkImage(product.imageUrl, iconSize: 24),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Color(0xFF292929),
              ),
            ),
            const SizedBox(height: 5),
            PriceText(
              price: product.price,
              currency: product.currency,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF222222),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
