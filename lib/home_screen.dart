import 'package:flutter/material.dart';
import 'package:training_flutter/mainpage.dart';
import 'cart.dart';
import 'pay_ment.dart';
import 'cart_page.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int current = 0;
List <Widget> pages = [MainPage(),CartPage(),PayMent()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[current],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: current,
        onTap:(int index){
          setState(() {
            current = index;
          });
        },
        items:[
          BottomNavigationBarItem(icon:Icon(Icons.home),label: 'Home',),
          BottomNavigationBarItem(icon:Icon(Icons.shopping_cart),label: 'Cart'),
          BottomNavigationBarItem(icon:Icon(Icons.person),label: 'Profile'),
        ],backgroundColor: Colors.white,) ,
    );
  }
}
