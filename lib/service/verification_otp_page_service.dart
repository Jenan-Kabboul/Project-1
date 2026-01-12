


import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<bool> verifyOtp(String orderId, String otpcode) async{
  try {
    Dio dio=Dio();
    Response response =await dio.post("${ApiConstants.baseUrl}/order/verify_otp",
     queryParameters: {
        "order_id": orderId,
        "otp_code": otpcode,
      },
     options: Options(
        headers: {
          "Authorization":
              "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
        },
      ),
    );
    if (response.statusCode==200) {
      print("✅ Response Data: ${response.data}");
    print("✅ Status: ${response.statusCode}");
    return true;
    } else {
       throw Exception("Failed to create reservation. Status: ${response.statusCode}");
    }
  } catch (e) {
    print("Error removing item: $e");
    return false;
  }
}