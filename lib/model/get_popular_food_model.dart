// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';



class PopularFoodModel {
  int id;
  String name;
  String item_image;
  PopularFoodModel({
    required this.id,
    required this.name,
    required this.item_image,
  });
  

  PopularFoodModel copyWith({
    int? id,
    String? name,
    String? item_image,
  }) {
    return PopularFoodModel(
      id: id ?? this.id,
      name: name ?? this.name,
      item_image: item_image ?? this.item_image,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'item_image': item_image,
    };
  }

  factory PopularFoodModel.fromMap(Map<String, dynamic> map) {
    return PopularFoodModel(
      id: map['id'] as int,
      name: map['name'] as String,
      item_image: map['item_image'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory PopularFoodModel.fromJson(String source) => PopularFoodModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'PopularFoodModel(id: $id, name: $name, item_image: $item_image)';

  @override
  bool operator ==(covariant PopularFoodModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.name == name &&
      other.item_image == item_image;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ item_image.hashCode;
}
