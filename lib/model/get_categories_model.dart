// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class MenuCategories {
  List <CategoriesModel> categoriesmodel;
  MenuCategories({
    required this.categoriesmodel,
  });

  MenuCategories copyWith({
    List <CategoriesModel>? categoriesmodel,
  }) {
    return MenuCategories(
      categoriesmodel: categoriesmodel ?? this.categoriesmodel,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoriesmodel': categoriesmodel.map((x)=>x.toMap()).toList(),
    
    };
  }

  factory MenuCategories.fromMap(Map<String, dynamic> map) {
    return MenuCategories(
      categoriesmodel: List <CategoriesModel>.from((map['menu_categories'] as List).map<CategoriesModel>((x)=>CategoriesModel.fromMap(x as Map<String,dynamic>),),),
    );
  }

  String toJson() => json.encode(toMap());

  factory MenuCategories.fromJson(String source) => MenuCategories.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'MenuCategories(categoriesmodel: $categoriesmodel)';

  @override
  bool operator ==(covariant MenuCategories other) {
    if (identical(this, other)) return true;
  
    return 
      other.categoriesmodel == categoriesmodel;
  }

  @override
  int get hashCode => categoriesmodel.hashCode;
}



class CategoriesModel {
  int? id;
  String? name;
  String? category_image;
  CategoriesModel({
    this.id,
    this.name,
    this.category_image,
  });

  CategoriesModel copyWith({
    int? id,
    String? name,
    String? category_image,
  }) {
    return CategoriesModel(
      id: id ?? this.id,
      name: name ?? this.name,
      category_image: category_image ?? this.category_image,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'category_image': category_image,
    };
  }

  factory CategoriesModel.fromMap(Map<String, dynamic> map) {
    return CategoriesModel(
      id: map['id'] != null ? map['id'] as int : null,
      name: map['name'] != null ? map['name'] as String : null,
      category_image: map['category_image'] != null ? map['category_image'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory CategoriesModel.fromJson(String source) => CategoriesModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'CategoriesModel(id: $id, name: $name, category_image: $category_image)';

  @override
  bool operator ==(covariant CategoriesModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.name == name &&
      other.category_image == category_image;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ category_image.hashCode;
}
