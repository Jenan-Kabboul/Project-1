import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<bool> makeitarrived(int id) async {
  try {
    Dio dio = Dio();
    Response response = await dio.post(
      "${ApiConstants.baseUrl}/reservations/make_as_arrived/${id}",
      options: Options(
        headers: {
          "Authorization":
              "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
        },
      ),
    );
    if (response.statusCode == 200) {
      print(response.data);
      return true;
    } else {
      return false;
    }
  } catch (e) {
    print("Exception: $e");
    return false;
  }
}
