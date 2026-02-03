class CartItem {
  final String name;
  final String image;
  final double price;
  final String type;
  int quantity;

  CartItem({
    required this.name,
    required this.image,
    required this.price,
    required this.type,
    this.quantity = 1,
  });
}
