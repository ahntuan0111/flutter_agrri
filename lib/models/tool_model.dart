
import 'package:agri_flutter/models/product_detail_model.dart';

class Tool {
  final String image;
  final String name;
  final String brand;
  final bool inStock;
  final double price;
  final String type;
  final String description;
  final double? originalPrice;
  final String safetyInfo;
  final List<String> availableWeights;

  Tool({
    required this.image,
    required this.name,
    required this.brand,
    required this.inStock,
    required this.price,
    required this.type,
    // Thêm vào constructor
    required this.description,
    this.originalPrice,
    required this.safetyInfo,
    this.availableWeights = const [],
  });

  ProductDetail toProductDetail() {
    return ProductDetail(
      image: image,
      title: name,
      subtitle: type,
      description: description,
      price: price,
      originalPrice: originalPrice,
      packageOptions: availableWeights,
      safetyInfo: safetyInfo,
      availabilityInfo: 'Thương hiệu: $brand',
    );
  }
}