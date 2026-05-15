import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class My_Button2 extends StatelessWidget {
  Widget? myWidget;
  VoidCallback? onpressed;

  Color? foregroundColour;
  Color OutlineColour;
  My_Button2(
      {required this.myWidget,
      required this.onpressed,
      required this.foregroundColour,
      this.OutlineColour = Colors.transparent});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.75,
      height: 55,
      child: ElevatedButton(
          onPressed: onpressed,
          style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: foregroundColour,
              side: BorderSide(color: OutlineColour, width: 2),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15))),
          child: myWidget),
    );
  }
}
//Color(0xff376d6b),
