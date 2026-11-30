import 'package:flutter/material.dart';

import '../../../domain/entities/home_feed.dart';
import '../common/app_network_image.dart';
import '../common/section_header.dart';

/// "Top Collection" section: stacked collection cards.
class TopCollections extends StatelessWidget {
  final List<TopCollection> collections;

  const TopCollections({super.key, required this.collections});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            title: 'Top Collection',
            titleSize: 23,
            actionSize: 13,
          ),

          const SizedBox(height: 18),

          if (collections.isEmpty)
            const Text('No collections available.')
          else
            Column(
              children: [
                for (int index = 0; index < collections.length; index++) ...[
                  _TopCollectionCard(
                    collection: collections[index],
                    index: index,
                  ),
                  if (index < collections.length - 1)
                    const SizedBox(height: 16),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _TopCollectionCard extends StatelessWidget {
  final TopCollection collection;
  final int index;

  const _TopCollectionCard({required this.collection, required this.index});

  @override
  Widget build(BuildContext context) {
    final isFirst = index == 0;

    return Material(
      color: const Color(0xFFF7F7F9),
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          // Collection navigation can be added later.
        },
        child: SizedBox(
          height: isFirst ? 144 : 212,
          width: double.infinity,
          child: Stack(
            children: [
              // Collection image.
              Positioned(
                right: 0,
                top: 0,
                bottom: 0,
                width: isFirst ? 125 : 135,
                child: AppNetworkImage(
                  collection.imageUrl,
                  alignment: Alignment.topCenter,
                  placeholderColor: const Color(0xFFE9E9ED),
                  iconSize: 24,
                ),
              ),

              // Text content.
              Positioned(
                left: 23,
                top: 0,
                bottom: 0,
                right: isFirst ? 125 : 120,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 1.5,
                          height: 13,
                          color: const Color(0xFF9299A8),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            collection.label,
                            softWrap: true,
                            style: const TextStyle(
                              fontSize: 12,
                              height: 1.4,
                              fontWeight: FontWeight.w300,
                              color: Color(0xFF858C9B),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      collection.title.replaceFirst(' & ', '\n& '),
                      style: TextStyle(
                        fontSize: isFirst ? 19 : 20,
                        height: 1.5,
                        fontWeight: isFirst ? FontWeight.w300 : FontWeight.w600,
                        color: const Color(0xFF373B49),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
