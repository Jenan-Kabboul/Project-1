import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/get_confirm_reservation_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<ConfirmReservationModel>> getcompletedreservation() async {
  try {
    Dio dio = Dio();
    Response response = await dio.get(
      "${ApiConstants.baseUrl}/reservations/history/completed",
     
      options: Options(
        headers: {
          "Authorization":
              "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
        },
      ),
    );
    List<ConfirmReservationModel> completed = List.generate(
      response.data['completed Reservation'].length,
      (index) => ConfirmReservationModel.fromMap(
        response.data['completed Reservation'][index],
      ),
    );
    print(completed.length);
    return completed;
  } catch (e) {
    print("Error: $e");
    throw e;
  }
}
