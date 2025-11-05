// controllers/organic_product_list_controller.dart
import 'package:get/get.dart';
import '../models/organic_product_model.dart';

class OrganicProductListController extends GetxController {
  final RxList<OrganicProduct> filteredProducts = <OrganicProduct>[].obs;
  late final List<OrganicProduct> _allProducts;

  // Filter options
  final List<String> types = ['Tất cả', 'Phân đạm', 'Phân lân', 'Phân Kali', 'Phân NPK', 'Phân hữu cơ', 'Phân dạng lỏng'];
  final List<String> brands = ['Tất cả', 'Thương hiệu A', 'Thương hiệu B'];
  final List<String> stockStatus = ['Tất cả', 'Có sẵn hàng', 'Oder'];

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
      OrganicProduct(
        image: 'assets/images/organic_dam.png',
        name: 'Phân đạm',
        price: 120,
        type: 'Phân đạm',
        brand: 'Thương hiệu A',
        inStock: true,
        availablePackages: ['25 kg', '50 kg', '100 kg', '200 kg'],
      ),
      OrganicProduct(
        image: 'assets/images/organic_photpho.png',
        name: 'Phân bón phốt pho',
        price: 80,
        type: 'Phân lân',
        brand: 'Thương hiệu A',
        inStock: true,
        availablePackages: ['25 kg', '50 kg', '100 kg', '200 kg'],
      ),
      OrganicProduct(
        image: 'assets/images/organic_kali.png',
        name: 'Phân bón Kali',
        price: 50,
        type: 'Phân Kali',
        brand: 'Thương hiệu B',
        inStock: true,
        availablePackages: ['25 kg', '50 kg', '100 kg', '200 kg'],
      ),
      OrganicProduct(
        image: 'assets/images/organic_npk.png',
        name: 'Phân bón NPK',
        price: 150,
        type: 'Phân NPK',
        brand: 'Thương hiệu A',
        inStock: true,
        availablePackages: ['25 kg', '50 kg', '100 kg', '200 kg'],
      ),
      OrganicProduct(
        image: 'assets/images/organic_huuco.png',
        name: 'Phân bón hữu cơ',
        price: 90,
        type: 'Phân hữu cơ',
        brand: 'Thương hiệu B',
        inStock: true,
        availablePackages: ['25 kg', '50 kg', '100 kg', '200 kg'],
      ),
      OrganicProduct(
        image: 'assets/images/organic_long.png',
        name: 'Phân bón dạng lỏng',
        price: 60,
        type: 'Phân dạng lỏng',
        brand: 'Thương hiệu B',
        inStock: true,
        availablePackages: ['10 lít', '50 lít', '100 lít', '200 lít'],
      ),
    ];
  }

  void filterProducts() {
    List<OrganicProduct> results = _allProducts;
    if (selectedType.value != 'Tất cả') results = results.where((p) => p.type == selectedType.value).toList();
    if (selectedBrand.value != 'Tất cả') results = results.where((p) => p.brand == selectedBrand.value).toList();
    if (selectedStock.value == 'Có sẵn hàng') results = results.where((p) => p.inStock).toList();
    filteredProducts.assignAll(results);
  }

  void updateFilter(String value, RxString filterState) {
    filterState.value = value;
    filterProducts();
  }
}