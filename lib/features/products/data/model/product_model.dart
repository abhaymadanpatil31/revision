import 'package:topicrevision/features/products/domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.price,
    required super.thumbnail,
    required super.title,
  });
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"] as int,
      title: json["title"] as String,
      price: (json["price"] as num).toDouble(),
      thumbnail: json["thumbnail"] as String,
    );
  }
  Map<String, dynamic> toJson() {
    return {"id": id, "title": title, "price": price, "thumbnail": thumbnail};
  }
}
