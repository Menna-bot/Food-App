import 'package:flutter/material.dart';
import 'package:training_flutter/product_item.dart';

class CartPage extends StatefulWidget{
  final ProductItem? item;
  const CartPage({super.key, this.item});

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
          Expanded(
            child: ListView.builder(
              itemCount: .length,
              itemBuilder: (context, index) => Tile(item: model[index]),
            ),
          ),
        ],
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