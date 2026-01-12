import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<bool> logout() async {
  try {
    final prefs = servicelocator.get<SharedPreferences>();
    String? token = prefs.getString('token');

    Dio dio = Dio();
    Response response = await dio.post(
      "${ApiConstants.baseUrl}/logout",
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
        },
      ),
    );

    // احذف التوكن فقط
    await prefs.remove('token');

    return true;
  } catch (e) {
    print(e);
    return false;
  }
}