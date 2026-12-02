import 'package:final_demo/Providers/cartprovider.dart';
import 'package:final_demo/Wedgets/cartitem.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class Cartscreen extends StatelessWidget {
  Cartscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 25, 51, 72),
        title: Center(
          child: Text(
            "Your cart",
            style: TextStyle(
              fontSize: 40,
              fontWeight: .bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
      body: Consumer<Cartprovider>(
        builder: (context, value, child) 
        {
          final data = value.datamodel?.carts;
          if (data == null) 
          {
            value.GetCarts();
            return Center(
              child: Text(
                "No Products Added Yet",
                style: TextStyle(fontSize: 30, 
                fontWeight: .bold,
                ),
              ),
            );
          }
          return ListView.builder
          (
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Cartitem(cart: data[index]);
            },

          );
        },
      ),
    );
  }
}
