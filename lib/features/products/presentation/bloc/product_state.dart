import 'package:equatable/equatable.dart';
import 'package:topicrevision/features/products/domain/entities/product.dart';

abstract class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object?> get props => [];
}

class ProductInitial extends ProductState {
  const ProductInitial();
}

class ProductLoading extends ProductState {
  const ProductLoading();
}

class ProductSuccess extends ProductState {
  final List<Product> products;
  const ProductSuccess({required this.products});

  @override
  List<Object?> get props => [products];
}

class ProductFailure extends ProductState {
  final String errorMessage;
  const ProductFailure({required this.errorMessage});

  @override
  List<Object?> get props => [errorMessage];
}
