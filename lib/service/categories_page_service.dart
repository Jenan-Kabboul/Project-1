import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/categories_page_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<CategoriesPageModel>> getAllCategories(String id) async {
  try {
    Dio dio = Dio();
    Response response = await dio.get(
      "${ApiConstants.baseUrl}/menu/category/${id}/items",
      options: Options(
        headers: {
          "Authorization":
              "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
        },
      ),
    );
    print("Token: ${servicelocator.get<SharedPreferences>().getString('token')}");

    List<CategoriesPageModel> categories_page = [];
    List menuItems = response.data['menu_items'];

    for (var i = 0; i < menuItems.length; i++) {
      CategoriesPageModel categoriesPageModel =
          CategoriesPageModel.fromMap(menuItems[i]);
      categories_page.add(categoriesPageModel);
    }

    return categories_page;
  } catch (e) {
    print("Error: $e");
    return [];
  }
}




// Future<List<CategoriesPageModel>> getAllCategories(String id) async {
//   try {
//     Dio dio = Dio();
//     Response response = await dio.get(
//       "http://localhost:8000/api/menu/category/$id/items",
//       options: Options(headers: {
//         "Authorization":
//             "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
//       }),
//     );

//     return (response.data['menu_items'] as List)
//         .map((item) => CategoriesPageModel.fromMap(item))
//         .toList();
//   } catch (e) {
//     print("Error: $e");
//     return [];
//   }
// }

