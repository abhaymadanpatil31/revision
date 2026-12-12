import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();
  @override
  List<Object?> get props => [];
}

class ProductFetchRequested extends ProductEvent {
  const ProductFetchRequested();
}

class ProductRefreshRequested extends ProductEvent {
  const ProductRefreshRequested();
}

class ProductRetryRequested extends ProductEvent {
  const ProductRetryRequested();
}
