import 'dart:ui';

import 'package:flutter/material.dart';

import '../../LIstlar/mahsulot/listlar.dart';
import '../../component/YourCartComponent.dart';
import '../parket/Chekout_Shipping_Adress.dart';
import 'Product-Orange_Chair.dart';
import 'Product_list.dart';

class YourCart extends StatefulWidget {
  int index;

  YourCart({super.key, required this.index});

  @override
  State<YourCart> createState() => _YourCartState();
}

class _YourCartState extends State<YourCart> {
  late double summaDoyimy = Global_list[widget.index].narhi;

  void delet() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Empty Cart", textAlign: TextAlign.center),
        content: Text(
          "Are you sure you want to delete all\nitems in your cart?",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.black38),
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 110,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.indigo,
                    side: BorderSide(color: Colors.indigo),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("Cancel", style: TextStyle(fontSize: 12)),
                ),
              ),
              SizedBox(
                width: 110,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Your_Cart.clear();
                    summ();
                  },
                  child: Text("Empty Cart", style: TextStyle(fontSize: 12)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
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

  @override
  void initState() {
    super.initState();
    summ();
  }

  void summ() {
    double ozaruvchiSumm = 0;
    for (var olibkel in Your_Cart) {
      int index = olibkel.keys.first;
      int soni = olibkel.values.first;
      ozaruvchiSumm += Global_list[index].narhi * soni;
    }
    setState(() {
      summaDoyimy = ozaruvchiSumm;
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Product1(index: widget.index),
                    ),
                  );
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
      body: (Your_Cart.isNotEmpty)
          ? Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 630,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        //your Cart
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text(
                                "Your Cart",
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            //delet tugmasi
                            Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: IconButton(
                                onPressed: () => delet(),
                                icon: Icon(Icons.delete_sharp, size: 30),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsetsGeometry.only(left: 10),
                              child: Text(
                                "${Your_Cart.length} items",
                                style: TextStyle(
                                  color: Colors.black45,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Divider(),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: Your_Cart.length,
                          itemBuilder: (context, ListViewIndex) {
                            int productKey =
                                Your_Cart[ListViewIndex].keys.first;
                            return Yourcartcomponent(
                              index: ListViewIndex,
                              onCartChanged: summ,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                //botun uchun
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(30),
                      child: SizedBox(
                        height: 65,
                        width: 280,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(10),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ChekoutShippingAdress(qiymat: summaDoyimy,),
                              ),
                            );
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                textAlign: TextAlign.center,
                                "Check Out",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.white.withOpacity(0.6),
                                ),
                              ),
                              Text(
                                "\$ ${summaDoyimy}",
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              // List bosh bolsqa  ikkinchi kornish
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/mahsulot/clipboard-image_rmbg.png",
                      width: 120,
                      height: 120,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    "Your cart is empty",
                    style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Looking for ideas?",
                      style: TextStyle(fontSize: 18, color: Colors.black54),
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
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductList(),
                              ),
                            );
                          },
                          child: Text("Explore New Products"),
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
