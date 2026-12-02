import 'package:final_demo/Models/cartmodel.dart';
import 'package:final_demo/Services/cartservice.dart';
import 'package:flutter/foundation.dart';

class Cartprovider extends ChangeNotifier
{
 Carts ?datamodel;
 Future<void>GetCarts() async{
  datamodel=await Cartservice.getcarts();
  notifyListeners();
 }
 Future<void>AddCart({
  required int productid,
  required int quantity
 })
 async{
   await Cartservice.addcart(productid: productid, quantity: quantity);
   notifyListeners();
 }
 Future<void>UpdateCart({
  required int cartid,
  required int quantity
 })
 async{
  await Cartservice.updatecart(cartid: cartid, quantity: quantity=1);
  notifyListeners();
 }
 Future<void>DeleteCart({
  required int cartid,
 })
 async{
  await Cartservice.delete(cartid: cartid);
  notifyListeners();
 }
 Future<void>increase({
  required int cartid,
  required int quantity
 })
 async{
  await UpdateCart(cartid:cartid , quantity: quantity+1);
  notifyListeners();
 }
 Future<void>decrease({
  required int cartid,
  required int quantity,
 })
 async{
  if(quantity>1){
    await UpdateCart(cartid: cartid, quantity: quantity-1);
  }
  else{
    await DeleteCart(cartid: cartid);
  }
 }
}