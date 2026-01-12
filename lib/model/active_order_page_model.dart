// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ActiveOrderPageModel {
  int order_id;
  String position;
  String total_price;
  int items_count;
  String confirmed_at;
  String status;
  ActiveOrderPageModel({
    required this.order_id,
    required this.position,
    required this.total_price,
    required this.items_count,
    required this.confirmed_at,
    required this.status,
  });

  ActiveOrderPageModel copyWith({
    int? order_id,
    String? position,
    String? total_price,
    int? items_count,
    String? confirmed_at,
    String? status,
  }) {
    return ActiveOrderPageModel(
      order_id: order_id ?? this.order_id,
      position: position ?? this.position,
      total_price: total_price ?? this.total_price,
      items_count: items_count ?? this.items_count,
      confirmed_at: confirmed_at ?? this.confirmed_at,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'order_id': order_id,
      'position': position,
      'total_price': total_price,
      'items_count': items_count,
      'confirmed_at': confirmed_at,
      'status': status,
    };
  }

  // factory ActiveOrderPageModel.fromMap(Map<String, dynamic> map) {
  //   return ActiveOrderPageModel(
  //     order_id: map['order_id'] as int,
  //     position: map['position'] as String,
  //     total_price: map['total_price'] as String,
  //     items_count: map['items_count'] as int,
  //     confirmed_at: map['confirmed_at']?.toString() ?? "",
  //     status: map['status'] as String,
  //   );
  // }
  factory ActiveOrderPageModel.fromMap(Map<String, dynamic> map) {
  return ActiveOrderPageModel(
    order_id: map['order_id'] as int,
    position: map['position'] as String,
    total_price: map['total_price'] as String,
    items_count: map['items_count'] as int,
    confirmed_at: map['confirmed_at'] != null ? map['confirmed_at'] as String : "",
    status: map['status'] as String,
  );
}


  String toJson() => json.encode(toMap());

  factory ActiveOrderPageModel.fromJson(String source) =>
      ActiveOrderPageModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ActiveOrderPageModel(order_id: $order_id, position: $position, total_price: $total_price, items_count: $items_count, confirmed_at: $confirmed_at, status: $status)';
  }

  @override
  bool operator ==(covariant ActiveOrderPageModel other) {
    if (identical(this, other)) return true;

    return other.order_id == order_id &&
        other.position == position &&
        other.total_price == total_price &&
        other.items_count == items_count &&
        other.confirmed_at == confirmed_at &&
        other.status == status;
  }

  @override
  int get hashCode {
    return order_id.hashCode ^
        position.hashCode ^
        total_price.hashCode ^
        items_count.hashCode ^
        confirmed_at.hashCode ^
        status.hashCode;
  }
}
