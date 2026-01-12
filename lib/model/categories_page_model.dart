// // ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'dart:convert';

// class CategoriesPageModel {
//   int? id;
//   String? name;
//   double? price;
//   String? item_image;
//   int? preparation_time;
//   int? menu_category_id;
//   int? kitchen_section_id;
//   CategoriesPageModel({
//     this.id,
//     this.name,
//     this.price,
//     this.item_image,
//     this.preparation_time,
//     this.menu_category_id,
//     this.kitchen_section_id,
//   });

//   CategoriesPageModel copyWith({
//     int? id,
//     String? name,
//     double? price,
//     String? item_image,
//     int? preparation_time,
//     int? menu_category_id,
//     int? kitchen_section_id,
//   }) {
//     return CategoriesPageModel(
//       id: id ?? this.id,
//       name: name ?? this.name,
//       price: price ?? this.price,
//       item_image: item_image ?? this.item_image,
//       preparation_time: preparation_time ?? this.preparation_time,
//       menu_category_id: menu_category_id ?? this.menu_category_id,
//       kitchen_section_id: kitchen_section_id ?? this.kitchen_section_id,
//     );
//   }

//   Map<String, dynamic> toMap() {
//     return <String, dynamic>{
//       'id': id,
//       'name': name,
//       'price': price,
//       'item_image': item_image,
//       'preparation_time': preparation_time,
//       'menu_category_id': menu_category_id,
//       'kitchen_section_id': kitchen_section_id,
//     };
//   }

//   factory CategoriesPageModel.fromMap(Map<String, dynamic> map) {
//     return CategoriesPageModel(
//       id: map['id'] != null ? map['id'] as int : null,
//       name: map['name'] != null ? map['name'] as String : null,
//       price: map['price'] != null ? (map['price'] as num).toDouble() : null,
//       item_image: map['item_image'] != null ? map['item_image'] as String : null,
//       preparation_time: map['preparation_time'] != null ? map['preparation_time'] as int : null,
//       menu_category_id: map['menu_category_id'] != null ? map['menu_category_id'] as int : null,
//       kitchen_section_id: map['kitchen_section_id'] != null ? map['kitchen_section_id'] as int : null,
//     );
//   }

//   String toJson() => json.encode(toMap());

//   factory CategoriesPageModel.fromJson(String source) => CategoriesPageModel.fromMap(json.decode(source) as Map<String, dynamic>);

//   @override
//   String toString() {
//     return 'CategoriesPageModel(id: $id, name: $name, price: $price, item_image: $item_image, preparation_time: $preparation_time, menu_category_id: $menu_category_id, kitchen_section_id: $kitchen_section_id)';
//   }

//   @override
//   bool operator ==(covariant CategoriesPageModel other) {
//     if (identical(this, other)) return true;

//     return
//       other.id == id &&
//       other.name == name &&
//       other.price == price &&
//       other.item_image == item_image &&
//       other.preparation_time == preparation_time &&
//       other.menu_category_id == menu_category_id &&
//       other.kitchen_section_id == kitchen_section_id;
//   }

//   @override
//   int get hashCode {
//     return id.hashCode ^
//       name.hashCode ^
//       price.hashCode ^
//       item_image.hashCode ^
//       preparation_time.hashCode ^
//       menu_category_id.hashCode ^
//       kitchen_section_id.hashCode;
//   }
// }

import 'dart:convert';

class CategoriesPageModel {
  final int id; // صار final ومطلوب
  final String? name;
  final double? price;
  final String? item_image;
  final int? preparation_time;
  final int? menu_category_id;
  final int? kitchen_section_id;

  CategoriesPageModel({
    required this.id, // لازم تمرره
    this.name,
    this.price,
    this.item_image,
    this.preparation_time,
    this.menu_category_id,
    this.kitchen_section_id,
  });

  CategoriesPageModel copyWith({
    int? id,
    String? name,
    double? price,
    String? item_image,
    int? preparation_time,
    int? menu_category_id,
    int? kitchen_section_id,
  }) {
    return CategoriesPageModel(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      item_image: item_image ?? this.item_image,
      preparation_time: preparation_time ?? this.preparation_time,
      menu_category_id: menu_category_id ?? this.menu_category_id,
      kitchen_section_id: kitchen_section_id ?? this.kitchen_section_id,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'price': price,
      'item_image': item_image,
      'preparation_time': preparation_time,
      'menu_category_id': menu_category_id,
      'kitchen_section_id': kitchen_section_id,
    };
  }

  factory CategoriesPageModel.fromMap(Map<String, dynamic> map) {
    return CategoriesPageModel(
      id: map['id'], // id مطلوب ولا بد من وجوده
      name: map['name'],
      price:
          map['price'] != null ? double.parse(map['price'].toString()) : null,
      item_image: map['item_image'],
      preparation_time: map['preparation_time'],
      menu_category_id: map['menu_category_id'],
      kitchen_section_id: map['kitchen_section_id'],
    );
  }

  String toJson() => json.encode(toMap());

  factory CategoriesPageModel.fromJson(String source) =>
      CategoriesPageModel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'CategoriesPageModel(id: $id, name: $name, price: $price, item_image: $item_image, preparation_time: $preparation_time, menu_category_id: $menu_category_id, kitchen_section_id: $kitchen_section_id)';
  }

  @override
  bool operator ==(covariant CategoriesPageModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.name == name &&
        other.price == price &&
        other.item_image == item_image &&
        other.preparation_time == preparation_time &&
        other.menu_category_id == menu_category_id &&
        other.kitchen_section_id == kitchen_section_id;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        price.hashCode ^
        item_image.hashCode ^
        preparation_time.hashCode ^
        menu_category_id.hashCode ^
        kitchen_section_id.hashCode;
  }
}
