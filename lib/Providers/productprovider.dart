import 'package:final_demo/Models/productmodel.dart';
import 'package:final_demo/Services/productservice.dart';
import 'package:flutter/foundation.dart';

class Productprovider extends ChangeNotifier
{
 Products ?productmodel;
 Future<void>GetProducts()async{
  productmodel=await Productservice.getproducts();
  notifyListeners();
 }
}