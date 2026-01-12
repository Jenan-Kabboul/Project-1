import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/cancelled_order_page_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<CancelledOrderPageModel>> getCancelledOrders() async {
  try {
    Dio dio = Dio();

    final token = servicelocator.get<SharedPreferences>().getString("token");
    if (token == null) throw Exception("Token not found");

    final response = await dio.get(
     "${ApiConstants.baseUrl}/order/cancelled",
      
      options: Options(
        headers: {"Authorization": "Bearer $token"},
      ),
    );

    print("Response status: ${response.statusCode}");
    print("Response data: ${response.data}");

    if (response.statusCode == 200) {
      final List orders = response.data['orders'];
      return orders
          .map((order) => CancelledOrderPageModel.fromMap(order))
          .toList();
    } else {
      throw Exception("Failed to fetch cancelled orders");
    }
  } catch (e) {
    print("Error: $e");
    rethrow;
  }
}
