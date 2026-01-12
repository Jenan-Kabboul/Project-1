import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/preview_reservation_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> previewReservation(PreviewReservationModel preview) async {
  try {
    Dio dio = Dio();

    // جلب التوكن
    final token = servicelocator.get<SharedPreferences>().getString('token');
    print("Token used: $token");

    // طباعة JSON المرسل
    print("Sending preview data: ${preview.toJson()}");

    final response = await dio.post(
      "${ApiConstants.baseUrl}/reservations/preview",
      data: {
        "date": preview.reservationDetails.date,
        "time": preview.reservationDetails.time,
        "customer_numbers": preview.reservationDetails.customerNumbers,
        "table_id": preview.reservationDetails.tableId,
        "table_number": preview.reservationDetails.tableNumber,
        "table_seats": preview.reservationDetails.tableSeats,
        "comment": preview.reservationDetails.comment ?? "",
      },
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
          // "Content-Type": "application/json",
          "Accept": "application/json",
        },
        validateStatus: (status) {
          // لا ترمي استثناء تلقائياً، فقط اطبع كل الحالات
          return true;
        },
      ),
    );

    // طباعة كل التفاصيل المستلمة
    print("Status code: ${response.statusCode}");
    print("Response headers: ${response.headers}");
    print("Response data: ${response.data}");

    if (response.statusCode == 200) {
      print("Request submitted successfully!");
    } else {
      throw Exception(
          "Failed to preview reservation. Status code: ${response.statusCode}");
    }
  } catch (e) {
    print("Exception caught: $e");
    rethrow;
  }
}


// class Volunteerrequestservice extends Baseservice {
//   Future<void>VolunteerRequestService(VolunteerRequestModel model)async{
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
// }
// }