class CancelledOrderPageModel {
  final int order_id;
  final String position;
  final String total_price;
  final int items_count;
  final String? canceled_at; // 👈 Nullable لأنه ممكن يرجع null
  final String status;

  CancelledOrderPageModel({
    required this.order_id,
    required this.position,
    required this.total_price,
    required this.items_count,
    this.canceled_at,
    required this.status,
  });

  factory CancelledOrderPageModel.fromMap(Map<String, dynamic> map) {
    return CancelledOrderPageModel(
      order_id: map['order_id'] as int,
      position: map['position'] as String,
      total_price: map['total_price'] as String,
      items_count: map['items_count'] as int,
      canceled_at: map['canceled_at'] != null ? map['canceled_at'] as String : null,
      status: map['status'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'order_id': order_id,
      'position': position,
      'total_price': total_price,
      'items_count': items_count,
      'canceled_at': canceled_at,
      'status': status,
    };
  }

  factory CancelledOrderPageModel.fromJson(Map<String, dynamic> json) {
    return CancelledOrderPageModel.fromMap(json);
  }

  Map<String, dynamic> toJson() {
    return toMap();
  }

  @override
  String toString() {
    return 'CancelledOrderPageModel(order_id: $order_id, position: $position, total_price: $total_price, items_count: $items_count, canceled_at: $canceled_at, status: $status)';
  }
}
