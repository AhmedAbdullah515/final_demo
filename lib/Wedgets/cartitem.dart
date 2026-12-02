import 'package:final_demo/Models/cartmodel.dart';
import 'package:final_demo/Providers/cartprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Cartitem extends StatelessWidget {
  Cartmodel cart;
  Cartitem({required this.cart, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(20),
      ),
      elevation: 10,
      child: ListTile(
        leading: Image.network(
          cart.imageurl,
          width: 100,
          height: 100,
          fit: BoxFit.contain,
        ),
        title: Text(
          cart.productName,
          style: TextStyle(
            fontSize: 20,
            fontWeight: .bold,
            color: Colors.black,
          ),
        ),
        subtitle: Text(
          "${cart.price}",
          style: TextStyle(
            fontSize: 20,
            fontWeight: .bold,
            color: Colors.green,
          ),
        ),
        trailing: Row(
          children: [
            IconButton(
              onPressed: () async {
                await context.read<Cartprovider>().decrease(
                  cartid: cart.id,
                  quantity: cart.quantity,
                );
              },
              icon: Icon(Icons.remove, size: 10),
            ),
            SizedBox(width: 4),
            Text(
              "${cart.quantity}",
              style: TextStyle(
                fontSize: 10,
                fontWeight: .bold,
                color: Colors.black,
              ),
            ),
            SizedBox(width: 4),
            IconButton(
              onPressed: () async {
                await context.read<Cartprovider>().increase(
                  cartid: cart.id,
                  quantity: cart.quantity,
                );
              },
              icon: Icon(
                Icons.add
              ,size: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
