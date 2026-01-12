class BillViewOrderModel {
  final int id;
  final String status;
  final int confirmedByQr;
  final int userId;
  final List<OrderItemModel> orderItems;

  BillViewOrderModel({
    required this.id,
    required this.status,
    required this.confirmedByQr,
    required this.userId,
    required this.orderItems,
  });

  factory BillViewOrderModel.fromJson(Map<String, dynamic> json) {
    return BillViewOrderModel(
      id: json['order']['id'],
      status: json['order']['status'],
      confirmedByQr: json['order']['confirmed_by_qr'],
      userId: json['order']['user_id'],
      orderItems: List<OrderItemModel>.from(
        json['order']['order_items'].map(
          (item) => OrderItemModel.fromJson(item),
        ),
      ),
    );
  }
}

class OrderItemModel {
  final int id;
  final int quantity;
  final double price;
  final String? notes;
  final int menuItemId;
  final int orderId;
  final int? menuItemSizeId;
  final String name; // تم إضافة name هنا

  OrderItemModel({
    required this.id,
    required this.quantity,
    required this.price,
    this.notes,
    required this.menuItemId,
    required this.orderId,
    this.menuItemSizeId,
    required this.name, // إضافة name إلى constructor
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      id: json['id'],
      quantity: json['quantity'],
      price: double.parse(json['price']),
      notes: json['notes'],
      menuItemId: json['menu_item_id'],
      orderId: json['order_id'],
      menuItemSizeId: json['menu_item_size_id'],
      name: json['menu_item']['name'], // جلب name من menu_item
    );
  }
}