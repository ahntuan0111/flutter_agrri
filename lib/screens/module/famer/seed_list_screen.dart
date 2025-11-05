// screens/seed_list_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/seed_list_controller.dart';
import '../../../models/seed_model.dart';
import '../../../routes/app_routes.dart';

class SeedListScreen extends StatefulWidget {
  const SeedListScreen({super.key});

  @override
  State<SeedListScreen> createState() => _SeedListScreenState();
}

class _SeedListScreenState extends State<SeedListScreen> {
  late SeedListController controller;

  @override
  void initState() {
    super.initState();
    // Khởi tạo controller
    controller = Get.put(SeedListController());
  }

  @override
  void dispose() {
    // Hủy controller khi rời màn hình (tránh leak)
    Get.delete<SeedListController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FCF7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7FCF7),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Các loại hạt giống',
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
          // Bộ lọc thương hiệu + Chip loại
          Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(
              children: [
                Obx(() {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    decoration: BoxDecoration(
                      color: Colors.green[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: DropdownButton<String>(
                      value: controller.selectedBrand.value,
                      underline: const SizedBox.shrink(),
                      icon: Icon(Icons.arrow_drop_down,
                          color: Colors.green[800]),
                      style: TextStyle(
                          color: Colors.green[800],
                          fontWeight: FontWeight.w500),
                      onChanged: (String? newValue) {
                        controller.changeBrand(newValue);
                      },
                      items: controller.brands
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text('Brand: $value'),
                        );
                      }).toList(),
                    ),
                  );
                }),
                const SizedBox(width: 8),
                Chip(
                  label: const Text('Loại : hạt giống'),
                  backgroundColor: Colors.green[100],
                  labelStyle: TextStyle(color: Colors.green[800]),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide.none,
                  ),
                ),
              ],
            ),
          ),

          // Danh sách hạt giống
          Expanded(
            child: Obx(() {
              return ListView.separated(
                padding: const EdgeInsets.all(16.0),
                itemCount: controller.seedList.length,
                separatorBuilder: (context, index) =>
                const SizedBox(height: 24),
                itemBuilder: (context, index) {
                  final seed = controller.seedList[index];
                  return GestureDetector(
                    onTap: () {
                      Get.toNamed(AppRoutes.productDetail, arguments: seed.toProductDetail());
                    },
                    child: _SeedListItem(seed: seed),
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

class _SeedListItem extends StatelessWidget {
  final Seed seed;
  const _SeedListItem({required this.seed});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (seed.isSponsored)
                const Text(
                  'Sponsored',
                  style: TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                      fontSize: 12),
                ),
              Text(
                seed.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Color(0xFF0E1B0E),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                seed.description,
                style:
                const TextStyle(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 8),
              Chip(
                label: Text(seed.price),
                backgroundColor: Colors.green[100],
                labelStyle: TextStyle(
                    color: Colors.green[800], fontWeight: FontWeight.bold),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide.none,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 2,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              seed.image,
              height: 110,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 110,
                color: Colors.grey[200],
                child: const Icon(Icons.image_not_supported),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
