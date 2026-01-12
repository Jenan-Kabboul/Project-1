// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ConfirmReservationModel {
  int id;
  String date;
  String time;
  int customer_numbers;
  String? comment;
  int duration;
  String status;
  int user_id;
  int table_id;
  int arrived;
  TableModel table;
  ConfirmReservationModel({
    required this.id,
    required this.date,
    required this.time,
    required this.customer_numbers,
    this.comment,
    required this.duration,
    required this.status,
    required this.user_id,
    required this.table_id,
    required this.arrived,
    required this.table,
  });

  ConfirmReservationModel copyWith({
    int? id,
    String? date,
    String? time,
    int? customer_numbers,
    String? comment,
    int? duration,
    String? status,
    int? user_id,
    int? table_id,
    int? arrived,
    TableModel? table,
  }) {
    return ConfirmReservationModel(
      id: id ?? this.id,
      date: date ?? this.date,
      time: time ?? this.time,
      customer_numbers: customer_numbers ?? this.customer_numbers,
      comment: comment ?? this.comment,
      duration: duration ?? this.duration,
      status: status ?? this.status,
      user_id: user_id ?? this.user_id,
      table_id: table_id ?? this.table_id,
      arrived: arrived ?? this.arrived,
      table: table ?? this.table,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'date': date,
      'time': time,
      'customer_numbers': customer_numbers,
      'comment': comment,
      'duration': duration,
      'status': status,
      'user_id': user_id,
      'table_id': table_id,
      'arrived': arrived,
      'table': table.toMap(),
    };
  }

  factory ConfirmReservationModel.fromMap(Map<String, dynamic> map) {
    return ConfirmReservationModel(
      id: map['id'] as int,
      date: map['date'] as String,
      time: map['time'] as String,
      customer_numbers: map['customer_numbers'] as int,
      comment: map['comment'] != null ? map['comment'] as String : null,
      duration: map['duration'] as int,
      status: map['status'] as String,
      user_id: map['user_id'] as int,
      table_id: map['table_id'] as int,
      arrived: map['arrived'] as int,
      table: TableModel.fromMap(map['table'] as Map<String,dynamic>),
    );
  }

  String toJson() => json.encode(toMap());

  factory ConfirmReservationModel.fromJson(String source) => ConfirmReservationModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ConfirmReservationModel(id: $id, date: $date, time: $time, customer_numbers: $customer_numbers, comment: $comment, duration: $duration, status: $status, user_id: $user_id, table_id: $table_id, arrived: $arrived, table: $table)';
  }

  @override
  bool operator ==(covariant ConfirmReservationModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.date == date &&
      other.time == time &&
      other.customer_numbers == customer_numbers &&
      other.comment == comment &&
      other.duration == duration &&
      other.status == status &&
      other.user_id == user_id &&
      other.table_id == table_id &&
      other.arrived == arrived &&
      other.table == table;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      date.hashCode ^
      time.hashCode ^
      customer_numbers.hashCode ^
      comment.hashCode ^
      duration.hashCode ^
      status.hashCode ^
      user_id.hashCode ^
      table_id.hashCode ^
      arrived.hashCode ^
      table.hashCode;
  }
  }


class TableModel {
  int id;
  int number;
  int seats;
  TableModel({
    required this.id,
    required this.number,
    required this.seats,
  });

  TableModel copyWith({
    int? id,
    int? number,
    int? seats,
  }) {
    return TableModel(
      id: id ?? this.id,
      number: number ?? this.number,
      seats: seats ?? this.seats,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'number': number,
      'seats': seats,
    };
  }

  factory TableModel.fromMap(Map<String, dynamic> map) {
    return TableModel(
      id: map['id'] as int,
      number: map['number'] as int,
      seats: map['seats'] as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory TableModel.fromJson(String source) => TableModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'TableModel(id: $id, number: $number, seats: $seats)';

  @override
  bool operator ==(covariant TableModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.number == number &&
      other.seats == seats;
  }

  @override
  int get hashCode => id.hashCode ^ number.hashCode ^ seats.hashCode;
}
