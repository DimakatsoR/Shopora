class CartItem {
  final String productId;
  final String variantId;

  final String name;
  final String size;
  final String color;

  final double price;
  final String imageUrl;

  int quantity;

  CartItem({
    required this.productId,
    required this.variantId,
    required this.name,
    required this.size,
    required this.color,
    required this.price,
    required this.imageUrl,
    this.quantity = 1,
  });

  double get totalPrice => price * quantity;
}

