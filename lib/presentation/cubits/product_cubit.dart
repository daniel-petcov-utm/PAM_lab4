import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/error/failures.dart';
import '../../core/result.dart';
import '../../domain/entities/product_details.dart';
import '../../domain/usecases/get_product_details.dart';

sealed class ProductState {
  const ProductState();
}

class ProductLoading extends ProductState {
  const ProductLoading();
}

class ProductLoaded extends ProductState {
  final ProductDetails product;

  const ProductLoaded(this.product);
}

class ProductNotFound extends ProductState {
  const ProductNotFound();
}

class ProductError extends ProductState {
  final String message;

  const ProductError(this.message);
}

/// Presentation logic of the product details screen.
class ProductCubit extends Cubit<ProductState> {
  final GetProductDetails _getProductDetails;

  ProductCubit(this._getProductDetails) : super(const ProductLoading());

  Future<void> load(String productId) async {
    emit(const ProductLoading());
    final result = await _getProductDetails(productId);
    if (isClosed) return;

    switch (result) {
      case Ok(value: final product):
        emit(ProductLoaded(product));
      case Err(failure: NotFoundFailure()):
        emit(const ProductNotFound());
      case Err(:final failure):
        emit(ProductError(failure.message));
    }
  }
}
