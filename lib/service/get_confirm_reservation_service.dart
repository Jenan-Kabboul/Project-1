import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/get_confirm_reservation_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<ConfirmReservationModel>> getconfirmreservation() async {
  try {
    Dio dio = Dio();
    Response response = await dio.get(
      "${ApiConstants.baseUrl}/reservations/history/confirmed",
      options: Options(
        headers: {
          "Authorization":
              "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
        },
      ),
    );
    List<ConfirmReservationModel> confirmbooking = List.generate(
      response.data['confirmed Reservation'].length,
      (index) => ConfirmReservationModel.fromMap(
        response.data['confirmed Reservation'][index],
      ),
    );
    print(confirmbooking.length);
    return confirmbooking;
  } catch (e) {
    print("Error: $e");
    throw e;
  }
}
