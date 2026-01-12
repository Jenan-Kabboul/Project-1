class RemoveItemResponse {
  final String message;
  final Order order;

  RemoveItemResponse({
    required this.message,
    required this.order,
  });

  factory RemoveItemResponse.fromJson(Map<String, dynamic> json) {
    return RemoveItemResponse(
      message: json['message'],
      order: Order.fromJson(json['order']),
    );
  }
}

class Order {
  final int id;
  final String totalPrice;
  final String status;
  final List<OrderItem> orderItems;

  Order({
    required this.id,
    required this.totalPrice,
    required this.status,
    required this.orderItems,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      totalPrice: json['total_price'].toString(),
      status: json['status'],
      orderItems: (json['order_items'] as List)
          .map((e) => OrderItem.fromJson(e))
          .toList(),
    );
  }
}

class OrderItem {
  final int id;
  final int menuItemId;
  final int quantity;
  final String price;

  OrderItem({
    required this.id,
    required this.menuItemId,
    required this.quantity,
    required this.price,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'],
      menuItemId: json['menu_item_id'],
      quantity: json['quantity'],
      price: json['price'].toString(),
    );
  }}