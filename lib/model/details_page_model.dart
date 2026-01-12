class MenuItem {
  final int menuItemId;
  final int menuCategoryId;
  final String name;
  final String description;
  final String price;
  final String itemImage;
  final int calories;
  final int preparationTime;
  final MenuCategory menuCategory;

  MenuItem({
    required this.menuItemId,
    required this.menuCategoryId,
    required this.name,
    required this.description,
    required this.price,
    required this.itemImage,
    required this.calories,
    required this.preparationTime,
    required this.menuCategory,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      menuItemId: json['menuItemId'],
      menuCategoryId: json['menu_category_id'],
      name: json['name'],
      description: json['description'],
      price: json['price'],
      itemImage: json['item_image'],
      calories: json['calories'],
      preparationTime: json['preparation_time'],
      menuCategory: MenuCategory.fromJson(json['menu_catagory']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'menuItemId': menuItemId,
      'menu_category_id': menuCategoryId,
      'name': name,
      'description': description,
      'price': price,
      'item_image': itemImage,
      'calories': calories,
      'preparation_time': preparationTime,
      'menu_catagory': menuCategory.toJson(),
    };
  }
}

class MenuCategory {
  final int manuCategoeyId;
  final String name;

  MenuCategory({
    required this.manuCategoeyId,
    required this.name,
  });

  factory MenuCategory.fromJson(Map<String, dynamic> json) {
    return MenuCategory(
      manuCategoeyId: json['manuCategoeyId'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'manuCategoeyId': manuCategoeyId,
      'name': name,
    };
  }
}