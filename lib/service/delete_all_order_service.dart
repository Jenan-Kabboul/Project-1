import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<String?> cancelOrder(int orderId) async {
  try {
    Dio dio = Dio();
    final prefs = servicelocator.get<SharedPreferences>();
    final token = prefs.getString('token');

    final response = await dio.delete(
      "${ApiConstants.baseUrl}/order/cancel/$orderId",
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      ),
    );

   
    return response.data['message'];
  } catch (e) {
    print("Error cancelling order: $e");
    return null;
  }
}