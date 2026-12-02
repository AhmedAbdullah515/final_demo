import 'package:final_demo/Providers/authprovider.dart';
import 'package:final_demo/Screens/loginscreen.dart';
import 'package:final_demo/Wedgets/textfielditem.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class Registerpage extends StatelessWidget {
  Registerpage({super.key});
  final namecontroller = TextEditingController();
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final phonecontroller = TextEditingController();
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
              mainAxisAlignment: .start,
              children: [
                SizedBox(height: 40),
                Icon(Icons.person_2_outlined, size: 40),
                SizedBox(height: 20),
                Textfielditem(
                  controller: namecontroller,
                  lable: "name...",
                  prefixIcon: Icon(Icons.person),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "enter valid name";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                Textfielditem(
                  controller: emailcontroller,
                  lable: "email...",
                  prefixIcon: Icon(Icons.email),
                  validator: (value) {
                    if (value == null || value.isEmpty || !value.contains('@')) {
                      return "enter valid email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                Textfielditem(
                  controller: passwordcontroller,
                  lable: "password...",
                  prefixIcon: Icon(Icons.lock),
                  validator: (value) {
                    if (value == null || value.isEmpty || value.length < 8) {
                      return "enter valid password";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                Textfielditem(
                  controller: phonecontroller,
                  lable: "phone...",
                  prefixIcon: Icon(Icons.phone),
                  validator: (value) {
                    if (value == null || value.isEmpty || value.length < 11) {
                      return "enter valid phone";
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
                      await providerobject.userregister(
                        name: namecontroller.text,
                        email: emailcontroller.text,
                        password: passwordcontroller.text,
                        phone: phonecontroller.text,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(providerobject.auth?.message ?? ""),
                        ),
                      );
                      if (providerobject.auth?.status == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Loginscreen()),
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
