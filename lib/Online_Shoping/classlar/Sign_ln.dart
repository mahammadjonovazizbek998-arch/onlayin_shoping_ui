import 'package:flutter/material.dart';
import 'package:untitled5/Online_Shoping/classlar/Sign_Up.dart';

import '../LIstlar/Royxatdan otish/Sing_list.dart';
import 'Forgot_Password.dart';
import 'Mahsulot/Product_list.dart';

class SignLn extends StatefulWidget {
  const SignLn({super.key});

  @override
  State<SignLn> createState() => _SignLnState();
}

class _SignLnState extends State<SignLn> {
  late TextEditingController email;
  late TextEditingController parol;
  String? errorEmail;
  String? errorparol;
  String xatolik = "Ro'yxatdan o'tilmagan";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    email = TextEditingController();
    parol = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    email.dispose();
    parol.dispose();
  }

  void Sing() {
    setState(() {
      if (email.text
          .trim()
          .isNotEmpty && parol.text
          .trim()
          .isNotEmpty) {
        bool izla = false;
        for (int i = 0; i < Royxat.length; i++) {
          if (email.text == Royxat[i].email &&
              parol.text == Royxat[i].password) {
            izla = true;
            print(Royxat[i]);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProductList()),
            );
            break;
          }
        }
        if (izla == false) {
          email.clear();
          parol.clear();
        }
      } else {
        if (email.text
            .trim()
            .isEmpty) {
          errorEmail = "Email qatori bush";
        } else {
          errorEmail = null;
        }
        if (parol.text
            .trim()
            .isEmpty) {
          errorparol = "Parol qatori bush";
        }
      }
    });
  }
  bool korin2=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD9A98F),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 160),
              Row(
                children: [
                  SizedBox(width: 40),
                  Text(
                    "Sign In",
                    style: TextStyle(fontSize: 35, color: Colors.indigo),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                children: [
                  SizedBox(width: 40),
                  SizedBox(
                    width: 300,
                    height: 60,
                    child: TextField(
                      controller: email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: 'Email',
                        errorText: errorEmail,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                children: [
                  SizedBox(width: 40),
                  SizedBox(
                    width: 300,
                    height: 60,
                    child: TextField(
                      controller: parol,
                      keyboardType: TextInputType.multiline,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        errorText: errorparol,
                        suffixIcon: IconButton(onPressed: (){
                          setState(() {
                            korin2=(korin2==true)?false:true;
                          });
                        }, icon:Icon( (korin2==true)?Icons.visibility:Icons.visibility_off_outlined),),
                      ),
                      obscureText: korin2,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 300,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () => Sing(),
                      child: Text("Sign IN", style: TextStyle(fontSize: 18)),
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
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 300,
                    height: 60,
                    child: OutlinedButton(
                      onPressed: () {},
                      child: Text(
                        "Sing in with Facebook",
                        style: TextStyle(fontSize: 18),
                      ),
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.indigo,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account?"),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignUp()),
                      );
                    },
                    child: Text(
                      "Sing Up",
                      style: TextStyle(color: Colors.indigo),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 130),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgotPassword()));
                    },
                    child: Text(
                      "Forgot password",
                      style: TextStyle(color: Colors.indigo, fontSize: 15),
                    ),
                  ),
                  SizedBox(width: 30),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
