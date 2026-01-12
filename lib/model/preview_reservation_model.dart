import 'dart:convert';

class PreviewReservationModel {
  final ReservationDetails reservationDetails;

  PreviewReservationModel({
    required this.reservationDetails,
  });

  PreviewReservationModel copyWith({
    ReservationDetails? reservationDetails,
  }) {
    return PreviewReservationModel(
      reservationDetails: reservationDetails ?? this.reservationDetails,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'reservation_details': reservationDetails.toMap(),
    };
  }

  factory PreviewReservationModel.fromMap(Map<String, dynamic> map) {
    return PreviewReservationModel(
      reservationDetails: ReservationDetails.fromMap(map['reservation_details']),
    );
  }

  String toJson() => json.encode(toMap());

  factory PreviewReservationModel.fromJson(String source) =>
      PreviewReservationModel.fromMap(json.decode(source));

  @override
  String toString() =>
      'PreviewReservationModel(reservationDetails: $reservationDetails)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PreviewReservationModel &&
        other.reservationDetails == reservationDetails;
  }

  @override
  int get hashCode => reservationDetails.hashCode;
}

class ReservationDetails {
  final String date;
  final String time;
  final String customerNumbers;
  final int tableId;
  final int tableNumber;
  final int tableSeats;
  final String? comment;

  ReservationDetails({
    required this.date,
    required this.time,
    required this.customerNumbers,
    required this.tableId,
    required this.tableNumber,
    required this.tableSeats,
    this.comment,
  });

  Map<String, dynamic> toMap() {
    return {
      'date': date,
      'time': time,
      'customer_numbers': customerNumbers,
      'table_id': tableId,
      'table_number': tableNumber,
      'table_seats': tableSeats,
      'comment': comment,
    };
  }

  factory ReservationDetails.fromMap(Map<String, dynamic> map) {
    return ReservationDetails(
      date: map['date'] as String,
      time: map['time'] as String,
      customerNumbers: map['customer_numbers'] as String,
      tableId: map['table_id'] as int,
      tableNumber: map['table_number'] as int,
      tableSeats: map['table_seats'] as int,
      comment: map['comment'] as String?,
    );
  }

  @override
  String toString() {
    return 'ReservationDetails(date: $date, time: $time, customerNumbers: $customerNumbers, tableId: $tableId, tableNumber: $tableNumber, tableSeats: $tableSeats, comment: $comment)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ReservationDetails &&
        other.date == date &&
        other.time == time &&
        other.customerNumbers == customerNumbers &&
        other.tableId == tableId &&
        other.tableNumber == tableNumber &&
        other.tableSeats == tableSeats &&
        other.comment == comment;
  }

  @override
  int get hashCode {
    return date.hashCode ^
        time.hashCode ^
        customerNumbers.hashCode ^
        tableId.hashCode ^
        tableNumber.hashCode ^
        tableSeats.hashCode ^
        comment.hashCode;
  }
}