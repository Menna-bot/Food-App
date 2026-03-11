import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:training_flutter/bloc/product_state_cubit.dart';
import 'package:training_flutter/cart_page.dart';
import 'package:training_flutter/product_item.dart';
class Cart extends StatelessWidget {
  final ProductItem? product ;
  const Cart({super.key,this.product});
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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsetsGeometry.all(10),
            width: 400,
            height: 300,
            child:
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
      child:
          Image.asset(product?.image??'',fit: BoxFit.cover,),
            ),
          ),
          Row(
            children: [
              SizedBox(width: 10,),
              Text(product?.text??'',style: TextStyle(fontWeight: FontWeight.w800,fontSize: 35),),
              SizedBox(width: 70,),
              Text(product?.describe??'',style: TextStyle(fontWeight: FontWeight.w800,fontSize: 25,color: Colors.red)),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              cards(text: '4.8', i:Icons.star,c:Colors.yellow, des:'128 receivers'),
              cards(text: '20', i: Icons.access_time,c:Colors.red, des: 'Mins'),
              cards(text: '350', i: Icons.local_fire_department,c: Colors.red, des: 'KCAL'),
              ]
          ),
          SizedBox(height: 10,),
          Column(
           crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Description',style: TextStyle(fontSize: 25,fontWeight: FontWeight.w900),),
              Text('A Successful flame_grilled Angus beef any word any way '
                  'part'),
              Text('See More',style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold,fontSize: 15),overflow:TextOverflow.ellipsis,maxLines: 1,)
            ],
          ),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [SizedBox(width: 10,),Text('Ingredients',style: TextStyle(fontSize: 25,fontWeight: FontWeight.w900),),],),
              Row(
                spacing: 20,
                children: [
              minicards(stext: 'Beef Party'),
              minicards(stext: 'cheddar'),
              ],),
              SizedBox(height: 5,),
              Row(
                spacing: 20,
                children: [
                  minicards(stext: 'Lettuce'),
                  minicards(stext: 'Tomato'),
                ],
              ),
            ],
          ),
          SizedBox(height: 20,),
          Container(
            height: 50,
            width: 300,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade400,
                  blurRadius: 10.0,
                  offset: Offset(0.0,0.1),
                )
              ],
              borderRadius: BorderRadius.circular(20),
              color: Colors.redAccent,
            ),
            child: GestureDetector(
              onTap:(){
    if (product != null) {
    context.read<ProductStateCubit>().addProduct(product!);
    Navigator.push(
    context,
    MaterialPageRoute(
    builder: (context) => CartPage(item: product),
    ),
    );
    }
    }, child:Center(child: Text('Add To Cart',style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w800),),),
            ),
          )
        ],
      ),
    );
  }
}
Widget cards({required String text,required IconData i,required String des,required Color c}){
  return Container(
      width: 100,
      height: 100,
      decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
          boxShadow: [BoxShadow(
          blurRadius: 5.0,
          color: Colors.grey.shade200,
          offset:Offset(0.0,0.1),
          spreadRadius: 1.0
      ),
    ],
      ) ,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      Icon(i,color: c,),
    Text('$text',style: TextStyle(fontWeight: FontWeight.w900,fontSize: 20),),
    Text('$des'),
     ], ),
);
}
Widget minicards({required String stext}){
  return   Container(
    height: 30,
    width: 100,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(40),
      color: Colors.white,
      boxShadow: [BoxShadow(
          blurRadius: 5.0,
          color: Colors.grey.shade200,
          offset:Offset(0.0,0.1),
          spreadRadius: 1.0
      ),
      ],
    ),
    child:Center(child:Text('$stext')) ,
  );

}