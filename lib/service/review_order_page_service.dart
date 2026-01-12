
import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/review_order_page_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ReviewOrderPageModel?> Revieworder(
    ReviewOrderPageModel review, int orderId) async {
  try {
    Dio dio = Dio();

    // final dataToSend = {
    //   "rating": review.rating,
    //   "order_id": orderId,
    // };

    Response response = await dio.post(
      
      "${ApiConstants.baseUrl}/order/feedback/$orderId",
      queryParameters: {"rating": review.rating},
      options: Options(
        headers: {
          "Authorization":
              "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
        },
      ),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return ReviewOrderPageModel.fromMap(response.data);
    } else if (response.statusCode == 409) {
      return null; // تم تقييم الطلب مسبقاً
    } else {
      return null; // أي خطأ آخر
    }
  } catch (_) {
    return null;
  }
}

Future<OrderModel> fetchOrder(int id) async {
  final token = servicelocator.get<SharedPreferences>().getString('token');

  Response response = await Dio().get(
    "http://192.168.1.109:8000/api/order/$id",
    options: Options(headers: {"Authorization": "Bearer $token"}),
  );

  if (response.statusCode == 200) {
    return OrderModel.fromMap(response.data);
  } else {
    throw Exception("Failed to fetch order");
  }
}









// import 'dart:convert';
// import 'package:dio/dio.dart';
// import 'package:project1/confige/service_locater.dart';
// import 'package:project1/model/review_order_page_model.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// Future<ReviewOrderPageModel?> Revieworder(
//     ReviewOrderPageModel review, int orderId) async {
//   try {
//     Dio dio = Dio();
//     final token = servicelocator.get<SharedPreferences>().getString('token');

//     final dataToSend = {
//       "rating": review.rating,
//       "order_id": orderId,
//     };

//     print("📤 Sending JSON: ${json.encode(dataToSend)}");

//     Response response = await dio.post(
//       "http://192.168.1.109:8000/api/order/feedback/$orderId",
//       queryParameters: {
//         "rating": review.rating,
//       },
//       options: Options(headers: {"Authorization": "Bearer $token"}),
//     );

//     print("📥 Response status: ${response.statusCode}");
//     print("📥 Response data: ${response.data}");

//     if (response.statusCode == 201 || response.statusCode == 200) {
//       return ReviewOrderPageModel.fromMap(response.data);
//     } else if (response.statusCode == 409) {
//       print("⚠️ هذا الطلب تم تقييمه مسبقاً أو لا يمكن تقييمه حالياً");
//       return null;
//     } else {
//       print("❌ Failed to create feedback. Status: ${response.statusCode}");
//       return null;
//     }
//   } catch (e) {
//     print("❌ Exception caught: $e");
//     return null;
//   }
// }

// // دالة لجلب الطلب من السيرفر مع الـ ID الصحيح
// Future<OrderModel> fetchOrder(int id) async {
//   Dio dio = Dio();
//   final token = servicelocator.get<SharedPreferences>().getString('token');

//   Response response = await dio.get(
//     "http://192.168.1.109:8000/api/order/$id",
//     options: Options(headers: {"Authorization": "Bearer $token"}),
//   );

//   if (response.statusCode == 200) {
//     return OrderModel.fromMap(response.data);
//   } else {
//     throw Exception("Failed to fetch order");
//   }
// }
