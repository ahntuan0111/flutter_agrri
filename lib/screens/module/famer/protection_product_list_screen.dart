// screens/protection_product_list_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../controllers/protection_product_list_controller.dart';
import '../../../routes/app_routes.dart';

class ProtectionProductListScreen extends StatelessWidget {
  const ProtectionProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final protectProducListController = Get.put(ProtectionProductListController());
    final currencyFormatter = NumberFormat.currency(locale: 'vi_VN', symbol: '₫');

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text('Bảo vệ mùa màng', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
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
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
            child: Row(
              children: [
                Flexible(
                  child: Obx(() => _FilterDropdown(
                    value: protectProducListController.selectedType.value,
                    items: protectProducListController.types,
                    onChanged: protectProducListController.updateType,
                  )),
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Obx(() => _FilterDropdown(
                    value: protectProducListController.selectedBrand.value,
                    items: protectProducListController.brands,
                    onChanged: protectProducListController.updateBrand,
                  )),
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Obx(() => _FilterDropdown(
                    value: protectProducListController.selectedStock.value,
                    items: protectProducListController.stockStatus,
                    onChanged: protectProducListController.updateStock,
                  )),
                ),
              ],
            ),
          ),
          // Product list
          Expanded(
            child: Obx(() {
              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                itemCount: protectProducListController.filteredProducts.length,
                itemBuilder: (context, index) {
                  final product = protectProducListController.filteredProducts[index];
                  return ListTile(
                    onTap: () {
                      Get.toNamed(AppRoutes.productDetail, arguments: product.toProductDetail());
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
                      child: Image.asset(product.image, errorBuilder: (_, __, ___) => const Icon(Icons.image)),
                    ),
                    title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                      '${product.type}${product.inStock ? " · Còn hàng" : ""}',
                      style: const TextStyle(color: Colors.grey),
                    ),
                    trailing: Text(
                      currencyFormatter.format(product.price),
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
      // bottomNavigationBar: BottomNavigationBar(
      //   currentIndex: 0,
      //   type: BottomNavigationBarType.fixed,
      //   selectedItemColor: Colors.green,
      //   unselectedItemColor: Colors.grey,
      //   items: const [
      //     BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
      //     BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Giỏ hàng'),
      //     BottomNavigationBarItem(icon: Icon(Icons.support_agent), label: 'Agrii-AI'),
      //     BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Tài khoản'),
      //   ],
      // ),
    );
  }
}

// Custom Dropdown Widget (tái sử dụng từ ToolListScreen)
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
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: DropdownButton<String>(
        value: value,
        underline: const SizedBox.shrink(),
        icon: const Icon(Icons.keyboard_arrow_down, size: 16),
        onChanged: onChanged,
        items: items.map<DropdownMenuItem<String>>((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item, style: const TextStyle(fontSize: 12)),
          );
        }).toList(),
      ),
    );
  }
}