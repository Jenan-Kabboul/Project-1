import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/get_popular_food_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<PopularFoodModel>> getPopular() async {
  try {
    Dio dio = Dio();
    Response response = await dio.get(
      "${ApiConstants.baseUrl}/popular_ordered_items",
      options: Options(
        headers: {
          "Authorization":
              "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
        },
      ),
    );
    List<PopularFoodModel> popular = List.generate(
      response.data['items'].length,
      (index) => PopularFoodModel.fromMap(
        response.data['items'][index],
      ),
    );
    print(popular.length);
    return popular;
  } catch (e) {
    print("Error: $e");
    throw e;
  }
}
