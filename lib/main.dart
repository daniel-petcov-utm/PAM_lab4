import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import 'core/constants/api_constants.dart';
import 'core/network/api_client.dart';
import 'data/datasources/feed_remote_data_source.dart';
import 'data/repositories/feed_repository_impl.dart';
import 'domain/repositories/feed_repository.dart';
import 'domain/usecases/get_home_feed.dart';
import 'domain/usecases/get_product_details.dart';
import 'presentation/cubits/favorites_cubit.dart';
import 'presentation/cubits/home_cubit.dart';
import 'presentation/pages/home_page.dart';

void main() {
  // Composition root: build every layer once, from the bottom up.
  //   ApiClient (HTTP) → RemoteDataSource → Repository → Use cases → Cubits
  final apiClient = ApiClient(
    client: http.Client(),
    baseUrl: ApiConstants.baseUrl,
    timeout: ApiConstants.requestTimeout,
  );
  final FeedRepository repository = FeedRepositoryImpl(
    FeedRemoteDataSourceImpl(apiClient),
  );

  runApp(
    MyApp(
      getHomeFeed: GetHomeFeed(repository),
      getProductDetails: GetProductDetails(repository),
    ),
  );
}

class MyApp extends StatelessWidget {
  final GetHomeFeed getHomeFeed;
  final GetProductDetails getProductDetails;

  const MyApp({
    super.key,
    required this.getHomeFeed,
    required this.getProductDetails,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      // Use cases are available to every screen via context.read<...>().
      providers: [
        RepositoryProvider.value(value: getHomeFeed),
        RepositoryProvider.value(value: getProductDetails),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => FavoritesCubit()),
          BlocProvider(create: (_) => HomeCubit(getHomeFeed)..load()),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'GemStore',
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: Colors.white,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF34343B),
            ),
          ),
          home: const HomePage(),
        ),
      ),
    );
  }
}
