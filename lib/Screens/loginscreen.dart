import 'package:final_demo/Providers/authprovider.dart';
import 'package:final_demo/Screens/productscreen.dart';
import 'package:final_demo/Wedgets/textfielditem.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class Loginscreen extends StatelessWidget {
  Loginscreen({super.key});
  final emailcontroller = TextEditingController();
  final passwordcotroller = TextEditingController();
  final formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var providerobject = context.read<Authprovider>();
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Center(
          child: Form(
            key: formkey,
            child: Column(
              mainAxisAlignment: .center,
              children: [
                SizedBox(height: 40),
                Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: .bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 20),
                Textfielditem(
                  controller: emailcontroller,
                  lable: "email..",
                  prefixIcon: Icon(Icons.email),
                  validator: (value) {
                    if (value == null ||
                        value.isEmpty ||
                        !value.contains("@")) {
                      return "enter valid email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                Textfielditem(
                  controller: passwordcotroller,
                  lable: "password...",
                  prefixIcon: Icon(Icons.lock),
                  validator: (value) {
                    if (value == null || value.isEmpty || value.length < 8) {
                      return "enter valid password";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 28, 65, 95),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(20),
                    ),
                    minimumSize: Size(300, 70),
                  ),
                  onPressed: () async {
                    if (formkey.currentState!.validate()) {
                      await providerobject.userlogin(
                        email: emailcontroller.text,
                        password: passwordcotroller.text,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(providerobject.auth?.message ?? ""),
                        ),
                      );
                      if (providerobject.auth?.status == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Productscreen(),
                          ),
                        );
                      }
                    }
                  },
                  child: Text(
                    "Signup",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: .bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
