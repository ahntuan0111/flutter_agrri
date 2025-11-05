import 'product_detail_model.dart';

class OrganicProduct {
  final String image;
  final String name;
  final double price;
  final String type;
  final String brand;
  final bool inStock;
  final List<String> availablePackages;

  OrganicProduct({
    required this.image,
    required this.name,
    required this.price,
    required this.type,
    required this.brand,
    required this.inStock,
    this.availablePackages = const [],
  });

  // Phương thức chuyển đổi sang model chung
  ProductDetail toProductDetail() {
    return ProductDetail(
      image: image,
      title: name,
      subtitle: type,
      description: 'Sản phẩm dinh dưỡng cây trồng chất lượng cao, phù hợp nhiều loại đất.',
      price: price,
      safetyInfo: 'Luôn đọc kỹ hướng dẫn sử dụng trên bao bì. Bảo quản nơi khô ráo, thoáng mát và xa tầm tay trẻ em.',
      availabilityInfo: 'Thương hiệu: $brand. ${inStock ? "Còn hàng." : "Hết hàng."}',
      packageOptions: availablePackages,
    );
  }
}