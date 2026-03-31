import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../LIstlar/mahsulot/listlar.dart';

class component1 extends StatelessWidget {
  int index;

  component1({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadiusGeometry.circular(20),
      ),
      child: Column(
        children: [
          Expanded(
            flex: 4,
            child:DecoratedBox(decoration: BoxDecoration( color: Global_list[index].fonRangi,
              borderRadius: BorderRadiusGeometry.circular(20),),
              child: Center(child: Image.asset(Global_list[index].rasim, fit: BoxFit.cover),),
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "\$ ${Global_list[index].narhi}",
                  style: TextStyle(fontSize: 18),
                ),
                IconButton(onPressed: (){}, icon: Icon(Icons.more_horiz))
              ],
            ),
          ),
        ],
      ),
    );
  }
}
