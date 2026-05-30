import 'package:flutter/material.dart';

class Formfield extends StatefulWidget {
  TextEditingController controller;
  Icon icon;
  String labelName;
  Formfield({required this.controller , required this.icon , required this.labelName});

  @override
  State<Formfield> createState() => _FormfieldState();
}

class _FormfieldState extends State<Formfield> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller:widget.controller ,
      decoration: InputDecoration(
        suffixIcon: widget.icon,
        labelText: widget.labelName,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        )
      ),
      validator: (value) {
        if(value == null || value.isEmpty)
        {
          return "Please Full ${widget.labelName}";
        }
      },
    );
  }
}