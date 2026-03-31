import 'package:flutter/material.dart';

import '../LIstlar/Royxatdan otish/Sing__Up.dart';
import '../LIstlar/Royxatdan otish/Sing_list.dart';
import 'Sign_Up-Account_Created.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  late TextEditingController name;
  late TextEditingController email;
  late TextEditingController password;
  late TextEditingController confirm_password;
  String? errorName;
  String? errorEmail;
  String? errorPassword;
  String? errorConfirm_password;
  String parol = "Password Confir_passwordga mos emas";

  @override
  void initState() {
    name = TextEditingController();
    email = TextEditingController();
    password = TextEditingController();
    confirm_password = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    confirm_password.dispose();
  }

  void Sign() {
    setState(() {
      if (email.text.trim().isNotEmpty &&
          name.text.trim().isNotEmpty &&
          password.text.trim().isNotEmpty &&
          confirm_password.text.trim().isNotEmpty) {
        if (password.text.trim() == confirm_password.text.trim()) {
          Sing__up sing__up = Sing__up(
            name: name.text,
            email: email.text,
            password: password.text,
            confirm_password: confirm_password.text,
          );
          Royxat.add(sing__up);
          errorConfirm_password = null;
          errorPassword = null;
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SignUpaccountCreated()),
          );
        } else {
          errorConfirm_password = parol;
          errorPassword = parol;
        }
      } else {
        if (email.text.trim().isEmpty) {
          errorEmail = "Email maydoni bosh";
        } else {
          errorEmail = null;
        }
        if (name.text.trim().isEmpty) {
          errorName = "Name maydoni bosh";
        } else {
          errorName = null;
        }
        if (password.text.trim().isEmpty) {
          errorPassword = "Password maydoni bosh";
        } else {
          errorPassword = null;
        }
        if (confirm_password.text.trim().isEmpty) {
          errorConfirm_password = "Confirm password maydoni bosh";
        } else {
          errorEmail = null;
        }
      }
    });
  }
  bool korin1=true;
  bool korin2=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD9A98F),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 150),
            Row(
              children: [
                SizedBox(width: 40),
                Text(
                  "Sign Up",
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
                    controller: name,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      labelText: 'Name',
                      errorText: errorName,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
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
            SizedBox(height: 20),
            Row(
              children: [
                SizedBox(width: 40),
                SizedBox(
                  width: 300,
                  height: 60,
                  child: TextField(
                    controller: password,
                    keyboardType: TextInputType.name,
                    obscureText: korin2,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      errorText: errorPassword,
                      suffixIcon: IconButton(onPressed: (){
                        setState(() {
                          korin2=(korin2==true)?false:true;
                        });
                      }, icon:Icon( (korin2==true)?Icons.visibility:Icons.visibility_off_outlined),),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                SizedBox(width: 40),
                SizedBox(
                  width: 300,
                  height: 60,
                  child: TextField(
                    obscureText: korin1,
                    controller: confirm_password,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: 'Confirm password',
                      errorText: errorConfirm_password,
                      suffixIcon: IconButton(onPressed: (){
                        setState(() {
                          korin1=(korin1==true)?false:true;
                        });
                      }, icon:Icon( (korin1==true)?Icons.visibility:Icons.visibility_off_outlined),),

                    ),

                  ),
                ),
              ],
            ),
            SizedBox(height: 60),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 300,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () => Sign(),
                    child: Text("Sign Up", style: TextStyle(fontSize: 18)),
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
          ],
        ),
      ),
    );
  }
}
