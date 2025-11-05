// controllers/tool_list_controller.dart

import 'package:get/get.dart';
import '../models/tool_model.dart';

class ToolListController extends GetxController {
  // --- STATE VARIABLES ---
  final RxList<Tool> filteredTools = <Tool>[].obs;
  late final List<Tool> _allTools;

  // Filter options
  final List<String> types = ['Tất cả', 'Cuốc', 'Cào', 'Kéo', 'Xẻng'];
  final List<String> brands = ['Tất cả', 'Brand X', 'Brand Y', 'Brand Z'];
  final List<String> stockStatus = ['Tất cả', 'Có sẵn hàng'];

  // Selected filter values
  final RxString selectedType = 'Tất cả'.obs;
  final RxString selectedBrand = 'Tất cả'.obs;
  final RxString selectedStock = 'Tất cả'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
    filterTools();
  }

  void _loadInitialData() {
    _allTools = [
      Tool(
        image: 'assets/images/tool_rake.png',
        name: 'Cào vườn',
        brand: 'Brand Y',
        inStock: true,
        price: 90000,
        type: 'Cào',
        description:
        'Là một dụng cụ nông nghiệp, thường được sử dụng để dọn dẹp và cải tạo khu vườn.',
        originalPrice: 120000,
        safetyInfo:
        'Cầm chắc tay cầm, sử dụng phần lưỡi cào để gom lá hoặc đất nhẹ nhàng, tránh dùng lực mạnh gây cong răng cào.',
        availableWeights: ['100g', '250g', '500g'],
      ),
      Tool(
        image: 'assets/images/tool_pruner.png',
        name: 'Kéo cắt tỉa',
        brand: 'Brand Z',
        inStock: true,
        price: 360000,
        type: 'Kéo',
        description:
        'Dụng cụ dùng để cắt tỉa cành cây, hoa hoặc lá thừa để giúp cây phát triển tốt hơn.',
        originalPrice: 420000,
        safetyInfo:
        'Không chạm vào lưỡi kéo, luôn khóa kéo khi không sử dụng để tránh tai nạn.',
        availableWeights: ['150g', '300g', '450g'],
      ),
      Tool(
        image: 'assets/images/tool_spade.png',
        name: 'Cái xẻng',
        brand: 'Brand X',
        inStock: true,
        price: 600000,
        type: 'Xẻng',
        description:
        'Dụng cụ dùng để đào, xúc hoặc chuyển đất trong nông nghiệp và làm vườn.',
        originalPrice: 750000,
        safetyInfo:
        'Giữ cán chắc khi xúc đất, tránh dùng quá sức để tránh gãy cán hoặc trượt tay.',
        availableWeights: ['500g', '1kg', '1.5kg'],
      ),
      Tool(
        image: 'assets/images/tool_trowel.png',
        name: 'Bay làm vườn',
        brand: 'Brand Y',
        inStock: true,
        price: 240000,
        type: 'Xẻng nhỏ',
        description:
        'Bay nhỏ được dùng để trồng hoa hoặc cây cảnh trong chậu, dễ dàng thao tác trong không gian hẹp.',
        originalPrice: 300000,
        safetyInfo:
        'Tránh dùng bay để đào vật cứng, có thể gây cong lưỡi hoặc gãy cán.',
        availableWeights: ['200g', '300g', '400g'],
      ),
      Tool(
        image: 'assets/images/tool_watering_can.png',
        name: 'Bình tưới nước',
        brand: 'Brand Z',
        inStock: true,
        price: 310000,
        type: 'Khác',
        description:
        'Bình tưới nước giúp phân bổ lượng nước đều cho cây trồng, phù hợp cho cả vườn và chậu cây trong nhà.',
        originalPrice: 350000,
        safetyInfo:
        'Không đổ nước quá đầy để tránh tràn, kiểm tra đầu vòi thường xuyên để nước ra đều.',
        availableWeights: ['1L', '2L', '5L'],
      ),
    ];
  }

  void filterTools() {
    List<Tool> results = _allTools;

    if (selectedType.value != 'Tất cả') {
      results = results.where((tool) => tool.type == selectedType.value).toList();
    }
    if (selectedBrand.value != 'Tất cả') {
      results = results.where((tool) => tool.brand == selectedBrand.value).toList();
    }
    if (selectedStock.value == 'Có sẵn hàng') {
      results = results.where((tool) => tool.inStock).toList();
    }

    filteredTools.assignAll(results);
  }

  // Methods to update filters
  void updateType(String? newType) {
    if (newType != null) {
      selectedType.value = newType;
      filterTools();
    }
  }

  void updateBrand(String? newBrand) {
    if (newBrand != null) {
      selectedBrand.value = newBrand;
      filterTools();
    }
  }

  void updateStock(String? newStock) {
    if (newStock != null) {
      selectedStock.value = newStock;
      filterTools();
    }
  }
}