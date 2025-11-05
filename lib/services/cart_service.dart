// services/cart_service.dart
import '../models/cart_item_model.dart';

class CartService {
  // GIẢ LẬP LẤY DỮ LIỆU GIỎ HÀNG TỪ SERVER
  Future<List<CartItem>> getCartItems() async {
    // Giả lập độ trễ mạng
    await Future.delayed(const Duration(seconds: 1));

    // Dữ liệu mẫu
    return [
      CartItem(id: 'prod_01', image: 'assets/images/organic_dam.png', name: 'Phân bón', description: '1000kg', price: 3500000, quantity: 1),
      CartItem(id: 'prod_02', image: 'assets/images/product_agiguard.png', name: 'Thuốc trừ sâu', description: '500ml', price: 1200000, quantity: 2),
      CartItem(id: 'prod_03', image: 'assets/images/tool_pruner.png', name: 'Kéo cắt tỉa', description: '100kg', price: 360000, quantity: 1),
    ];
  }

  // GIẢ LẬP CẬP NHẬT SỐ LƯỢNG LÊN SERVER
  Future<bool> updateItemQuantity(String itemId, int quantity) async {
    print('Updating item $itemId to quantity $quantity on server...');
    await Future.delayed(const Duration(milliseconds: 300));
    print('Update successful.');
    return true; // Giả lập thành công
  }

  // GIẢ LẬP XÓA SẢN PHẨM KHỎI GIỎ HÀNG TRÊN SERVER
  Future<bool> removeItem(String itemId) async {
    print('Removing item $itemId from server...');
    await Future.delayed(const Duration(milliseconds: 500));
    print('Remove successful.');
    return true; // Giả lập thành công
  }
}