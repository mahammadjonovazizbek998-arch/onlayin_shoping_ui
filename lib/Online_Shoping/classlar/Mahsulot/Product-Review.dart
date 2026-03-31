import 'package:flutter/material.dart';
import 'package:untitled5/Online_Shoping/LIstlar/mahsulot/listlar.dart';

import '../../component/sharhlar.dart';

class ProductReview extends StatelessWidget {
  int index;

  ProductReview({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              child: Icon(Icons.arrow_back_ios,size: 22,),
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
      body: SafeArea(
        left: true,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Text(
                  "Reviews(${Global_list[index].list.length})",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
                ),
              ),
              ListView.builder(shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: Global_list[index].list.length,
                  itemBuilder: (context, ListViewIndex) {
                    return SHarxlarComponetta(index: index,ListViewIndex:ListViewIndex,);
                  })
            ],
          ),
        ),
      ),
    );
  }
}
