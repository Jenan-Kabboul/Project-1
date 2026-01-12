
import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/get_confirm_reservation_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<ConfirmReservationModel>> getcancelledreservation() async {
  try {
    Dio dio = Dio();
    Response response = await dio.get(
      "${ApiConstants.baseUrl}/reservations/history/canceled",
      options: Options(
        headers: {
          "Authorization":
              "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
        },
      ),
    );
    List<ConfirmReservationModel> canceled = List.generate(
      response.data['canceled Reservation'].length,
      (index) => ConfirmReservationModel.fromMap(
        response.data['canceled Reservation'][index],
      ),
    );
    print(canceled.length);
    return canceled;
  } catch (e) {
    print("Error: $e");
    throw e;
  }
}
