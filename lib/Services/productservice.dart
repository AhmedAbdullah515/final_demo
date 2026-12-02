import 'package:dio/dio.dart';
import 'package:final_demo/Models/productmodel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Productservice 
{
  static Dio dio=Dio();
  static Future<Products>getproducts()async{
    try{
      SharedPreferences prefs=await SharedPreferences.getInstance();
      var token=prefs.getString("token");
      Response response=await dio.get("https://e-shoppingapi.runasp.net/api/products",
      
      options: Options(headers: {"Authorization":"Bearer $token"})
      );
      return Products.fromjson(response.data);
    }on DioException catch(dioerror){
      throw Exception(dioerror.message);
    }catch(othererror){
      throw Exception(othererror.toString());
    }
  }
}