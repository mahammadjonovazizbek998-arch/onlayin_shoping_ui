import 'package:flutter/material.dart';

import '../LIstlar/Royxatdan otish/Sing_list.dart';
import 'Success.dart';

class NewPassword extends StatefulWidget {
  int index;

  NewPassword({super.key, required this.index});

  @override
  State<NewPassword> createState() => _NewPasswordState();
}

class _NewPasswordState extends State<NewPassword> {
  late TextEditingController New_Password;
  late TextEditingController Confirm_Password;
  String? errorNew_Password;
  String? errorConfirm_Password;
  String parol="Password Confir_passwordga mos emas";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Confirm_Password = TextEditingController();
    New_Password = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    New_Password.dispose();
    Confirm_Password.dispose();
  }

  void Sing() {
    setState(() {
      if (New_Password.text.trim().isNotEmpty &&
          Confirm_Password.text.trim().isNotEmpty) {
        if (New_Password.text == Confirm_Password.text) {
          Royxat[widget.index].password = New_Password.text;
          Royxat[widget.index].confirm_password = Confirm_Password.text;
          New_Password.clear();
          Confirm_Password.clear();
          errorConfirm_Password=null;
          errorNew_Password=null;
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Success()));
        }else{
          errorNew_Password=parol;
          errorConfirm_Password=parol;
          New_Password.clear();
          Confirm_Password.clear();
        }
      } else {
        if (New_Password.text.trim().isEmpty) {
          errorNew_Password = "Email qatori bush";
        } else {
          errorNew_Password = null;
        }
        if (Confirm_Password.text.trim().isEmpty) {
          errorConfirm_Password = "Parol qatori bush";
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
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              SizedBox(width: 40),
              Text(
                "New Password",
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
                  controller: New_Password,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'New Password',
                    errorText: errorNew_Password,
                    suffixIcon:IconButton(onPressed: (){
                      setState(() {
                        korin1=(korin1==true)?false:true;
                      });
                    }, icon:Icon( (korin1==true)?Icons.visibility:Icons.visibility_off_outlined),),
                  ),
                  obscureText: korin1,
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
                  controller: Confirm_Password,
                  keyboardType: TextInputType.multiline,
                  decoration: InputDecoration(
                    labelText: 'Confirm Password',
                    errorText: errorConfirm_Password,
                    suffixIcon:IconButton(onPressed: (){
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
                  child: Text("Save", style: TextStyle(fontSize: 18)),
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
        ],
      ),
    );
  }
}
