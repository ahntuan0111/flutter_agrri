// controllers/protection_product_list_controller.dart

import 'package:get/get.dart';
import '../models/protection_product_model.dart';

class ProtectionProductListController extends GetxController {
  // --- STATE VARIABLES ---
  final RxList<ProtectionProduct> filteredProducts = <ProtectionProduct>[].obs;
  late final List<ProtectionProduct> _allProducts;

  // Filter options
  final List<String> types = ['Tất cả', 'Thuốc trừ sâu', 'Thuốc diệt cỏ', 'Thuốc diệt nấm'];
  final List<String> brands = ['Tất cả', 'AgriGuard', 'WeedAway', 'CropSafe'];
  final List<String> stockStatus = ['Tất cả', 'Có sẵn hàng'];

  // Selected filter values
  final RxString selectedType = 'Tất cả'.obs;
  final RxString selectedBrand = 'Tất cả'.obs;
  final RxString selectedStock = 'Tất cả'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
    filterProducts();
  }

  void _loadInitialData() {
    _allProducts = [
      ProtectionProduct(
        image: 'assets/images/product_agiguard.png',
        name: 'AgriGuard 500ml',
        type: 'Thuốc trừ sâu',
        brand: 'AgriGuard',
        inStock: true,
        price: 900000,
        originalPrice: 1200000,
        discountPercentage: '25%',
        availablePackages: ['250ml', '500ml', '1L'],
        safetyInfo:
        'Luôn mặc đồ bảo hộ khi sử dụng. Để xa tầm tay trẻ em và vật nuôi. Bảo quản nơi khô ráo, thoáng mát, tránh ánh nắng trực tiếp.',
        videoUrl: 'https://example.com/video.mp4',
      ),
      ProtectionProduct(
        image: 'assets/images/product_weedaway.png',
        name: 'WeedAway 1L',
        type: 'Thuốc diệt cỏ',
        brand: 'WeedAway',
        inStock: true,
        price: 150000,
        originalPrice: 200000,
        discountPercentage: '25%',
        availablePackages: ['500ml', '1L', '2L'],
        safetyInfo:
        'Tránh hít phải hơi thuốc. Không sử dụng gần nguồn nước uống. Bảo quản nơi thoáng mát.',
        videoUrl: 'https://example.com/weedaway.mp4',
      ),
      ProtectionProduct(
        image: 'assets/images/product_cropsafe.png',
        name: 'CropSafe 250g',
        type: 'Thuốc diệt nấm',
        brand: 'CropSafe',
        inStock: true,
        price: 80000,
        originalPrice: 100000,
        discountPercentage: '20%',
        availablePackages: ['250g', '500g', '1kg'],
        safetyInfo:
        'Không để thuốc tiếp xúc trực tiếp với da và mắt. Mang găng tay khi sử dụng.',
        videoUrl: 'https://example.com/cropsafe.mp4',
      ),
      ProtectionProduct(
        image: 'assets/images/product_bugban.png',
        name: 'BugBan 1L',
        type: 'Thuốc trừ sâu',
        brand: 'AgriGuard',
        inStock: true,
        price: 200000,
        originalPrice: 250000,
        discountPercentage: '20%',
        availablePackages: ['500ml', '1L', '2L'],
        safetyInfo:
        'Giữ thuốc tránh xa nguồn nước. Không sử dụng khi trời mưa hoặc gió mạnh.',
        videoUrl: 'https://example.com/bugban.mp4',
      ),
      ProtectionProduct(
        image: 'assets/images/product_agiguard.png',
        name: 'FieldGuard 1L',
        type: 'Thuốc trừ sâu',
        brand: 'AgriGuard',
        inStock: true,
        price: 100000,
        originalPrice: 130000,
        discountPercentage: '23%',
        availablePackages: ['500ml', '1L', '2L'],
        safetyInfo:
        'Sử dụng đúng liều lượng khuyến cáo. Không đổ thuốc thừa ra môi trường.',
        videoUrl: 'https://example.com/fieldguard.mp4',
      ),
      ProtectionProduct(
        image: 'assets/images/product_weedcontrol.png',
        name: 'WeedControl 500ml',
        type: 'Thuốc diệt cỏ',
        brand: 'WeedAway',
        inStock: true,
        price: 110000,
        originalPrice: 150000,
        discountPercentage: '27%',
        availablePackages: ['250ml', '500ml', '1L'],
        safetyInfo:
        'Không phun thuốc gần khu vực trồng cây ăn quả. Mang khẩu trang khi sử dụng.',
        videoUrl: 'https://example.com/weedcontrol.mp4',
      ),
      ProtectionProduct(
        image: 'assets/images/product_plantprotect.png',
        name: 'PlantProtect 500g',
        type: 'Thuốc diệt nấm',
        brand: 'CropSafe',
        inStock: true,
        price: 120000,
        originalPrice: 160000,
        discountPercentage: '25%',
        availablePackages: ['250g', '500g', '1kg'],
        safetyInfo:
        'Bảo quản nơi khô ráo, thoáng mát. Không sử dụng cho cây trồng non dưới 2 tuần tuổi.',
        videoUrl: 'https://example.com/plantprotect.mp4',
      ),
      ProtectionProduct(
        image: 'assets/images/product_insectaway.png',
        name: 'InsectAway 500ml',
        type: 'Thuốc trừ sâu',
        brand: 'AgriGuard',
        inStock: true,
        price: 90000,
        originalPrice: 120000,
        discountPercentage: '25%',
        availablePackages: ['250ml', '500ml', '1L'],
        safetyInfo:
        'Giữ thuốc tránh xa nguồn thực phẩm và vật nuôi. Đeo kính bảo hộ khi pha thuốc.',
        videoUrl: 'https://example.com/insectaway.mp4',
      ),
    ];

  }

  void filterProducts() {
    List<ProtectionProduct> results = _allProducts;
    if (selectedType.value != 'Tất cả') {
      results = results.where((p) => p.type == selectedType.value).toList();
    }
    if (selectedBrand.value != 'Tất cả') {
      results = results.where((p) => p.brand == selectedBrand.value).toList();
    }
    if (selectedStock.value == 'Có sẵn hàng') {
      results = results.where((p) => p.inStock).toList();
    }
    filteredProducts.assignAll(results);
  }

  // Methods to update filters
  void updateType(String? newType) {
    selectedType.value = newType ?? 'Tất cả';
    filterProducts();
  }

  void updateBrand(String? newBrand) {
    selectedBrand.value = newBrand ?? 'Tất cả';
    filterProducts();
  }

  void updateStock(String? newStock) {
    selectedStock.value = newStock ?? 'Tất cả';
    filterProducts();
  }
}