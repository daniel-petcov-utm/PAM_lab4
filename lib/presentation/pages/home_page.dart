import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/home_feed.dart';
import '../cubits/home_cubit.dart';
import '../widgets/common/error_view.dart';
import '../widgets/common/loading_view.dart';
import '../widgets/home/category_promos.dart';
import '../widgets/home/category_selector.dart';
import '../widgets/home/featured_products.dart';
import '../widgets/home/hero_banner_slider.dart';
import '../widgets/home/home_header.dart';
import '../widgets/home/new_collection_banner.dart';
import '../widgets/home/recommended_products.dart';
import '../widgets/home/top_collections.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<HomeCubit, HomeState>(
          // Show a SnackBar when a pull-to-refresh fails.
          listenWhen: (previous, current) =>
              current is HomeLoaded && current.refreshError != null,
          listener: (context, state) {
            final message = (state as HomeLoaded).refreshError!;
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(message)));
          },
          builder: (context, state) => switch (state) {
            HomeLoading() => const LoadingView(message: 'Loading GemStore...'),
            HomeError(:final message) => ErrorView(
              message: message,
              onAction: () => context.read<HomeCubit>().load(),
            ),
            HomeEmpty() => ErrorView(
              message: 'No products available right now.',
              icon: Icons.inventory_2_outlined,
              onAction: () => context.read<HomeCubit>().load(),
            ),
            HomeLoaded(:final feed) => RefreshIndicator(
              color: const Color(0xFF333333),
              onRefresh: () => context.read<HomeCubit>().refresh(),
              child: _HomeContent(feed: feed),
            ),
          },
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  final HomeFeed feed;

  const _HomeContent({required this.feed});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // Always scrollable so pull-to-refresh works on short screens too.
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HomeHeader(storeName: feed.storeName),
          const SizedBox(height: 16),
          CategorySelector(categories: feed.categories),
          const SizedBox(height: 8),
          HeroBannerSlider(banner: feed.heroBanner),
          const SizedBox(height: 32),
          FeaturedProducts(products: feed.featureProducts),
          const SizedBox(height: 28),
          NewCollectionBanner(collection: feed.newCollection),
          const SizedBox(height: 28),
          RecommendedProducts(products: feed.recommended),
          const SizedBox(height: 28),
          TopCollections(collections: feed.topCollections),
          const SizedBox(height: 16),
          CategoryPromos(promos: feed.categoryPromos),
        ],
      ),
    );
  }
}
