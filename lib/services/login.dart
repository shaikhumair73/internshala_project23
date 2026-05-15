import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:internshala_project/screens/home_screen.dart';
import 'package:internshala_project/screens/login_screen.dart';

Future<void> login(TextEditingController emailcontroller,
    TextEditingController passcontroller, BuildContext context) async {
  try {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailcontroller.text.trim(),
        password: passcontroller.text.trim());
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text("login successfully"),
      backgroundColor: Colors.green,
    ));
    Future.delayed(Duration(seconds: 1), () {
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return Homepage();
      }));
    });
    print("account created");
    print("verification mail sent");
  } on FirebaseAuthException catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text("something went wrong"),
      backgroundColor: Colors.red,
    ));

    print(e.toString());
  }
}
