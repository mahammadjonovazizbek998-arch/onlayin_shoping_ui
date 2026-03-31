import 'package:flutter/material.dart';

import 'Sign_ln.dart';

class SignUpaccountCreated extends StatefulWidget {
  const SignUpaccountCreated({super.key});

  @override
  State<SignUpaccountCreated> createState() => _SignUpaccountCreatedState();
}
class _SignUpaccountCreatedState extends State<SignUpaccountCreated> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: Stack(
      children: [
        SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Image.asset("assets/fon2.png", fit: BoxFit.cover),
        ),
        Positioned(
          top: 320,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Congratulations",
                style: TextStyle(letterSpacing: 3,
                  color: Colors.indigo,
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 378,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Your account has been",
                style: TextStyle(letterSpacing: 1,
                  color: Colors.indigo,
                  fontSize: 22,
                  fontWeight: FontWeight.w100,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 410,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "successfully created.",
                style: TextStyle(
                  color: Colors.indigo,
                  fontSize: 22,
                  fontWeight: FontWeight.w100,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 100,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 60,
                width: 300,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>SignLn()));
                  },
                  child: Text(
                    "Singn In",
                    style: TextStyle(color: Colors.white, fontSize: 25),
                  ),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo,
                      shape: RoundedRectangleBorder(borderRadius:BorderRadiusGeometry.circular(10))),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
    );
  }
}
