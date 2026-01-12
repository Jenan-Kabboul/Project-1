import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/remove_item_order_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<RemoveItemResponse?> removeOrderItem(List<int> orderItemIds) async {
  try {
    Dio dio = Dio();
    final prefs = servicelocator.get<SharedPreferences>();
    final token = prefs.getString('token');

    final response = await dio.delete(
      "${ApiConstants.baseUrl}/order/remove_items",
      data: {
        "order_item_ids": orderItemIds,
      },
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      ),
    );

    if (response.statusCode == 200) {
      return RemoveItemResponse.fromJson(response.data);
    } else {
      print("Failed with status code: ${response.statusCode}");
      return null;
    }
  } catch (e) {
    print("Error removing item: $e");
    return null;
  }
}