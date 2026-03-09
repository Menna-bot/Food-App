import 'package:flutter/cupertino.dart';
import 'product_item.dart';
class CartProvider extends ChangeNotifier{
  List<ProductItem> model = [];
  void AddItem(ProductItem item){
    model.add(item);
    notifyListeners();
  }
  void RemoveItem(ProductItem item){
    model.add(item);
    notifyListeners();
  }
}