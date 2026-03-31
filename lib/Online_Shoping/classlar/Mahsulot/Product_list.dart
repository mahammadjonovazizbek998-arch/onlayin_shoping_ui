import 'package:flutter/material.dart';

import '../../LIstlar/mahsulot/listlar.dart';
import '../../component/component1.dart';
import 'Product-Orange_Chair.dart';

class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();

}

class _ProductListState extends State<ProductList>
    with SingleTickerProviderStateMixin {
  late TabController _controller;
  @override
  void initState() {
    _controller = TabController(length: 4, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            "Product List",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search_outlined, size: 33),
          ),
          SizedBox(width: 10),
        ],
        bottom: TabBar(
          controller: _controller,
          indicatorColor: Colors.red,
          labelColor: Colors.black,
          unselectedLabelColor: Colors.black38,
          tabs: [
            Tab(text: "New"),
            Tab(text: "Furniture"),
            Tab(text: "Electronci"),
            Tab(text: "Fashion"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _controller,
        children: [New(), Furniture(), Electronci(), Fashior()],
      ),
    );
  }
}

class New extends StatefulWidget {
  const New({super.key});

  @override
  State<New> createState() => _NewState();
}

class _NewState extends State<New> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 60,
            child: Row(mainAxisAlignment: MainAxisAlignment.end,children: [
              IconButton(onPressed: (){}, icon: Icon(Icons.grid_view)),
              SizedBox(width: 10,)
            ],),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
            ),
            itemCount: Global_list.length,
            itemBuilder: (context, index) {
              return GestureDetector(child: component1(index: index),
              onTap: (){

                Navigator.push(context, MaterialPageRoute(builder: (context)=>Product1(index:index ,)));
              },
              );
            },
          ),
        ],
      ),
    );
  }
}

class Furniture extends StatefulWidget {
  const Furniture({super.key});

  @override
  State<Furniture> createState() => _FurnitureState();
}
class _FurnitureState extends State<Furniture> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 60,
            child: Row(mainAxisAlignment: MainAxisAlignment.end,children: [
              IconButton(onPressed: (){}, icon: Icon(Icons.grid_view)),
              SizedBox(width: 10,)
            ],),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
            ),
            itemCount: Furniture1.length,
            itemBuilder: (context, index) {
              return GestureDetector(child: component1(index: Furniture1[index]),
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Product1(index:Furniture1[index] ,)));
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class Electronci extends StatefulWidget {
  const Electronci({super.key});

  @override
  State<Electronci> createState() => _ElectronciState();
}
class _ElectronciState extends State<Electronci> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 60,
            child: Row(mainAxisAlignment: MainAxisAlignment.end,children: [
              IconButton(onPressed: (){}, icon: Icon(Icons.grid_view)),
              SizedBox(width: 10,)
            ],),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
            ),
            itemCount: Electronic1.length,
            itemBuilder: (context, index) {
              return GestureDetector(child: component1(index: Electronic1[index]),
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Product1(index:Electronic1[index] ,)));
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class Fashior extends StatefulWidget {
  const Fashior({super.key});

  @override
  State<Fashior> createState() => _FashiorState();
}
class _FashiorState extends State<Fashior> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 60,
            child: Row(mainAxisAlignment: MainAxisAlignment.end,children: [
              IconButton(onPressed: (){}, icon: Icon(Icons.grid_view)),
              SizedBox(width: 10,)
            ],),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75

            ),
            itemCount: Fashion1.length,
            itemBuilder: (context, index) {
              return GestureDetector(child: component1(index: Fashion1[index]),
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Product1(index:Fashion1[index],)));
                },
              );
            },
          ),
        ],
      ),
    );
  }
}





