// controllers/checkout_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../routes/app_routes.dart';
import 'cart_controller.dart';

enum PaymentMethod { cod, online }

class CheckoutController extends GetxController {
  // --- STATE VARIABLES ---
  var selectedAddress = ''.obs;
  var selectedTime = ''.obs;
  var selectedPaymentMethod = PaymentMethod.cod.obs;
  var allowSubstitution = false.obs;

  // Values likely passed from CartController or calculated here
  var subtotal = 0.0.obs; // Example value
  var shippingFee = 0.0.obs; // Example value
  var vatFee = 0.0.obs; // Example value
  var total = 0.0.obs; // Example value

  final currencyFormatter = NumberFormat.currency(locale: 'vi_VN', symbol: 'VND');

  final TextEditingController addressController = TextEditingController();

  // --- ACTIONS ---
  void selectPaymentMethod(PaymentMethod method) {
    selectedPaymentMethod.value = method;
  }

  void toggleSubstitution(bool? value) {
    allowSubstitution.value = value ?? false;
  }

  void updateAddress(String newAddress) {
    if (newAddress.isNotEmpty) {
      selectedAddress.value = newAddress;
    }
    Get.back(); // Close the dialog/bottom sheet
  }
  // --- DIALOG FOR ADDRESS INPUT ---
  void showAddressInputDialog() {
    addressController.text = selectedAddress.value; // Pre-fill current address
    Get.dialog(
      AlertDialog(
        title: const Text("Nhập địa chỉ giao hàng"),
        content: TextField(
          controller: addressController,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: "Nhập địa chỉ chi tiết...",
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("Hủy"),
          ),
          ElevatedButton(
            onPressed: () => updateAddress(addressController.text),
            child: const Text("Xác nhận"),
          ),
        ],
      ),
    );
  }

  void placeOrder() {
    // 1. Lấy danh sách sản phẩm từ CartController
    final cartController = Get.find<CartController>();

    // 2. Tạo một map chứa tất cả dữ liệu cần gửi đi
    final orderData = {
      'deliveryTime': selectedTime.value,
      'deliveryAddress': selectedAddress.value,
      'cartItems': cartController.cartItems.toList(),
      'total': total.value,
      'auxiliaryFee': vatFee.value,
    };

    // 3. Điều hướng đến màn hình xác nhận và gửi dữ liệu
    Get.toNamed(AppRoutes.orderConfirmation, arguments: orderData);

    // TODO: Có thể thêm logic xóa giỏ hàng ở đây sau khi đặt hàng thành công
  }
}