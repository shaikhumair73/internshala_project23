import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyTextFeild extends StatelessWidget {
  TextEditingController? controller;
  String? hintText;
  Icon? icon;
  MyTextFeild(
      {required this.controller, required this.hintText, required this.icon});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return TextField(
      style: TextStyle(color: Color(0xff427d7b)),
      controller: controller,
      decoration: InputDecoration(
          //iconColor: Color(0xff427d7b),
          prefixIconColor: Color(0xff427d7b),
          hintStyle: TextStyle(color: Color(0xff427d7b)),
          hintText: hintText,
          prefixIcon: icon,
          filled: true,
          fillColor: Color(0xfff3f7f6),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(color: Color(0xff427d7b))),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none)),
    );
  }
}
//Color(0xfff0f6f6),
