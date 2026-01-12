

import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:shared_preferences/shared_preferences.dart';
 Future<bool> deletbooking(int id)async{

try {
   Dio dio = Dio();
    Response response = await dio.delete(
      "${ApiConstants.baseUrl}/reservations/cancel/$id",

      options: Options(
        headers: {
          "Authorization":
              "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
        },
      ),
    );
     if (response.statusCode == 200) {
      print("Deleted Booking successfully!!");
      return true;
    } else {
      throw Exception(
          "Failed to preview reservation. Status code: ${response.statusCode}");
    }
  } catch (e) {
    print("Exception caught: $e");
    return false;
  }
} 