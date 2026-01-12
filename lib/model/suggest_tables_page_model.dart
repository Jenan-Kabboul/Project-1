

class SuggestTablesPageModel {
  final String message;
  final List<RestaurantTable> tables;

  SuggestTablesPageModel({
    required this.message,
    required this.tables,
  });

  factory SuggestTablesPageModel.fromJson(Map<String, dynamic> json) {
    return SuggestTablesPageModel(
      message: json['message'],
      tables: (json['tables'] as List)
          .map((tableJson) => RestaurantTable.fromJson(tableJson))
          .toList(),
    );
  }
}

class RestaurantTable {
  final int id;
  final int number;
  final int seats;

  RestaurantTable({
    required this.id,
    required this.number,
    required this.seats,
  });

  factory RestaurantTable.fromJson(Map<String, dynamic> json) {
    return RestaurantTable(
      id: json['id'],
      number: json['number'],
      seats: json['seats'],
    );
  }
}