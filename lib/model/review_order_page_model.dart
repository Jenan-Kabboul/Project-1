// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ReviewOrderPageModel {
  int? rating;
  FeedbackModel? feedback;
  OrderModel? order;

  ReviewOrderPageModel({this.rating, this.feedback, this.order});

  Map<String, dynamic> toMap() {
    return {'rating': rating};
  }

  factory ReviewOrderPageModel.fromMap(Map<String, dynamic> map) {
    return ReviewOrderPageModel(
      feedback: map['feedback'] != null
          ? FeedbackModel.fromMap(map['feedback'])
          : null,
      order: map['order'] != null ? OrderModel.fromMap(map['order']) : null,
      rating: map['feedback'] != null
          ? int.tryParse(map['feedback']['rating'].toString()) ?? 0
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ReviewOrderPageModel.fromJson(String source) =>
      ReviewOrderPageModel.fromMap(json.decode(source));

  @override
  String toString() =>
      'ReviewOrderPageModel(rating: $rating, feedback: $feedback, order: $order)';
}

class FeedbackModel {
  int rating;
  int orderId;

  FeedbackModel({required this.rating, required this.orderId});
  factory FeedbackModel.fromMap(Map<String, dynamic> map) {
    return FeedbackModel(
      rating: int.tryParse(map['rating'].toString()) ?? 0,
      orderId: map['order_id'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {'rating': rating, 'order_id': orderId};
  }

  @override
  String toString() => 'FeedbackModel(rating: $rating, orderId: $orderId)';
}

class OrderModel {
  int id;
  String position;

  OrderModel({required this.id, required this.position});

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      id: map['id'] ?? 0,
      position: map['position'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'position': position};
  }

  @override
  String toString() => 'OrderModel(id: $id, position: $position)';
}
