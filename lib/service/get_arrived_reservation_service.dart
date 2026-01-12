
import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/get_confirm_reservation_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<ConfirmReservationModel>> getarrivedreservation() async {
  try {
    Dio dio = Dio();
    Response response = await dio.get(
      "${ApiConstants.baseUrl}/reservations/history/active",
      options: Options(
        headers: {
          "Authorization":
              "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
        },
      ),
    );
    List<ConfirmReservationModel> arrived = List.generate(
      response.data['active Reservation'].length,
      (index) => ConfirmReservationModel.fromMap(
        response.data['active Reservation'][index],
      ),
    );
    print(arrived.length);
    return arrived;
  } catch (e) {
    print("Error: $e");
    throw e;
  }
}
