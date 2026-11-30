import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../domain/entities/home_feed.dart';

/// Row of round category icons. The initial selection comes from the API;
/// tapping a category changes it locally.
class CategorySelector extends StatefulWidget {
  final List<ProductCategory> categories;

  const CategorySelector({super.key, required this.categories});

  @override
  State<CategorySelector> createState() => _CategorySelectorState();
}

class _CategorySelectorState extends State<CategorySelector> {
  String? _selectedCategoryId;

  @override
  Widget build(BuildContext context) {
    final categories = widget.categories;

    if (categories.isEmpty) {
      return const SizedBox.shrink();
    }

    // Initialize selection from the API data.
    final selectedId =
        _selectedCategoryId ??
        categories
            .where((category) => category.selected)
            .map((category) => category.id)
            .firstOrNull ??
        categories.first.id;

    return SizedBox(
      height: 100,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: categories.map((category) {
          final isSelected = category.id == selectedId;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedCategoryId = category.id;
                });
              },
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 50,
                    height: 50,
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: isSelected
                          ? Border.all(
                              color: const Color(0xFF3D2D29),
                              width: 1.5,
                            )
                          : null,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected
                            ? const Color(0xFF3D2D29)
                            : const Color(0xFFF2F2F2),
                      ),
                      alignment: Alignment.center,
                      child: SvgPicture.network(
                        category.iconUrl,
                        width: 20,
                        height: 20,
                        colorFilter: isSelected
                            ? const ColorFilter.mode(
                                Colors.white,
                                BlendMode.srcIn,
                              )
                            : null,
                        placeholderBuilder: (context) => const SizedBox(
                          width: 25,
                          height: 25,
                          child: CircularProgressIndicator(strokeWidth: 1.5),
                        ),
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.category_outlined,
                              size: 20,
                              color: Color(0xFF9B9B9B),
                            ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    category.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected
                          ? FontWeight.w500
                          : FontWeight.w400,
                      color: isSelected
                          ? const Color(0xFF3D2D29)
                          : const Color(0xFF9B9B9B),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
