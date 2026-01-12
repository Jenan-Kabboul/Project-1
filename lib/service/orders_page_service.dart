import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/order_page_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<OrderResponse?> getMyOrder() async {
  try {
    Dio dio = Dio();

    final prefs = servicelocator.get<SharedPreferences>();
    final token = prefs.getString('token');

    final response = await dio.get(
      '${ApiConstants.baseUrl}/order/view/current', 
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      ),
    );

    print('My Order Response: ${response.data}');
    return OrderResponse.fromJson(response.data);
  } catch (e) {
    print('Get My Order error: $e');
    return null;
  }
}
