// screens/organic_product_list_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/organic_product_list_controller.dart';
import '../../../routes/app_routes.dart';

class OrganicProductListScreen extends StatefulWidget {
  const OrganicProductListScreen({super.key});

  @override
  State<OrganicProductListScreen> createState() => _OrganicProductListScreenState();
}

class _OrganicProductListScreenState extends State<OrganicProductListScreen> {
  late final OrganicProductListController organicProductListController;

  @override
  void initState() {
    super.initState();
    organicProductListController = Get.put(OrganicProductListController());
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
          'Dinh dưỡng cây trồng',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Icon(Icons.eco, color: Colors.green[700]),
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
                  value: organicProductListController.selectedType.value,
                  items: organicProductListController.types,
                  onChanged: (val) => organicProductListController
                      .updateFilter(val!, organicProductListController.selectedType),
                )),
                Obx(() => _FilterDropdown(
                  value: organicProductListController.selectedBrand.value,
                  items: organicProductListController.brands,
                  onChanged: (val) => organicProductListController
                      .updateFilter(val!, organicProductListController.selectedBrand),
                )),
                Obx(() => _FilterDropdown(
                  value: organicProductListController.selectedStock.value,
                  items: organicProductListController.stockStatus,
                  onChanged: (val) => organicProductListController
                      .updateFilter(val!, organicProductListController.selectedStock),
                )),
              ],
            ),
          ),
          // Product list
          Expanded(
            child: Obx(() {
              final products = organicProductListController.filteredProducts;
              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ListTile(
                    onTap: () {
                      Get.toNamed(AppRoutes.productDetail,
                          arguments: product.toProductDetail());
                    },
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    leading: Container(
                      width: 60,
                      height: 60,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Image.asset(
                        product.image,
                        errorBuilder: (_, __, ___) =>
                        const Icon(Icons.image, color: Colors.grey),
                      ),
                    ),
                    title: Text(
                      product.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: Text(
                      product.price.toStringAsFixed(0),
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

// Custom Dropdown Widget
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
        icon: const Icon(Icons.keyboard_arrow_down, size: 16),
        onChanged: onChanged,
        items: items
            .map<DropdownMenuItem<String>>(
              (String item) => DropdownMenuItem<String>(
            value: item,
            child: Text(item, style: const TextStyle(fontSize: 12)),
          ),
        )
            .toList(),
      ),
    );
  }
}
