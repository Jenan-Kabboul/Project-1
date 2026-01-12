import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/get_categories_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<CategoriesModel>> getCategories() async {
  try {
    Dio dio = Dio();
    Response response = await dio.get(
      "${ApiConstants.baseUrl}/menu/categories",
      options: Options(
        headers: {
          "Authorization":
              "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
        },
      ),
    );
    List<CategoriesModel> categories = List.generate(
      response.data['menu_categories'].length,
      (index) => CategoriesModel.fromMap(
        response.data['menu_categories'][index],
      ),
    );
    print(categories.length);
    return categories;
  } catch (e) {
    print("Error: $e");
    throw e;
  }
}
