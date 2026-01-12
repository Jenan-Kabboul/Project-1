import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/details_page_model.dart';

import 'package:shared_preferences/shared_preferences.dart';

Future<MenuItem> getDetails(int id) async {
  try {
    Dio dio = Dio();

    final prefs = servicelocator.get<SharedPreferences>();
    final token = prefs.getString('token');

    final response = await dio.get(
      '${ApiConstants.baseUrl}/menu/item/$id/show',
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      ),
    );

    // طباعة البيانات للتحقق من السيرفر
    print('MenuItem Response: ${response.data}');

    // تحويل JSON إلى كائن MenuItem
    return MenuItem.fromJson(response.data);
  } catch (e) {
    print('Error fetching details: $e');
    throw Exception(e);
  }
}