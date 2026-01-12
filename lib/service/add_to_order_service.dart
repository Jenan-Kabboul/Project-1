import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/model/add_to_cart_model.dart';

import 'package:shared_preferences/shared_preferences.dart';

Future<bool> addtoOrder(AddtocartModel addItem) async {
  try {
    Dio dio = Dio();
    final pref = await SharedPreferences.getInstance();
    final token = pref.getString('token');

    print('Token: $token');
    print('Payload: ${addItem.toJson()}');

    final response = await dio.post(
      '${ApiConstants.baseUrl}/order/add_item', // عدل الـ IP حسب وضعك
      data: addItem.toJson(),
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json'
        },
      ),
    );

    print('Order Response: ${response.data}');
    return response.statusCode == 200 || response.statusCode == 201;

  } catch (e) {
    print('Add Order error: $e');
    return false;
  }
}