// screens/tool_list_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/tool_list_controller.dart';
import '../../../routes/app_routes.dart';

class ToolListScreen extends StatefulWidget {
  const ToolListScreen({super.key});

  @override
  State<ToolListScreen> createState() => _ToolListScreenState();
}

class _ToolListScreenState extends State<ToolListScreen> {
  late ToolListController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(ToolListController());
  }

  @override
  void dispose() {
    Get.delete<ToolListController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Dụng cụ nông nghiệp',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Icon(Icons.eco, color: Colors.green),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(() => _FilterDropdown(
                  value: controller.selectedType.value,
                  items: controller.types,
                  onChanged: controller.updateType,
                )),
                Obx(() => _FilterDropdown(
                  value: controller.selectedBrand.value,
                  items: controller.brands,
                  onChanged: controller.updateBrand,
                )),
                Obx(() => _FilterDropdown(
                  value: controller.selectedStock.value,
                  items: controller.stockStatus,
                  onChanged: controller.updateStock,
                )),
              ],
            ),
          ),
          // Tool list
          Expanded(
            child: Obx(() {
              if (controller.filteredTools.isEmpty) {
                return const Center(
                    child: Text("Không tìm thấy sản phẩm phù hợp."));
              }
              return ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: controller.filteredTools.length,
                itemBuilder: (context, index) {
                  final tool = controller.filteredTools[index];
                  return ListTile(
                    onTap: () {
                      Get.toNamed(AppRoutes.productDetail, arguments: tool.toProductDetail());
                    },
                    contentPadding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    leading: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Image.asset(
                          tool.image,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) =>
                          const Icon(Icons.image),
                        ),
                      ),
                    ),
                    title: Text(tool.name,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                      '${tool.brand} · ${tool.inStock ? "Còn hàng" : "Hết hàng"}',
                      style: const TextStyle(color: Colors.grey),
                    ),
                    trailing: Text(
                      tool.price.toStringAsFixed(2),
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

// Custom Dropdown Widget for filters
class _FilterDropdown extends StatelessWidget {
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _FilterDropdown({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: DropdownButton<String>(
        value: value,
        underline: const SizedBox.shrink(),
        icon: const Icon(Icons.keyboard_arrow_down, size: 20),
        onChanged: onChanged,
        items: items.map<DropdownMenuItem<String>>((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item, style: const TextStyle(fontSize: 14)),
          );
        }).toList(),
      ),
    );
  }
}
