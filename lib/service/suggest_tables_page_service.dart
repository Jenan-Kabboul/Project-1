import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/suggest_tables_page_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<SuggestTablesPageModel> suggesttables(
    DateTime date, TimeOfDay time, int numberOfPersons) async {
  try {
    Dio dio = Dio();
    final formattedDate = '${date.year}-${date.month}-${date.day}';
    final formattedTime = _formatTime(time);
    Response response = await dio.post(
      "${ApiConstants.baseUrl}/reservations/suggest_tables?date=${date}&time=${time} PM&customer_numbers=${numberOfPersons}",
      queryParameters: {
        'date': formattedDate,
        'time': formattedTime,
        'customer_numbers': numberOfPersons,
      },
      options: Options(
        headers: {
          "Authorization":
              "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
        },
      ),
    );
    if (response.statusCode == 200) {
      print('Sending request with parameters:');
      print('Date: $formattedDate');
      print('Time: $formattedTime');
      print('Number of persons: $numberOfPersons');
      return SuggestTablesPageModel.fromJson(response.data);
    } else {
      throw Exception('Failed with status code: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Failed to book table: $e');
  }
}

String _formatTime(TimeOfDay time) {
  final hour = time.hourOfPeriod;
  final minute = time.minute.toString().padLeft(2, '0');
  final period = time.period == DayPeriod.am ? 'AM' : 'PM';
  return '$hour:$minute $period'; // مثال: "1:30 PM"
}
