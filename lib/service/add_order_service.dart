import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<bool> addOrder({required int menuItemId,
  int quantity = 1,
  String? menu_item_size_id, required menuItemSizeId,
}) async {
  try {
    Dio dio = Dio();
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    final response = await dio.post(
      '${ApiConstants.baseUrl}/order/add_item',
      queryParameters: {
        'menu_item_id': menuItemId,
        'quantity': quantity,
       
      },
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      ),
    );

    print('Order Response: ${response.data}');
    return response.statusCode == 201;
  } catch (e) {
    print('Add order error: $e');
    return false;
  }
}