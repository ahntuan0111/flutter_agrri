
import 'package:agri_flutter/models/product_detail_model.dart';

class Seed {
  final String image;
  final String title;
  final String description;
  final String price;
  final bool isSponsored;
  final String? originalPrice;
  final String? safetyInfo;
  final String? availability;

  Seed({
    required this.image,
    required this.title,
    required this.description,
    required this.price,
    this.isSponsored = false,
    this.originalPrice,
    this.safetyInfo,
    this.availability,
  });

  ProductDetail toProductDetail() {
    // Chuyển đổi giá từ String sang double
    final double currentPrice = double.tryParse(price.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0.0;
    final double? oldPrice = originalPrice != null
        ? double.tryParse(originalPrice!.replaceAll(RegExp(r'[^0-9]'), ''))
        : null;

    return ProductDetail(
      image: image,
      title: title,
      subtitle: 'Hạt giống', // Loại sản phẩm
      description: description,
      price: currentPrice,
      originalPrice: oldPrice,
      safetyInfo: safetyInfo ?? 'Không có thông tin.',
      availabilityInfo: availability,
    );
  }

}