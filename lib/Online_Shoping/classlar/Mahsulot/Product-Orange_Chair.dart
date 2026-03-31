import 'package:flutter/material.dart';
import 'package:untitled5/Online_Shoping/LIstlar/mahsulot/listlar.dart';

import 'Product-Review.dart';
import 'Product_list.dart';
import 'Your_Cart.dart';

class Product1 extends StatefulWidget {
  int index;

  Product1({super.key, required this.index});

  @override
  State<Product1> createState() => _Product1State();
}

class _Product1State extends State<Product1> {
  int get ortaDarja {
    int jami = 0;
    int soni = 0;
    for (var ichkiList in Global_list[widget.index].list) {
      jami += ichkiList.darja;
      soni++;
    }
    if (soni == 0) return 0;

    return (jami / soni).floor();
  }

  late int darja = ortaDarja;
  int currentIndex = 1;

  void addToCart(int key) {
    for (var map in Your_Cart) {
      if (map.containsKey(key)) {
        map[key] = map[key]! + 1;
        return;
      }
    }

    // agar topilmasa
    Your_Cart.add({key: 1});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              child: Icon(Icons.arrow_back_ios, size: 22),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductList()));
              },
            ),
            Text(
              "Back",
              style: TextStyle(fontWeight: FontWeight.w300, fontSize: 18),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  maxLines: 1,
                  Global_list[widget.index].nomi,
                  style: TextStyle(fontSize: 30),
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 350,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Global_list[widget.index].fonRangi,
                    borderRadius: BorderRadiusGeometry.circular(20),
                  ),
                  child: Center(
                    child: Image.asset(
                      Global_list[widget.index].rasim,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Text(
                      maxLines: 1,
                      Global_list[widget.index].rang,
                      style: TextStyle(fontSize: 19, color: Colors.black38),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 22,
                    width: 100,
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                        mainAxisSpacing: 1,
                        mainAxisExtent: 1,
                      ),
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return Icon(
                          Icons.star,
                          size: 22,
                          color: (index <= darja)
                              ? Colors.orangeAccent
                              : Colors.black12,
                        );
                      },
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ProductReview(index: widget.index),
                        ),
                      );
                    },
                    child: Text(
                      "${Global_list[widget.index].list.length}review",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.indigoAccent,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 43),
              Align(
                alignment: AlignmentGeometry.center,
                child: SizedBox(
                  height: 60,
                  width: 250,
                  child: ElevatedButton(
                    onPressed: () {
                      addToCart(widget.index);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => YourCart(index: widget.index,)),
                      );
                    },
                    child: Text("Add to Cart"),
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
          Positioned(
            top: 120,
            right: 25,
            child: Container(
              width: 70,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadiusGeometry.circular(10),
              ),
              height: 35,
              child: Center(
                child: Text(
                  "\$${Global_list[widget.index].narhi}",
                  style: TextStyle(fontSize: 16, color: Colors.indigo),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          if (index == 0) {
            Navigator.pop(context);
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => YourCart(index: widget.index,)),
            );
          } else if (index == 2) {
            setState(() {
              if (yoqimli.contains(widget.index)) {
                yoqimli.remove(widget.index);
              } else {
                yoqimli.add(widget.index);
              }
            });
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled, color: Colors.black38, size: 28),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Container(
              child: Stack(
                children: [
                  Icon(
                    Icons.home_repair_service_rounded,
                    color: Colors.black38,
                    size: 28,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 14,
                      height: 14,
                      child: Center(
                        child: Text(
                          Your_Cart.length.toString(),
                          style: TextStyle(color: Colors.white, fontSize: 8),
                        ),
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.indigo,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.favorite,
              size: 28,
              color: yoqimli.contains(widget.index)
                  ? Colors.red
                  : Colors.black38,
            ),
            label: "",
          ),
        ],
      ),
    );
  }
}
