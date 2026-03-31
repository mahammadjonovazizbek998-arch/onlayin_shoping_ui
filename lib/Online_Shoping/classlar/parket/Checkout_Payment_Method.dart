import 'dart:core';

import 'package:flutter/material.dart';
import 'package:untitled5/Online_Shoping/LIstlar/market/model.dart';

class CheckoutPaymentMethod extends StatefulWidget {
   Shopping shopping;
  double qiymat;
  CheckoutPaymentMethod({super.key,required this.qiymat,required this.shopping});

  @override
  State<CheckoutPaymentMethod> createState() => _CheckoutPaymentMethodState();
}

class _CheckoutPaymentMethodState extends State<CheckoutPaymentMethod> {
  late TextEditingController name;
  late TextEditingController Card_nomer;
  late TextEditingController expiry_date;
  late TextEditingController cvc;
  String? errorName;
  String? errorCard_Nomer;
  String? errorExpiry_data;
  String? errorCvc;

  @override
  void initState() {
    name = TextEditingController();
    Card_nomer = TextEditingController();
    expiry_date = TextEditingController();
    cvc = TextEditingController();
  }

  @override
  void dispose() {
    name.dispose();
    Card_nomer.dispose();
    expiry_date.dispose();
    cvc.dispose();
  }

  void Next() {
    setState(() {
      if (name.text.isNotEmpty &&
          Card_nomer.text.isNotEmpty &&
          expiry_date.text.isNotEmpty &&
          cvc.text.isNotEmpty) {
        if (Card_nomer.text.length == 16 && cvc.text.length == 3) {

        } else {
          if (Card_nomer.text.length == 16) {
            errorCard_Nomer = null;
          } else {
            errorCard_Nomer = "Card number maydoniga 16 elment kirtildai";
            Card_nomer.clear();
          }
          if (cvc.text.length == 3) {
            errorCvc = null;
          } else {
            errorCvc = "CVC maydoniga  3 elment kirting";
            cvc.clear();
          }
        }
      } else {
        if (name.text.isNotEmpty) {
          errorName = null;
        } else {
          errorName = "Name maydoni bosh";
        }
        if (Card_nomer.text.isNotEmpty) {
          errorCard_Nomer = null;
        } else {
          errorCard_Nomer = "Card number maydoni bosh";
        }
        if (expiry_date.text.isNotEmpty) {
          errorExpiry_data = null;
        } else {
          errorExpiry_data = "Expiry Date";
        }
        if (cvc.text.isNotEmpty) {
          errorCvc = null;
        } else {
          errorCvc = "Cvc maydoni bosh";
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: const EdgeInsets.only(left: 20, top: 10, bottom: 10),
              child: Text(
                "Payment Method",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
              ),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {},
                  child: Padding(
                    padding: EdgeInsets.only(top: 10, bottom: 10),
                    child: Card(
                      elevation: 10,
                      child: SizedBox(
                        height: 60,
                        width: 90,
                        child: Image(image: AssetImage("assets/img.png")),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Padding(
                    padding: EdgeInsets.only(top: 10, bottom: 10),
                    child: Card(
                      elevation: 10,
                      child: SizedBox(
                        height: 60,
                        width: 90,
                        child: Image(image: AssetImage("assets/im(2).png")),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Padding(
                    padding: EdgeInsets.only(top: 10, bottom: 10),
                    child: Card(
                      elevation: 10,
                      child: SizedBox(
                        height: 60,
                        width: 90,
                        child: Image(image: AssetImage("assets/img3.png")),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 20,
                top: 16,
                bottom: 10,
                right: 30,
              ),
              child: TextField(
                controller: name,
                keyboardType: TextInputType.streetAddress,
                decoration: InputDecoration(
                  labelText: "Name",
                  errorText: errorName,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 16, right: 30),
              child: TextField(
                controller: Card_nomer,
                keyboardType: TextInputType.datetime,
                maxLength: 16,
                decoration: InputDecoration(
                  labelText: "Card number",
                  errorText: errorCard_Nomer,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 30),
              child: TextField(
                controller: expiry_date,
                keyboardType: TextInputType.datetime,
                decoration: InputDecoration(
                  labelText: "Expiry Date",
                  errorText: errorExpiry_data,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 16, right: 30),
              child: TextField(
                controller: cvc,
                keyboardType: TextInputType.datetime,
                obscureText: true,
                maxLength: 3,
                decoration: InputDecoration(
                  labelText: "CVC",
                  errorText: errorCvc,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 20,
                top: 20,
                bottom: 10,
                right: 30,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 10,
                    width: 10,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.indigo,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Text(
                      "Set as your default payment method",
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 130),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 300,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () => Next(),
                    child: Text("Next", style: TextStyle(fontSize: 18)),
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
      ),
    );
  }
}
