import 'package:final_demo/Models/productmodel.dart';
import 'package:final_demo/Providers/cartprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Productitem extends StatelessWidget {
  Productmodel product;
  Productitem({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          SizedBox(
            height: 400,
            width: double.infinity,
            child: Image.network(
              product.imageurl,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.broken_image, size: 100);
              },
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                Text(
                  product.name,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: .bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 7),
                Text(product.description, style: TextStyle(fontSize: 10)),
                SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      "${product.price}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: .bold,
                        color: Colors.green,
                      ),
                    ),
                    SizedBox(width: 20),
                    Container(
                      color: Colors.deepPurpleAccent,
                      child: IconButton(
                        onPressed: ()async {
                          await context.read<Cartprovider>().AddCart(productid: product.id, quantity: 1);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("product Added Successfully!"))
                          );
                        },
                        icon: Icon(Icons.shopping_cart, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
