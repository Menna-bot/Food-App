import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:training_flutter/bloc/product_state_cubit.dart';
import 'package:training_flutter/product_item.dart';

class CartPage extends StatefulWidget{
  final ProductItem? item;
  const CartPage({super.key,this.item});
  @override
  State<CartPage> createState() => _CartPageState();
}
class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 100),
          Text(
            'Cart',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
         BlocBuilder<ProductStateCubit,ProductState>(builder: (context,state){
           if(state is ProductSuccess) {
             return Expanded(child:ListView.builder(
               itemCount: state.product.length,
               itemBuilder: (context,i){
              return Tile(item: widget.item!);
               }
             ) );
           }
           if(state is ProductLoading){
             return Center(
               child: CircularProgressIndicator(),
             );
         }
             return Center(
               child: Text('No Product yet'),
             );
    }
         )],
      ),
    );
  }
}

class Tile extends StatefulWidget {
  final ProductItem item;

  const Tile({super.key, required this.item});

  @override
  State<Tile> createState() => _TileState();
}

class _TileState extends State<Tile> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          height: 100,
          width: 100,
          child: Image.asset(
            widget.item.image,
            fit: BoxFit.cover,
          ),
        ),
      ),
      title: Text(widget.item.text),
      subtitle: Text(widget.item.describe),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: () {
              setState(() {
                count++;
              });
            },
            icon: Icon(Icons.add),
          ),
          Text('$count'),
          IconButton(
            onPressed: () {
              setState(() {
                if (count > 0) count--;
              });
            },
            icon: Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}