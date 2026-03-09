import 'package:flutter/material.dart';
import 'package:training_flutter/cart_page.dart';
import 'package:training_flutter/home_screen.dart';
import 'package:training_flutter/mainpage.dart';
import 'package:provider/provider.dart';
import 'cartprovider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
        create:(context) => CartProvider(),
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
    );
  }
}
