import 'package:flutter/material.dart';

import 'Sign_ln.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Image.asset("assets/fon1.png", fit: BoxFit.cover),
          ),
          Positioned(
            top: 190,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "ShOPING",

                  style: TextStyle(
                    color: Colors.indigo,
                    fontSize: 50,letterSpacing: 15,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 300,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Amazing shopping",
                  style: TextStyle(
                    color: Colors.indigo,
                    fontSize: 35,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 350,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Experinece anew way",
                  style: TextStyle(
                    color: Colors.indigo,
                    fontSize: 23,
                    fontWeight: FontWeight.w100,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 385,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "of shopping",
                  style: TextStyle(
                    color: Colors.indigo,
                    fontSize: 23,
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
                      "Explore",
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
