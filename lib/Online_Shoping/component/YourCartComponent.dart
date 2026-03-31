import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../LIstlar/mahsulot/listlar.dart';

class Yourcartcomponent extends StatefulWidget {
  int index;
  final Function() onCartChanged;

  Yourcartcomponent({
    super.key,
    required this.index,
    required this.onCartChanged,
  });

  @override
  State<Yourcartcomponent> createState() => _YourcartcomponentState();
}

class _YourcartcomponentState extends State<Yourcartcomponent> {
  void add() {
    int key = Your_Cart[widget.index].keys.first;
    setState(() {
      Your_Cart[widget.index][key] = Your_Cart[widget.index][key]! + 1;
      widget.onCartChanged();
    });
  }

  void delete() {
    int key = Your_Cart[widget.index].keys.first;
    if (Your_Cart[widget.index].values.first > 1) {
      setState(() {
        Your_Cart[widget.index][key] = Your_Cart[widget.index][key]! - 1;
        widget.onCartChanged();
      });
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(
            'Delere "${Global_list[Your_Cart[widget.index].keys.first].nomi}"',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          content: Text(
            'Aore you sure you want to delete "${Global_list[Your_Cart[widget.index].keys.first].nomi}" from your cart',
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
                      Your_Cart.removeAt(widget.index);
                      widget.onCartChanged();
                      Navigator.pop(context);
                    },
                    child: Text("Delete", style: TextStyle(fontSize: 12)),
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
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 25, left: 25),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: SizedBox(
              width: 100,
              height: 100,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color:
                      Global_list[Your_Cart[widget.index].keys.first].fonRangi,
                  borderRadius: BorderRadiusGeometry.circular(20),
                ),
                child: Center(
                  child: Image.asset(
                    Global_list[Your_Cart[widget.index].keys.first].rasim,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                width: 200,
                child: Text(
                  maxLines: 1,
                  Global_list[Your_Cart[widget.index].keys.first].nomi,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 60,
                    width: 135,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () => delete(),
                          child: Container(
                            width: 40,
                            height: 40,
                            child: (Your_Cart[widget.index].values.first >= 2)
                                ? Icon(Icons.remove)
                                : Icon(Icons.delete_sharp),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.black12,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(10),
                          child: SizedBox(
                            width: 25,
                            child: Text(
                              textAlign: TextAlign.center,
                              Your_Cart[widget.index].values.first.toString(),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => add(),
                          child: Container(
                            width: 40,
                            height: 40,
                            child: Icon(Icons.add),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.black12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 40),
                  SizedBox(
                    width: 50,
                    child: Text(
                      "\$${Global_list[Your_Cart[widget.index].keys.first].narhi}",
                      style: TextStyle(color: Colors.black54),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
