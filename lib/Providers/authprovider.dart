import 'package:final_demo/Models/authmodel.dart';
import 'package:final_demo/Services/authservice.dart';
import 'package:flutter/foundation.dart';

class Authprovider extends ChangeNotifier {
  Authmodel? auth;
  Future<void> userlogin({
    required String email,
    required String password,
  }) async {
    auth = await Authservice.login(password: password, email: email);
    notifyListeners();
  }
  Future<void> userregister({
    required String name,
    required String email,
    required String password,
    required String phone
  })
  async{
    auth=await Authservice.register(name: name, email: email, phone: phone, password: password);
    notifyListeners();
  }
}
