import 'package:final_demo/Providers/productprovider.dart';
import 'package:final_demo/Screens/cartscreen.dart';
import 'package:final_demo/Wedgets/productitem.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class Productscreen extends StatelessWidget {
  Productscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 25, 53, 75),
        title: Center(
          child: Text(
            "Shopping",
            style: TextStyle(
              fontSize: 30,
              fontWeight: .bold,
              color: Colors.white,
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Cartscreen()),
              );
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: Consumer<Productprovider>(
        builder: (context, value, child) {
          final data = value.productmodel?.products;
          if (data == null) {
            value.GetProducts();
            return Center(
              child: CircularProgressIndicator(color: Colors.black),
            );
          }
          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
              childAspectRatio: 0.76,
            ),
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Productitem(product: data[index]);
            },
          );
        },
      ),
    );
  }
}
