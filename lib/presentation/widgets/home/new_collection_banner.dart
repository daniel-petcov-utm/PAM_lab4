import 'package:flutter/material.dart';

import '../../../domain/entities/home_feed.dart';
import '../common/app_network_image.dart';

/// "NEW COLLECTION" banner with text on the left and image on the right.
class NewCollectionBanner extends StatelessWidget {
  final NewCollection collection;

  const NewCollectionBanner({super.key, required this.collection});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(2),
      child: Container(
        height: 205,
        color: const Color(0xFFF7F7F9),
        child: Row(
          children: [
            // Collection label and title.
            Expanded(
              flex: 11,
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 24,
                  top: 20,
                  bottom: 20,
                  right: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 1.5,
                          height: 15,
                          color: const Color(0xFF9299A8),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            collection.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              letterSpacing: 0.3,
                              fontWeight: FontWeight.w300,
                              color: Color(0xFF858C9B),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Text(
                      collection.title.replaceFirst(' & ', '\n& '),
                      style: const TextStyle(
                        fontSize: 21,
                        height: 1.5,
                        letterSpacing: 0.8,
                        fontWeight: FontWeight.w300,
                        color: Color(0xFF373B49),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Collection image.
            Expanded(
              flex: 9,
              child: SizedBox.expand(
                child: AppNetworkImage(
                  collection.imageUrl,
                  placeholderColor: const Color(0xFFE9E9ED),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
