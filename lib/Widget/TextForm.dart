import 'package:flutter/material.dart';

class Textform extends StatelessWidget {
  TextEditingController controller;
  String labelName;
  Icon icon;
  Textform({super.key , required this.controller , required this.labelName , required this.icon});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller:controller ,
      decoration: InputDecoration(
        labelText: labelName,
        icon: icon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15)
        ),
      ),
      validator: (value) {
        if(value == null || value.isEmpty)
        {
          return "Please Enter Your $labelName";
        }
        return null;
      },
    );
  }
}