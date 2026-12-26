import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:topicrevision/features/movies/presentation/controllers/product_controller.dart';

class GetxProductPage extends GetView<ProductController> {
  const GetxProductPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Getx Products")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return CircularProgressIndicator();
        }
        if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }
        return RefreshIndicator(
          onRefresh: () async {
            await controller.refreshProducts();
          },
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 10,
            ),
            itemCount: controller.products.length,
            itemBuilder: (context, index) {
              final product = controller.products[index];

              return Card(
                child: Column(
                  children: [
                    Expanded(
                      child: Image.network(
                        product.thumbnail,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.broken_image);
                        },
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: Text(product.title, maxLines: 2),
                    ),
                    Text('\$${product.price}'),
                  ],
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
