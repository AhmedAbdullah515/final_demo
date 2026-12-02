import 'package:dio/dio.dart';
import 'package:final_demo/Models/cartmodel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Cartservice {
  static Dio dio = Dio();
  static Future<Carts> getcarts() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      var token = prefs.getString("token");
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return Carts.fromjson(response.data);
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror)
     {
      throw Exception(othererror.toString());
    }
  }

  static Future<void> addcart({
    required int productid,
    required int quantity,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      var token = prefs.getString("token");
      await dio.post(
        "https://e-shoppingapi.runasp.net/api/Cart",
        data: {"ProductId": productid, "Quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }

  static Future<void> updatecart({
    required int cartid,
    required int quantity,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      var token = prefs.getString("token");
      await dio.put(
        "https://e-shoppingapi.runasp.net/api/Cart/$cartid",
        data: {"Quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      //  await getcarts();
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }

  static Future<void> delete({required int cartid}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      var token = prefs.getString("token");
      await dio.delete(
        "https://e-shoppingapi.runasp.net/api/Cart/$cartid",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      // await getcarts();
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }
}
