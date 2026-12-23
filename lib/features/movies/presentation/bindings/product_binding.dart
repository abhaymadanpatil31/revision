import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:topicrevision/features/products/data/datasources/product_remote_data_source.dart';
import 'package:topicrevision/features/products/data/repositories/product_repository_impl.dart';
import 'package:topicrevision/features/products/domain/repositories/product_repository.dart';

import '../controllers/product_controller.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Dio>(() => Dio());

    Get.lazyPut<ProductRemoteDataSource>(
      () => ProductRemoteDataSource(Get.find<Dio>()),
    );

    Get.lazyPut<ProductRepository>(
      () => ProductRepositoryImpl(Get.find<ProductRemoteDataSource>()),
    );

    Get.lazyPut<ProductController>(
      () => ProductController(Get.find<ProductRepository>()),
    );
  }
}
