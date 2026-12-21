import 'package:equatable/equatable.dart';
import 'package:topicrevision/features/products/domain/entities/product.dart';

class ProductState extends Equatable {
  final List<Product> products;
  final bool isLoading;
  final bool isRefreshing;
  final String? errorMessage;
  const ProductState({
    this.products = const [],
    this.isRefreshing = false,
    this.isLoading = false,
    this.errorMessage = "",
  });

  @override
  List<Object?> get props => [products, isLoading, isRefreshing, errorMessage];

  ProductState copyWith({
    List<Product>? products,
    bool? isLoading,
    bool? isRefreshing,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ProductState(
      products: products ?? this.products,
      isLoading: isLoading ?? this.isLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}
