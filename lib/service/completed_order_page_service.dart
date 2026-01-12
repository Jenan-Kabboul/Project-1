



import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/completed_order_page_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<CompletedOrderPageModel>> getCompletedOrders() async {
  try {
    Dio dio = Dio();
    Response response = await dio.get(
      "${ApiConstants.baseUrl}/order/ready",
      options: Options(
        headers: {
          "Authorization":
              "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
        },
      ),
    );
    print('Response status: ${response.statusCode}');
    print('Response data: ${response.data}');
    print(
        "Token: ${servicelocator.get<SharedPreferences>().getString('token')}");
    List<CompletedOrderPageModel> completed_order_page_model = [];
    List completedorders = response.data['orders'];

    for (var i = 0; i < completedorders.length; i++) {
      CompletedOrderPageModel activeOrderPageModel =
          CompletedOrderPageModel.fromMap(completedorders[i]);
      completed_order_page_model.add(activeOrderPageModel);
    }
    return completed_order_page_model;
  } catch (e) {
    print("Error: $e");
    return [];
  }
}