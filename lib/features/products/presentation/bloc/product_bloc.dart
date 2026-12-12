import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:topicrevision/features/products/domain/repositories/product_repository.dart';
import 'package:topicrevision/features/products/presentation/bloc/product_event.dart';
import 'package:topicrevision/features/products/presentation/bloc/product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository productRepository;

  ProductBloc(this.productRepository) : super(const ProductInitial()) {
    on<ProductFetchRequested>((event, emit) async {
      await _fetchProduct(emit);
    }, transformer: droppable());

    on<ProductRefreshRequested>((event, emit) async {
      await _fetchProduct(emit);
    }, transformer: droppable());
  }
  Future<void> _fetchProduct(Emitter<ProductState> emit) async {
    try {
      emit(ProductLoading());
      final products = await productRepository.getProducts();
      emit(ProductSuccess(products: products));
    } catch (e) {
      emit(ProductFailure(errorMessage: e.toString()));
    }
  }
}
