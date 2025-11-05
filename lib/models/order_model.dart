import 'cart_item_model.dart';

// Enum để quản lý trạng thái đơn hàng
enum OrderStatus { processing, shipped, delivered, cancelled }

// Enum cho phương thức thanh toán (có thể bạn đã có)
enum PaymentMethod { cod, online }

class Order {
  final int? id; // ID từ server, có thể null khi mới tạo
  final DateTime orderDate;
  final List<CartItem> items;
  final String deliveryAddress;
  final String deliveryTime;
  final PaymentMethod paymentMethod;
  final OrderStatus status;
  final double subtotal;
  final double shippingFee;
  final double vatFee; // Phụ phí (thuế VAT)
  final double total;

  Order({
    this.id,
    required this.orderDate,
    required this.items,
    required this.deliveryAddress,
    required this.deliveryTime,
    required this.paymentMethod,
    this.status = OrderStatus.processing, // Mặc định là đang xử lý
    required this.subtotal,
    required this.shippingFee,
    required this.vatFee,
    required this.total,
  });

  // Phương thức để chuyển đổi đối tượng Order thành một Map (để gửi lên API)
  Map<String, dynamic> toJson() {
    return {
      'orderDate': orderDate.toIso8601String(),
      'items': items.map((item) => {
        'productId': item.id, // Giả sử id trong CartItem là productId
        'quantity': item.quantity,
        'price': item.price,
      }).toList(),
      'deliveryAddress': deliveryAddress,
      'deliveryTime': deliveryTime,
      'paymentMethod': paymentMethod.name, // Chuyển enum thành String (cod/online)
      'status': status.name,
      'subtotal': subtotal,
      'shippingFee': shippingFee,
      'vatFee': vatFee,
      'total': total,
    };
  }
}