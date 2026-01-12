
import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/sign_up_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<bool> SignUp(SignUpModel signUp) async {
  try {
    Dio dio = Dio();
    dio.options.headers['Accept'] = 'application/json';

    Response response = await dio.post(
      "${ApiConstants.baseUrl}/customer/register",
      data: signUp.toMap(),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final token = response.data['token'];
      final prefs = servicelocator.get<SharedPreferences>();
      prefs.setString('token', token);
      prefs.setString('user_name', response.data['user']['full_name']);
      prefs.setString('user_email', response.data['user']['email']);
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

