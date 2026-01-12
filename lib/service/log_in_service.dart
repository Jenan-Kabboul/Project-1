

import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/log_in_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

String token = "";
Future<bool> LogIn(LogInModel login) async {
  try {
    Dio dio = Dio();
    dio.options.headers['Accept'] = 'application/json';

    Response response = await dio.post(
      "${ApiConstants.baseUrl}/login",
      data: login.toMap(),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final token = response.data['token'];
      final prefs = servicelocator.get<SharedPreferences>();
      prefs.setString('token', token);
      return true;
    } else {
      print("Error: ${response.data}");
      return false;
    }
  } on DioException catch (e) {
    if (e.response != null) {
      print("Dio Error Response Data: ${e.response?.data}");
    } else {
      print("Dio Error: $e");
    }
    return false;
  } catch (e) {
    print("Exception: $e");
    return false;
  }
}
