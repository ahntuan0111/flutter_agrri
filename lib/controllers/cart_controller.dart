// controllers/cart_controller.dart
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../models/cart_item_model.dart';
import '../services/cart_service.dart';

class CartController extends GetxController {
  final CartService _cartService = CartService();

  var cartItems = <CartItem>[].obs;
  var isLoading = true.obs;
  var subtotal = 0.0.obs;
  var discount = 500000.0.obs;
  var total = 0.0.obs;
  var isContactlessDelivery = false.obs;

  final currencyFormatter = NumberFormat.currency(locale: 'vi_VN', symbol: '₫');

  @override
  void onInit() {
    super.onInit();
    fetchCartItems();
  }

  // --- LOGIC (ACTIONS) ---
  Future<void> fetchCartItems() async {
    try {
      isLoading(true);
      var items = await _cartService.getCartItems();
      cartItems.assignAll(items);
      calculateTotals();
    } finally {
      isLoading(false);
    }
  }

  void incrementQuantity(CartItem item) {
    item.quantity++;
    cartItems.refresh(); // Cập nhật UI
    calculateTotals();
    // Tương lai: gọi service để cập nhật backend
    // _cartService.updateItemQuantity(item.id, item.quantity);
  }

  void decrementQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
      cartItems.refresh();
      calculateTotals();
      // _cartService.updateItemQuantity(item.id, item.quantity);
    } else {
      // Nếu số lượng là 1, giảm nữa sẽ xóa
      removeItem(item);
    }
  }

  void removeItem(CartItem item) {
    // Hiển thị dialog xác nhận trước khi xóa
    Get.defaultDialog(
      title: "Xác nhận xóa",
      middleText: "Bạn có chắc chắn muốn xóa sản phẩm '${item.name}' khỏi giỏ hàng?",
      textConfirm: "Xóa",
      textCancel: "Hủy",
      onConfirm: () {
        cartItems.remove(item);
        calculateTotals();
        Get.back(); // Đóng dialog
        // _cartService.removeItem(item.id);
      },
    );
  }

  void calculateTotals() {
    double currentSubtotal = 0.0;
    for (var item in cartItems) {
      currentSubtotal += item.price * item.quantity;
    }
    subtotal.value = currentSubtotal;
    total.value = subtotal.value - discount.value;
    if (total.value < 0) total.value = 0;
  }

  void toggleContactlessDelivery(bool value) {
    isContactlessDelivery.value = value;
  }
}