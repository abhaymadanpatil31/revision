import 'package:topicrevision/features/products/data/datasources/product_remote_data_source.dart';
import 'package:topicrevision/features/products/domain/repositories/product_repository.dart';

import '../../domain/entities/product.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource productRemoteDataSource;
  ProductRepositoryImpl(this.productRemoteDataSource);
  @override
  Future<List<Product>> getProducts() async {
    return await productRemoteDataSource.fetchProducts();
  }
}
