import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get_it/get_it.dart';
import 'package:project1/confige/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<bool> changePassword(
  String currentPassword,
  String newPassword,
  String confirmPassword,
) async {
  final prefs = GetIt.instance<SharedPreferences>();
  final token = prefs.getString('token') ?? '';

  if (token.isEmpty) {
    print("Token is empty!");
    return false;
  }

  final url = Uri.parse("${ApiConstants.baseUrl}/customer/change/password");

  final response = await http.post(
    url,
    headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    },
    body: jsonEncode({
      "current_password": currentPassword,
      "new_password": newPassword,
      "new_password_confirmation": confirmPassword,
    }),
  );

  print('Status code: ${response.statusCode}');
  print('Body: ${response.body}');

  return response.statusCode == 200;
}