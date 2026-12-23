import 'package:get/state_manager.dart';
import 'package:topicrevision/features/products/domain/entities/product.dart';
import 'package:topicrevision/features/products/domain/repositories/product_repository.dart';

class ProductController extends GetxController {
  final ProductRepository productRepository;
  ProductController(this.productRepository);
  final RxList<Product> products = <Product>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isRefreshing = false.obs;
  final RxString errorMessage = "".obs;
  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      errorMessage.value = "";
      final result = await productRepository.getProducts();
      products.assignAll(result);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshProducts() async {
    try {
      isRefreshing.value = true;
      errorMessage.value = "";
      final result = await productRepository.getProducts();
      products.assignAll(result);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
