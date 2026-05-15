import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:internshala_project/screens/login_screen.dart';

Future<void> signup(TextEditingController emailcontroller,
    TextEditingController passcontroller, BuildContext context) async {
  try {
    UserCredential userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
            email: emailcontroller.text.trim(),
            password: passcontroller.text.trim());
    await userCredential.user!.sendEmailVerification();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text("Account created successfully"),
      backgroundColor: Colors.green,
    ));
    Future.delayed(Duration(seconds: 2), () {
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return Login_page();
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
