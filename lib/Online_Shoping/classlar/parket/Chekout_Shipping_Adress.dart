import 'package:flutter/material.dart';
import 'package:untitled5/Online_Shoping/LIstlar/market/model.dart';

import '../../LIstlar/market/listlar.dart';
import 'Checkout_Payment_Method.dart';

class ChekoutShippingAdress extends StatefulWidget {
  double qiymat;
   ChekoutShippingAdress({super.key,required this.qiymat});

  @override
  State<ChekoutShippingAdress> createState() => _ChekoutShippingAdressState();
}

class _ChekoutShippingAdressState extends State<ChekoutShippingAdress> {
  late TextEditingController country;
  late TextEditingController town_city;
  late TextEditingController postcode;
  late TextEditingController street;
  String? erorContry;
  String? erortown_city;
  String? erorpostcode;
  String? erorstreet;

  @override
  void initState() {
    country = TextEditingController();
    town_city = TextEditingController();
    postcode = TextEditingController();
    street = TextEditingController();
  }

  @override
  void dispose() {
    country.dispose();
    town_city.dispose();
    postcode.dispose();
    street.dispose();
  }

  void Next() {
    setState(() {

    });
    if (country.text.isNotEmpty &&
        town_city.text.isNotEmpty &&
        postcode.text.isNotEmpty &&
        street.text.isNotEmpty) {
      Shopping shopping = Shopping(street: street.text,
          postcode: int.parse(postcode.text),
          town_city: town_city.text,
          counry: country.text);
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (country) => CheckoutPaymentMethod(shopping: shopping, qiymat: widget.qiymat,)),
      );
    } else {
      if (country.text.isNotEmpty) {
        erorContry = null;
      } else {
        erorContry = "Country null";
      }
      if (town_city.text.isNotEmpty) {
        erortown_city = null;
      } else {
        erortown_city = "Town/City";
      }
      if (postcode.text.isNotEmpty) {
        erorpostcode = null;
      } else {
        erorpostcode = "Postcode null";
      }
      if (street.text.isNotEmpty) {
        erorstreet = null;
      } else {
        erorstreet = "Street";
      }
    }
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
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: const EdgeInsets.only(left: 20, top: 10, bottom: 10),
              child: Text(
                "Shipping Adress",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.only(
                left: 20,
                top: 10,
                bottom: 10,
                right: 30,
              ),
              child: TextField(
                controller: country,
                decoration: InputDecoration(
                  labelText: "Country",
                  errorText: erorContry,
                  suffixIcon: IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) =>
                            SimpleDialog(
                              title: Text("Select country"),
                              children: [
                                SizedBox(
                                  width: 200,
                                  height: 400,
                                  child: ListView.builder(
                                    itemCount: davlatlar.length,
                                    itemBuilder: (context, index) {
                                      return SimpleDialogOption(
                                        child: Text(
                                          davlatlar[index],
                                          style: TextStyle(color: Colors.black87),
                                        ),
                                        onPressed: () {
                                          country.text = davlatlar[index];
                                          Navigator.pop(context);
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                      );
                    },
                    icon: Icon(Icons.keyboard_arrow_down, size: 23),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 20, top: 10, bottom: 10, right: 30),
              child: TextField(
                controller: town_city,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: "Town/City",
                  errorText: erortown_city,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 20, top: 10, bottom: 10, right: 30),
              child: TextField(
                keyboardType: TextInputType.number,
                controller: postcode,
                decoration: InputDecoration(
                  labelText: "Postcode",
                  errorText: erorpostcode,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 20, top: 10, bottom: 10, right: 30),
              child: TextField(
                controller: street,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: "Street",
                  errorText: erorstreet,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(left: 20, top: 10, bottom: 10, right: 30),
              child: Text(
                textAlign: TextAlign.start,
                "This will be your default shipping addres\nThis will be your billing address",
                style: TextStyle(color: Colors.black54),
              ),
            ),
            SizedBox(height: 220,),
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
