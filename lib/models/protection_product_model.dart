
import 'package:agri_flutter/models/product_detail_model.dart';

class ProtectionProduct {
  final String image;
  final String name;
  final String type;
  final String brand;
  final bool inStock;
  final double price;
  final List<String> availablePackages; // Ví dụ: ['10kg', '20kg', '50kg']
  final double? originalPrice;
  final String? discountPercentage;
  final String? videoUrl; // Placeholder for video
  final String safetyInfo;

  ProtectionProduct({
    required this.image,
    required this.name,
    required this.type,
    required this.brand,
    required this.inStock,
    required this.price,
    // Thêm vào constructor
    this.availablePackages = const [],
    this.originalPrice,
    this.discountPercentage,
    this.videoUrl,
    required this.safetyInfo,
  });

  ProductDetail toProductDetail() {
    return ProductDetail(
      image: image,
      title: name,
      subtitle: type,
      description: 'Sản phẩm bảo vệ mùa màng từ thương hiệu $brand.',
      price: price,
      originalPrice: originalPrice,
      discountText: discountPercentage != null ? 'GIẢM GIÁ $discountPercentage' : null,
      packageOptions: availablePackages,
      safetyInfo: safetyInfo,
      videoUrl: videoUrl,
    );
  }
}