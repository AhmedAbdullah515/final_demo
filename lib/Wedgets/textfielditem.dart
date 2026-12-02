import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Textfielditem extends StatelessWidget {
  final TextEditingController controller;
  final String lable;
  final Icon prefixIcon;
  final Icon ?sufixIcon;
  final bool obsecure;
  final String? Function(String?)? validator;
  Textfielditem({super.key, required this.controller, required this.lable, required this.prefixIcon, this.sufixIcon,  this.obsecure=false, required this.validator});


  @override
  Widget build(BuildContext context) 
  {
    return SizedBox(
      width: 350,
      child: Card(
        elevation: 10,
        child:  TextFormField(
          
          controller: controller,
          obscureText: obsecure,
          validator: validator,
          decoration: InputDecoration(
            label: Text(lable,style: TextStyle(fontSize: 20,color: Colors.black),),
            prefixIcon: prefixIcon,
            suffixIcon: sufixIcon,
            filled: true,
            fillColor: const Color.fromARGB(255, 195, 203, 209),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))
          ),
        ),
      ),
    );
  }
}