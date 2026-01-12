class AddtocartModel {
  final int menu_item_id;
  final int quantity;
  final String? notes;

  AddtocartModel({
    required this.menu_item_id,
    required this.quantity,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'menu_item_id': menu_item_id,
      'quantity': quantity,
      'notes': notes,
    };
  }
}