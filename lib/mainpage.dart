import 'package:flutter/material.dart';
import 'package:training_flutter/cart_page.dart';
import 'package:training_flutter/cartprovider.dart';
import 'package:training_flutter/pay_ment.dart';
import 'cart.dart';
import 'package:training_flutter/product_item.dart';
class MainPage extends StatefulWidget {
  @override
  State<MainPage> createState() => _MainPageState();
}
class _MainPageState extends State<MainPage> {
  int current=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text("Food Delivery",style: TextStyle(fontWeight: FontWeight.bold),),
        actions: [
          IconButton(onPressed:(){}, icon: Icon(Icons.shopping_cart)),
        ],
      ),
      body:
      Center(
        child: Column(
          children: [
            SizedBox(height: 20,),
            Container(
              height: 45,
              width: 350,
              decoration: BoxDecoration(
                color: Colors.red[100],
                borderRadius: BorderRadius.circular(20)
              ),
              child: TextField(
decoration: InputDecoration(
  prefixIcon: Icon(Icons.search),
  hintText:"Search",
  border: InputBorder.none,
),

              ),
            ),
            SizedBox(height: 9,),
            SizedBox(
              height: 225,
              child:
            CarouselView(itemExtent:250,children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
            borderRadius:BorderRadius.only(bottomLeft: Radius.circular(20),bottomRight: Radius.circular(20)),
                    child:Image.network('https://img.freepik.com/free-photo/delicious-burger-studio_23-2151846495.jpg?semt=ais_hybrid&w=740&q=80',height: 180,width: 500,fit: BoxFit.cover,),
                  ),
            Text("Special Offer",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),

                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius:BorderRadius.only(bottomLeft: Radius.circular(20),bottomRight: Radius.circular(20)),
                  child:Image.network('https://media.istockphoto.com/id/1154731746/photo/cheeseburger-with-cola-and-french-fries.jpg?s=612x612&w=0&k=20&c=DfuI7KyMDIF8_JH66oAhIZLOgL4RRXulfv24PQ5vTEo=',height:180,width: 500,fit: BoxFit.cover,),
                  ),
                  Text("New Order",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                ClipRRect(
                  borderRadius:BorderRadius.only(bottomLeft: Radius.circular(20),bottomRight: Radius.circular(20)),
                  child:Image.network('https://static.vecteezy.com/system/resources/thumbnails/048/961/883/small/red-white-bucket-of-delicious-crispy-fried-chicken-on-a-yellow-background-photo.jpg',height: 180,width:500,fit: BoxFit.cover,),
                  ),
                  Text("Happy Meal",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500)),
                ],
              ),
      ],)
     ),
          Column(
            children: [
              Row(
                mainAxisAlignment:MainAxisAlignment.start,
                children:[
                  SizedBox(width:10),
          Text("Featured Items",style: TextStyle(fontSize: 25,fontWeight: FontWeight.w800)),],),
              SizedBox(height:10),
              Stack(
                alignment:Alignment.topRight,
                  children:<Widget>[
                    Container(
                      width: 300,
                      height: 50,
                      decoration: BoxDecoration(
                          color: Colors.red[100],
                          borderRadius: BorderRadius.circular(25)
                      ),
                      child:GestureDetector(onTap: (){
                      },
                        child:Row(
                            mainAxisAlignment:MainAxisAlignment.start,
                          children:[
                            SizedBox(width:10),
                            Text("List View")],),

                      ),
                    ),
              Container(
                  width: 120,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.redAccent,
                    borderRadius: BorderRadius.circular(25)
                  ),
                child:GestureDetector(onDoubleTap: (){},child:Center(child:Text("Grid view")),
                ),
              )
               ],
              ),
         ],
          ),
          Expanded(
          child:
           Padding(padding: EdgeInsetsGeometry.all(16.0),
              child: GridView.builder(
              gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
              mainAxisSpacing:20,
                crossAxisSpacing: 10,
              ),
                itemCount: ProductItem.Product.length,
                itemBuilder: (context,i){
                return _BuildProductItem(
                  context: context,
                item: ProductItem.Product[i],
                );
              }
          ),
        ),),
        ],
      ),
    ),
    );
  }
}
Widget _BuildProductItem(  {required BuildContext context,required ProductItem item}){
    return Stack(
    textDirection: TextDirection.rtl,
      children: [
        Container(
          height: 300,
      width: 300,
      decoration:BoxDecoration(
        boxShadow: [BoxShadow(
         color: Colors.black26,
          blurRadius: 5,
        ),
         ],
          color:Colors.white,borderRadius:BorderRadius.circular(20)),
    child:
    Column(
children:[
ClipRRect(
borderRadius:BorderRadius.circular(20),
child:Image.asset(item.image,height:100,width:100,fit:BoxFit.cover),
),
Text(item.text,style:TextStyle(fontWeight:FontWeight.w800,fontSize:25)),
Text(item.describe),
Container(
height:21,
width:60,
decoration:BoxDecoration(
borderRadius:BorderRadius.circular(10),
color:Colors.red[100],
),
child:GestureDetector(onTap:(){
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => Cart(product: item),
    ),
  );
},
child:Center(child:Text('View')),
)
  ),
]),
        ),
        IconButton(onPressed:()
            {

            }, icon:item.isfavourite?Icon(Icons.favorite_outline):Icon(Icons.favorite))

],
  );
}
