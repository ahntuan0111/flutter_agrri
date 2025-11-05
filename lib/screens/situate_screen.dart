
import 'package:agri_flutter/shared/widgets/custom_snackbar.dart'; // Bạn cần import hàm này nếu nó ở file khác
import 'package:agri_flutter/shared/widgets/situate_confirm_button.dart';
import 'package:agri_flutter/shared/widgets/situate_searchbox.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import '../../../controllers/situate_controller.dart';

// 1. ✅ Đổi thành GetView<SituateController>
class SituateScreen extends GetView<SituateController> {
  const SituateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. ❌ Xoá dòng "Get.find()"
    //    (controller đã có sẵn từ GetView)
    final mapController = MapController();

    // 3. ❌ Không cần gọi controller.determinePosition()
    //    (Nó đã được gọi trong onInit() của SituateController)

    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Đặt vị trí',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Image.asset(
              'assets/images/logo.png',
              height: 30,
            ),
          ),
        ],
      ),
      body: Obx(() {
        final pos = controller.currentPosition.value;

        return Column(
          children: [
            const SituateSearchBox(),
            Expanded(
              child: FlutterMap(
                mapController: mapController,
                options: MapOptions(
                  initialCenter: pos ?? const LatLng(10.762622, 106.660172),
                  initialZoom: 14,
                  onPositionChanged: (position, hasGesture) {
                    if (hasGesture) {
                      // 4. ✅ Gọi hàm của controller
                      controller.onMapMoved(position.center);
                    }
                  },
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                    'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                    subdomains: const ['a', 'b', 'c'],
                  ),
                  if (pos != null)
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: pos,
                          width: 40,
                          height: 40,
                          child: const Icon(Icons.location_pin,
                              color: Colors.red, size: 40),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            // 5. ✅ Đưa logic về controller, View chỉ gọi hàm
            SituateConfirmButton(
              onConfirm: controller.onConfirmLocation,
            ),
          ],
        );
      }),
    );
  }
}