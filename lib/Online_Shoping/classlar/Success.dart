import 'package:flutter/material.dart';

import 'Sign_ln.dart';

class Success extends StatelessWidget {
  const Success({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD9A98F),
      appBar: AppBar(
        backgroundColor: Color(0xFFD9A98F),
        toolbarHeight: 60,
        automaticallyImplyLeading: false,
        title: Align(
          alignment: Alignment.centerLeft,
          child: Row(
            children: [
              GestureDetector(
                child: Icon(Icons.arrow_back_ios, size: 22),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              Text(
                "Back",
                style: TextStyle(fontWeight: FontWeight.w300, fontSize: 18),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 10,right: 10,bottom: 10),
            child: Text(
              "New Password",
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold,color: Colors.indigo),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(textAlign: TextAlign.center,
                "You successfully reset your password\nPlease use your new password to sign in",
                style: TextStyle(fontSize: 18, color: Colors.indigo),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(50),
                child: SizedBox(
                  height: 60,
                  width: 270,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>SignLn()));
                    },
                    child: Text("Sing In"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
