class OrderResponse {
  final String message;
  late final Order order;

  OrderResponse({
    required this.message,
    required this.order,
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) {
    return OrderResponse(
      message: json['message'],
      order: Order.fromJson(json['order']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'order': order.toJson(),
    };
  }
}

class Order {
  final int id;
  final String totalPrice;
  final String orderSource;
  final String status;
  final int confirmedByQr;
  final String? confirmedAt;
  final String? otpCode;
  final String? otpExpiresAt;
  final int userId;
  final int? tableId;
  final int? reservationId;
  final String createdAt;
  final String updatedAt;
  final List<OrderItem> orderItems;

  Order({
    required this.id,
    required this.totalPrice,
    required this.orderSource,
    required this.status,
    required this.confirmedByQr,
    this.confirmedAt,
    this.otpCode,
    this.otpExpiresAt,
    required this.userId,
    this.tableId,
    this.reservationId,
    required this.createdAt,
    required this.updatedAt,
    required this.orderItems,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      totalPrice: json['total_price'],
      orderSource: json['order_source'],
      status: json['status'],
      confirmedByQr: json['confirmed_by_qr'],
      confirmedAt: json['confirmed_at'],
      otpCode: json['otp_code'],
      otpExpiresAt: json['otp_expires_at'],
      userId: json['user_id'],
      tableId: json['table_id'],
      reservationId: json['reservation_id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      orderItems: (json['order_items'] as List)
          .map((item) => OrderItem.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'total_price': totalPrice,
      'order_source': orderSource,
      'status': status,
      'confirmed_by_qr': confirmedByQr,
      'confirmed_at': confirmedAt,
      'otp_code': otpCode,
      'otp_expires_at': otpExpiresAt,
      'user_id': userId,
      'table_id': tableId,
      'reservation_id': reservationId,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'order_items': orderItems.map((e) => e.toJson()).toList(),
    };
  }
}

class OrderItem {
  final int id;
  final int orderId;
  final int menuItemId;
  final int quantity;
  final String price;
  final String? notes;
  final String createdAt;
  final String updatedAt;
  final MenuItem menuItem;

  OrderItem({
    required this.id,
    required this.orderId,
    required this.menuItemId,
    required this.quantity,
    required this.price,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
    required this.menuItem,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'],
      orderId: json['order_id'],
      menuItemId: json['menu_item_id'],
      quantity: json['quantity'],
      price: json['price'],
      notes: json['notes'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      menuItem: MenuItem.fromJson(json['menu_item']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_id': orderId,
      'menu_item_id': menuItemId,
      'quantity': quantity,
      'price': price,
      'notes': notes,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'menu_item': menuItem.toJson(),
    };
  }
}

class MenuItem {
  final int id;
  final String name;
  final String itemImage;

  MenuItem({
    required this.id,
    required this.name,
    required this.itemImage,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      id: json['id'],
      name: json['name'],
      itemImage: json['item_image'], 
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'item_image': itemImage, 
    };
  }
}