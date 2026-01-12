import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/active_order_page_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<ActiveOrderPageModel>> getActiveOrders() async {
  try {
    Dio dio = Dio();
    Response response = await dio.get(
      "${ApiConstants.baseUrl}/order/active",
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
    List<ActiveOrderPageModel> active_order_page_model = [];
    List activeorders = response.data['orders'];

    for (var i = 0; i < activeorders.length; i++) {
      ActiveOrderPageModel activeOrderPageModel =
          ActiveOrderPageModel.fromMap(activeorders[i]);
      active_order_page_model.add(activeOrderPageModel);
    }
    return active_order_page_model;
  } catch (e) {
    print("Error: $e");
    return [];
  }
}

// Future<List<ActiveOrderPageModel>> getActiveOrders() async {
//   try {
//     Dio dio = Dio();
//     final token =
//         servicelocator.get<SharedPreferences>().getString('token') ?? '';
//     if (token.isEmpty) {
//       print("Token is empty");
//       return [];
//     }
//     Response response = await dio.get(
//       "http://localhost:8000/api/order/active",
//       options: Options(
//         headers: {"Authorization": "Bearer $token"},
//         validateStatus: (status) {
//           return status != null && status < 500;
//         },
//       ),
//     );

//     print('Response status: ${response.statusCode}');
//     print('Response data: ${response.data}');
//     print(
//         "Token: ${servicelocator.get<SharedPreferences>().getString('token')}");

//     if (response.statusCode == 200) {
//       List activeorders = response.data['orders'];
//       return activeorders
//           .map((order) => ActiveOrderPageModel.fromMap(order))
//           .toList();
//     } else if (response.statusCode == 404) {
//       print("No active orders found");
//       return [];
//     } else {
//       print("Unexpected error: ${response.statusCode}");
//       return [];
//     }
//   } catch (e) {
//     print("Error: $e");
//     return [];
//   }
// }
