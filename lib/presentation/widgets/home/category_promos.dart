import 'package:flutter/material.dart';

import '../../../domain/entities/home_feed.dart';
import '../common/app_network_image.dart';

/// Two small promo cards (T-Shirts, Dresses...) at the bottom of home.
class CategoryPromos extends StatelessWidget {
  final List<CategoryPromo> promos;

  const CategoryPromos({super.key, required this.promos});

  @override
  Widget build(BuildContext context) {
    if (promos.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        height: 168,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (int index = 0; index < promos.length; index++) ...[
              if (index > 0) const SizedBox(width: 10),
              Expanded(
                child: _CategoryPromoCard(
                  promo: promos[index],
                  imageOnLeft: index.isEven,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CategoryPromoCard extends StatelessWidget {
  final CategoryPromo promo;
  final bool imageOnLeft;

  const _CategoryPromoCard({required this.promo, required this.imageOnLeft});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Material(
        color: const Color(0xFFF7F7F9),
        child: InkWell(
          onTap: () {
            // Category navigation can be added later.
          },
          child: LayoutBuilder(
            builder: (context, constraints) {
              final imageWidth = constraints.maxWidth * 0.42;

              final image = SizedBox(
                width: imageWidth,
                height: constraints.maxHeight,
                child: AppNetworkImage(
                  promo.imageUrl,
                  placeholderColor: const Color(0xFFE9E9ED),
                  iconSize: 24,
                ),
              );

              final text = Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        promo.category,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.3,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF737887),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        promo.title,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.35,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF30313A),
                        ),
                      ),
                    ],
                  ),
                ),
              );

              return Row(
                textDirection: imageOnLeft
                    ? TextDirection.ltr
                    : TextDirection.rtl,
                children: [
                  imageOnLeft ? image : text,
                  imageOnLeft ? text : image,
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
