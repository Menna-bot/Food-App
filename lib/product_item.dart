class ProductItem {
  final String image;
  final String text;
  final String describe;
bool isfavourite = false;
  ProductItem({required this.image, required this.text, required this.describe});

  static List <ProductItem> Product = [
    ProductItem(image: 'lib/images/BigMac.jpg', text: 'Sandwiches', describe: '15 USD'),
    ProductItem(image: 'lib/images/Food.jpg', text: 'Happy Meal', describe: '20 USD'),
    ProductItem(image: 'lib/images/JuicyBeef.jpg', text: 'Beef Burger', describe: '30 USD'),
    ProductItem(image: 'lib/images/Willie.jpg', text: 'Fried Chicken', describe: '35 USD'),
  ];

  ProductItem? operator [](int other) {}
}