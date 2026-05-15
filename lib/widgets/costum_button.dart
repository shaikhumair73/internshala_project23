import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class My_Button extends StatelessWidget {
  Widget? myWidget;
  VoidCallback? onpressed;
  // Color buttoncolor1;
  // Color buttoncolor2;
  // Color buttoncolor3;
  List<Color>? gradientColors;
  Color? solidColor;
  Color? foregroundColour;
  Color OutlineColour;
  My_Button(
      {required this.myWidget,
      required this.onpressed,
      // this.buttoncolor1 = Colors.white,
      // this.buttoncolor2 = Colors.white,
      // this.buttoncolor3 = Colors.white,
      this.gradientColors,
      this.solidColor,
      required this.foregroundColour,
      this.OutlineColour = Colors.transparent});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.75,
      height: 55,
      decoration: BoxDecoration(
          color: solidColor,
          borderRadius: BorderRadius.circular(15),
          gradient: solidColor == null
              ? LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: gradientColors!)
              : null),
      child: ElevatedButton(
          onPressed: onpressed,
          style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              foregroundColor: foregroundColour,
              side: BorderSide(color: OutlineColour, width: 2),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15))),
          child: myWidget),
    );
  }
}
//Color(0xff376d6b),
