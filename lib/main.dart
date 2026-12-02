import 'package:final_demo/Providers/authprovider.dart';
import 'package:final_demo/Providers/cartprovider.dart';
import 'package:final_demo/Providers/productprovider.dart';
import 'package:final_demo/Screens/productscreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context)=>Authprovider()),
        ChangeNotifierProvider(create: (context)=>Productprovider()),
        ChangeNotifierProvider(create: (context)=>Cartprovider())
      ],
      child:  MaterialApp(
        home: Productscreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
