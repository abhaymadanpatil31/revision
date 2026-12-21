import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:topicrevision/features/products/domain/repositories/product_repository.dart';
import 'package:topicrevision/features/products/presentation/bloc/product_event.dart';
import 'package:topicrevision/features/products/presentation/bloc/product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository productRepository;

  ProductBloc(this.productRepository) : super(const ProductState()) {
    on<ProductFetchRequested>((event, emit) async {
      await _fetchProduct(emit, isRefresh: false);
    }, transformer: droppable());

    on<ProductRefreshRequested>((event, emit) async {
      await _fetchProduct(emit, isRefresh: true);
    }, transformer: droppable());
  }
  Future<void> _fetchProduct(
    Emitter<ProductState> emit, {
    required isRefresh,
  }) async {
    try {
      if (isRefresh) {
        emit(
          state.copyWith(
            isRefreshing: true,
            errorMessage: null,
            clearError: true,
          ),
        );
      } else {
        emit(
          state.copyWith(isLoading: true, errorMessage: null, clearError: true),
        );
      }
      final products = await productRepository.getProducts();
      emit(
        state.copyWith(
          products: products,
          isLoading: false,
          isRefreshing: false,
          clearError: true,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          isRefreshing: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
