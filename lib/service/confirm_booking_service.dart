
import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:shared_preferences/shared_preferences.dart';

  Future<bool> confirmbooking(int id)async{

try {
   Dio dio = Dio();
    Response response = await dio.post(
      "${ApiConstants.baseUrl}/reservations/confirmed/${id}",
      options: Options(
        headers: {
          "Authorization":
              "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
        },
      ),
    );
     if (response.statusCode == 200) {
      print("Confirm Booking successfully!!");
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



//      final token = await SharedPrefs.getToken() ?? '';
// try {
//   Dio req =  Dio() ;
//   Response res = await req.post("$baseURL/volunteer_request/add",
//   data: model.toJson(),
//   options: Options(
//     headers: {"Authorization": "Bearer $token"}
//   ))
//   ;

//   if (res.statusCode == 200 || res.statusCode == 201) {
//         print("Request submitted successfully");
//       } else {
//         print("Error: ${res.statusCode} - ${res.statusMessage}");
//       }
// } on DioException catch (e) {
//   print("Dio Error: ${e.message}");
// }

