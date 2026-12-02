import 'package:dio/dio.dart';
import 'package:final_demo/Models/authmodel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Authservice {
  static Dio dio = Dio();
  static Future<Authmodel> login({
    required String password,
    required String email,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/login",
        data: {"password":password,"email":email}
      );
      Authmodel model = Authmodel.fromjson(response.data);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", model.data!["token"]);
      return model;
    } on DioException catch (dioerrror) {
      throw Exception(dioerrror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }

  static Future<Authmodel> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/register",
        data: {"name":name,"email":email,"password":password,"phone":phone}
        ,
      );
      return Authmodel.fromjson(response.data);
    } on DioException catch (dioerrror) {
      throw Exception(dioerrror.toString());
    }catch(othererror){
      throw Exception(othererror.toString());
    }
  }
}
