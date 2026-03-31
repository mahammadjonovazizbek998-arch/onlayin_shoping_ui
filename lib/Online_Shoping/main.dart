

import 'package:flutter/material.dart';


import 'classlar/Sign_ln.dart';
import 'classlar/Welcome.dart';
import 'classlar/parket/Checkout_Order_Placed.dart';
import 'classlar/parket/Checkout_Payment_Method.dart';
import 'classlar/parket/Chekout_Shipping_Adress.dart';


void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Welcome()
    );
  }
}
