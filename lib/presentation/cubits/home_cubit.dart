import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/result.dart';
import '../../domain/entities/home_feed.dart';
import '../../domain/usecases/get_home_feed.dart';

sealed class HomeState {
  const HomeState();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final HomeFeed feed;

  /// Set when a pull-to-refresh failed while older data is still shown.
  final String? refreshError;

  const HomeLoaded(this.feed, {this.refreshError});
}

class HomeEmpty extends HomeState {
  const HomeEmpty();
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);
}

/// Presentation logic of the home screen.
///
/// UI → [load]/[refresh] → [GetHomeFeed] use case → repository → API,
/// then emits a new [HomeState] that the UI rebuilds from.
class HomeCubit extends Cubit<HomeState> {
  final GetHomeFeed _getHomeFeed;

  HomeCubit(this._getHomeFeed) : super(const HomeLoading());

  /// First load (or "Try again"): shows the full-screen loader.
  Future<void> load() async {
    emit(const HomeLoading());
    final result = await _getHomeFeed();
    if (isClosed) return;

    switch (result) {
      case Ok(value: final feed):
        emit(feed.hasProducts ? HomeLoaded(feed) : const HomeEmpty());
      case Err(:final failure):
        emit(HomeError(failure.message));
    }
  }

  /// Pull-to-refresh: keeps the current content visible while loading.
  Future<void> refresh() async {
    final current = state;
    if (current is! HomeLoaded) return load();

    final result = await _getHomeFeed();
    if (isClosed) return;

    switch (result) {
      case Ok(value: final feed):
        emit(feed.hasProducts ? HomeLoaded(feed) : const HomeEmpty());
      case Err(:final failure):
        emit(HomeLoaded(current.feed, refreshError: failure.message));
    }
  }
}
