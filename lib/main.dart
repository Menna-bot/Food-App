import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:training_flutter/bloc/product_state_cubit.dart';
import 'package:training_flutter/cart_page.dart';
import 'package:training_flutter/home_screen.dart';
import 'package:training_flutter/mainpage.dart';
import 'package:bloc/bloc.dart';
void main() {
runApp(
   BlocProvider(
create: (context) =>ProductStateCubit(),
  child: MyApp(),
  ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
    );
  }
}
