import 'package:flutter/material.dart';
import 'package:internshala_project/screens/login_screen.dart';
import 'package:internshala_project/services/signup.dart';
import 'package:internshala_project/widgets/costum_button.dart';
import 'package:internshala_project/widgets/google_button.dart';
import 'package:internshala_project/widgets/textfeild.dart';

class signup_page extends StatelessWidget {
  var namecontroller = TextEditingController();
  var email_controller = TextEditingController();
  var pass_controller = TextEditingController();
  List<Color> mycolor = [
    Color(0xff2e8b82),
    Color(0xff1f7d74),
    Color(0xff0f6b63),
  ];

  // const Login_page({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              height: height * 0.2,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Color(0xff2e8b82),
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(35),
                      bottomRight: Radius.circular(35))),
            ),
            Container(
              margin: EdgeInsets.only(top: 65),
              height: height,
              //padding: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30)),
                  boxShadow: [
                    BoxShadow(color: Colors.black87, blurRadius: 10)
                  ]),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: height * 0.02,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 25.0),
                    child: Text(
                      "Lets Get Started",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 30,
                          color: Color(0xff376d6b)),
                    ),
                  ),
                  SizedBox(
                    height: height * 0.019,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 25.0),
                    child: Text(
                      "create an account to get all features",
                      style: TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                  ),
                  SizedBox(
                    height: height * 0.019,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 15.0, right: 15),
                    child: MyTextFeild(
                        controller: namecontroller,
                        hintText: " enter your full name ",
                        icon: Icon(Icons.email)),
                  ),
                  SizedBox(
                    height: height * 0.019,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 15.0, right: 15),
                    child: MyTextFeild(
                        controller: email_controller,
                        hintText: " enter your email ",
                        icon: Icon(Icons.email)),
                  ),
                  SizedBox(
                    height: height * 0.019,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 15.0, right: 15),
                    child: MyTextFeild(
                        controller: pass_controller,
                        hintText: " enter your password",
                        icon: Icon(Icons.lock)),
                  ),
                  SizedBox(
                    height: height * 0.019,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 15.0, right: 15),
                    child: MyTextFeild(
                        controller: pass_controller,
                        hintText: " enter your confirm  password",
                        icon: Icon(Icons.lock)),
                  ),
                  SizedBox(
                    height: height * 0.019,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 18.0),
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        "forgot password?",
                        style: TextStyle(fontSize: 14, color: Colors.black87),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: height * 0.04,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 50.0),
                    child: My_Button(
                        gradientColors: mycolor,
                        foregroundColour: Colors.white,
                        myWidget: Text(
                          "sigh up",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        onpressed: () {
                          signup(email_controller, pass_controller, context);
                        }),
                  ),
                  SizedBox(
                    height: height * 0.04,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 50.0),
                    child: My_Button2(
                        OutlineColour: Color(0xff376d6b),
                        foregroundColour: Color(0xff376d6b),
                        myWidget: Row(
                          children: [
                            Image.asset(
                              "assets/images/gsymbol.jfif",
                              width: 30,
                              height: 30,
                            ),
                            SizedBox(
                              width: width * 0.05,
                            ),
                            Text("sign up with google")
                          ],
                        ),
                        onpressed: () {}),
                  ),
                  SizedBox(
                    height: height * 0.01,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 58.0),
                    child: Row(
                      children: [
                        Text(
                          "already have an Account?",
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
                              return Login_page();
                            }));
                          },
                          child: Text(
                            "sign in here",
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Color(0xff376d6b)),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
