import 'package:dio/dio.dart';

import '../model/product_model.dart';

class ProductRemoteDataSource {
  final Dio dio;
  ProductRemoteDataSource(this.dio);
  Future<List<ProductModel>> fetchProducts() async {
    final response = await dio.get("https://dummyjson.com/products");
    final List<dynamic> products = response.data["products"];
    return products.map((item) {
      return ProductModel.fromJson(item as Map<String, dynamic>);
    }).toList();
  }
}
