import 'package:flutter/material.dart';

import '../LIstlar/Royxatdan otish/Sing_list.dart';
import 'Password_Resset.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  late TextEditingController email;

  String? errorEmail;

  String xatolik = "Ro'yxatdan o'tilmagan";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    email = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    email.dispose();
  }

  void Sing(){
    setState(() {
      if (email.text.trim().isNotEmpty) {
        errorEmail=null;
        bool izla=false;
        for (int i = 0; i < Royxat.length; i++) {
          if (email.text == Royxat[i].email) {
            izla=true;
            print(Royxat[i]);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PasswordResset(index: i,)),
            );
            break;
          }
        }
        if(izla==false){
          email.clear();
        }
      } else {
        errorEmail = "Email qatori bush";
      }
    });
  }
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
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
               const Text(
                  "Password Reset",
                  style: TextStyle(
                    letterSpacing: 2,
                    color: Colors.indigo,
                    fontSize: 40,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              const  Text(
                  textAlign: TextAlign.center,
                  "Enter your email address. We'll send\na link to reset your password",
                  style: TextStyle(
                    color: Colors.indigo,
                    fontSize: 19,
                    fontWeight: FontWeight.w100,
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(left: 45,right: 45,top: 30,bottom: 40),
              child: TextField(
                controller: email,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'Email',
                  errorText: errorEmail,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 300,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () => Sing(),
                    child: Text("Send", style: TextStyle(fontSize: 18)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 60,)
          ],
        ),
      ),
    );
  }
}
