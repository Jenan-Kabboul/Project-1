// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class MakeReservationModel {
  final Reservation reservation;

  MakeReservationModel({
    required this.reservation,
  });

  factory MakeReservationModel.fromJson(Map<String, dynamic> json) {
    return MakeReservationModel(
      reservation: Reservation.fromJson(json['reservation']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'reservation': reservation.toJson(),
    };
  }
}

class Reservation {
  final int? id;
  final String date;
  final String time;
  final String customerNumbers;
  final String tableId;
  Reservation({
    this.id,
    required this.date,
    required this.time,
    required this.customerNumbers,
    required this.tableId,
  });

  Reservation copyWith({
    int? id,
    String? date,
    String? time,
    String? customerNumbers,
    String? tableId,
  }) {
    return Reservation(
      id: id ?? this.id,
      date: date ?? this.date,
      time: time ?? this.time,
      customerNumbers: customerNumbers ?? this.customerNumbers,
      tableId: tableId ?? this.tableId,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'date': date,
      'time': time,
      'customerNumbers': customerNumbers,
      'tableId': tableId,
    };
  }

  factory Reservation.fromMap(Map<String, dynamic> map) {
    return Reservation(
      id: map['id'] != null ? map['id'] as int : null,
      date: map['date'] as String,
      time: map['time'] as String,
      customerNumbers: map['customerNumbers'] as String,
      tableId: map['tableId'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Reservation.fromJson(String source) => Reservation.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Reservation(id: $id, date: $date, time: $time, customerNumbers: $customerNumbers, tableId: $tableId)';
  }

  @override
  bool operator ==(covariant Reservation other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.date == date &&
      other.time == time &&
      other.customerNumbers == customerNumbers &&
      other.tableId == tableId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      date.hashCode ^
      time.hashCode ^
      customerNumbers.hashCode ^
      tableId.hashCode;
  }
}
