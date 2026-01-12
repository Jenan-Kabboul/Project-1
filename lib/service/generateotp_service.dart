import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<Map<String, dynamic>> GenerateOTP(String orderId, String qrCodeText) async {
  try {
    Dio dio = Dio();
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");

    if (token == null) return {'success': false, 'message': 'No token found'};
    
    print("➡️ URL: ${ApiConstants.baseUrl}/order/confirm_by_qr/$orderId");
    print("➡️ Params: order_id=$orderId, qr_code_text=$qrCodeText");
    print("➡️ Token: $token");

    final response = await dio.post(
      "http://192.168.1.104:8000/api/order/confirm_by_qr/$orderId",
      queryParameters: {
        "order_id": orderId,
        "qr_code_text": qrCodeText,
      },
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      ),
    );

    print("✅ Response Data: ${response.data}");
    print("✅ Status: ${response.statusCode}");
    
    return {
      'success': response.statusCode == 200,
      'data': response.data,
      'statusCode': response.statusCode
    };
  } on DioException catch (e) {
    print("❌ DioException: ${e.response?.data}");
    return {
      'success': false,
      'message': e.response?.data?['message'] ?? 'Dio error occurred',
      'statusCode': e.response?.statusCode
    };
  } catch (e) {
    print("❌ Error GenerateOTP: $e");
    return {'success': false, 'message': e.toString()};
  }
}



// Future<String> GenerateOTP(String orderId, String tableId) async {
//   try {
//     Dio dio = Dio();

//     final response = await dio.post(
//       "${ApiConstants.baseUrl}/order/confirm_by_qr/$orderId",
//       queryParameters: {
//         "qr_code_text": qrCodeText,
//       },
//     );

//     print("Sending POST to /confirm_by_qr/$orderId with table_id=$tableId");

//     if (response.statusCode == 200) {
//       final message = response.data["message"] ?? "تم التأكيد بنجاح";
//       return message;
//     } else {
//       print(response.data);
//       print(response.statusCode);
//       print(response.data);

//       throw Exception(
//           "Failed to create reservation. Status: ${response.statusCode}");
//     }
//     // return response.data["message"] ?? "تم التأكيد بنجاح";
//   } catch (e) {
//     return "Error: $e";
//   }
// }
