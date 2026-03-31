import 'package:flutter/material.dart';
import 'package:untitled5/Online_Shoping/LIstlar/mahsulot/listlar.dart';

class SHarxlarComponetta extends StatelessWidget {
  int index;
  int ListViewIndex;

  SHarxlarComponetta({
    super.key,
    required this.index,
    required this.ListViewIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: SizedBox(
        width: double.infinity,
        height: 189,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(6),
                  child: CircleAvatar(
                    radius: 35,
                    backgroundImage:
                        Global_list[index].list[ListViewIndex].avatar != null
                        ? AssetImage(
                            Global_list[index].list[ListViewIndex].avatar!,
                          )
                        : null,
                    backgroundColor: const Color(0xFFE0F7FA),
                    child: Global_list[index].list[ListViewIndex].avatar == null
                        ? Text(
                            Global_list[index].list[ListViewIndex].ism[0]
                                .toUpperCase(),
                            style: const TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          )
                        : null,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(textAlign: TextAlign.start,
                        Global_list[index].list[ListViewIndex].ism,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 20,
                            width: 80,
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 5,
                                    mainAxisSpacing: 1,
                                    mainAxisExtent: 1,
                                  ),
                              itemCount: 5,
                              itemBuilder: (context, GridViewIndex) {
                                return Icon(
                                  Icons.star,
                                  size: 22,
                                  color:
                                      (GridViewIndex <
                                          Global_list[index]
                                              .list[ListViewIndex]
                                              .darja)
                                      ? Colors.orangeAccent
                                      : Colors.black12,
                                );
                              },
                            ),
                          ),
                          SizedBox(width: 10,),
                          Text("Review left on ${Global_list[index].list[ListViewIndex].vaqt}",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold,color: Colors.black38),),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 6,),
            Padding(
              padding: const EdgeInsets.only(left: 6),
              child: Text(Global_list[index].list[ListViewIndex].qisqa_fikir,style: TextStyle(fontSize: 16),),
            ),
            Padding(padding:EdgeInsetsGeometry.all(6),
            child: Text(Global_list[index].list[ListViewIndex].fikir,style: TextStyle(fontSize: 14,color: Colors.black38),),
            ),
            Divider(thickness: 1,color: Colors.black12,height: 20,),
          ],
        ),
      ),
    );
  }
}
