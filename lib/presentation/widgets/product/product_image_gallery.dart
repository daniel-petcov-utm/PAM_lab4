import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubits/favorites_cubit.dart';
import '../../../domain/entities/product_details.dart';
import '../common/app_network_image.dart';
import 'circle_action_button.dart';

class ProductImageGallery extends StatefulWidget {
  final ProductDetails product;
  final VoidCallback onBack;

  const ProductImageGallery({
    super.key,
    required this.product,
    required this.onBack,
  });

  @override
  State<ProductImageGallery> createState() => _ProductImageGalleryState();
}

class _ProductImageGalleryState extends State<ProductImageGallery> {
  late final PageController _pageController;
  int _activeImageIndex = 0;

  List<String> get _images {
    final images = widget.product.galleryImageUrls;
    return images.isEmpty ? [widget.product.mainImageUrl] : images;
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    context.read<FavoritesCubit>().initialize(
      widget.product.id,
      widget.product.isFavorite,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.57,
      child: Stack(
        fit: StackFit.expand,
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _images.length,
            onPageChanged: (index) {
              setState(() => _activeImageIndex = index);
            },
            itemBuilder: (context, index) {
              return AppNetworkImage(
                _images[index],
                placeholderColor: const Color(0xFFF5F0ED),
                iconSize: 40,
              );
            },
          ),

          Positioned(
            left: 24,
            top: 24,
            child: CircleActionButton(
              icon: Icons.arrow_back_ios_new_rounded,
              onTap: widget.onBack,
            ),
          ),

          Positioned(
            right: 24,
            top: 24,
            child: BlocBuilder<FavoritesCubit, Set<String>>(
              builder: (context, favorites) {
                final isFavorite = favorites.contains(widget.product.id);
                return CircleActionButton(
                  icon: isFavorite ? Icons.favorite : Icons.favorite_border,
                  iconColor: isFavorite
                      ? const Color(0xFFFF696D)
                      : const Color(0xFF303030),
                  onTap: () =>
                      context.read<FavoritesCubit>().toggle(widget.product.id),
                );
              },
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 18,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_images.length, (index) {
                final isActive = index == _activeImageIndex;

                return Container(
                  width: 13,
                  height: 13,
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isActive ? Colors.white : const Color(0xFF555555),
                    border: isActive
                        ? Border.all(color: const Color(0xFF555555), width: 1.5)
                        : null,
                  ),
                  alignment: Alignment.center,
                  child: isActive
                      ? Container(
                          width: 5,
                          height: 5,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF555555),
                          ),
                        )
                      : null,
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
