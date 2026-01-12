import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/profile_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ProfileModel> getUserprofile() async {
  Dio dio = Dio();
  try {
    Response response = await dio.get(
      '${ApiConstants.baseUrl}/customer/profile',
      options: Options(headers: {
        "Authorization":
            "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}",
      }),
    );
    print(response.data);
    ProfileModel result = ProfileModel.fromMap(response.data['user']);
    return result;
  } catch (e) {
    print(e);
    throw e;
  }
}

Future<ProfileModel> updateUserProfile({
  required String fullName,
  required String email,
  required String phone,
}) async {
  Dio dio = Dio();
  try {
    final token =
        servicelocator.get<SharedPreferences>().getString('token') ?? '';

    Response response = await dio.post(
      '${ApiConstants.baseUrl}/customer/update/profile',
      data: {
        'full_name': fullName,
        'email': email,
        'phone': phone,
      },
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
        },
      ),
    );

    print( response.data);
    ProfileModel result = ProfileModel.fromMap(response.data['user']);
    return result;
  } catch (e) {
    print("$e");
    throw e;
  }
}