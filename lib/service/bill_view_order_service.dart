import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/model/bill_view_order_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<BillViewOrderModel> getBillOrder(int id) async {
  try {
    Dio dio = Dio();
    Response response = await dio.get(
    
      "${ApiConstants.baseUrl}/order/ready/${id}",
      options: Options(
        headers: {
          "Authorization":
              "Bearer ${servicelocator.get<SharedPreferences>().getString('token')}"
        },
      ),
    );
    return BillViewOrderModel.fromJson(response.data);
  } catch (e) {
    print("Error: $e");
   throw e;
  }
}
