import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/make_reservation_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

// غيّر نوع الدالة لترجع الـ response كاملاً
Future<Map<String, dynamic>> makeReservation(MakeReservationModel make) async {
  try {
    Dio dio = Dio();

    final token = servicelocator.get<SharedPreferences>().getString('token');
    print("Token used: $token");

    final response = await dio.post(
      "${ApiConstants.baseUrl}/reservations/make",
      data: {
        // لا ترسل id لأنه يُنشأ تلقائياً في السيرفر
        "date": make.reservation.date,
        "time": make.reservation.time,
        "customer_numbers": make.reservation.customerNumbers,
        "table_id": make.reservation.tableId,
      },
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
        validateStatus: (status) => true,
      ),
    );

    print("Status code: ${response.statusCode}");
    print("Response data: ${response.data}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      print("Reservation created successfully!");
      return response.data; // ارجع الـ response كاملاً
    } else {
      throw Exception("Failed to create reservation. Status: ${response.statusCode}");
    }
  } catch (e) {
    print("Exception caught: $e");
    rethrow;
  }
}