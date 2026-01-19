class CartItem {
  final String id;
  final String name;
  final int price;
  final int packagingPrice;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    this.packagingPrice = 0,
    this.quantity = 1,
  });

  int get totalPrice => (price + packagingPrice) * quantity;
}

class Cart {
  final String restaurantId;
  final String restaurantName;
  final String restaurantLogo;
  final List<CartItem> items;

  Cart({
    required this.restaurantId,
    required this.restaurantName,
    required this.restaurantLogo,
    required this.items,
  });

  int get total => items.fold(0, (sum, item) => sum + item.totalPrice);
}

// Données de démonstration
final demoCart = Cart(
  restaurantId: '1',
  restaurantName: 'RAPHAELO PIZZA',
  restaurantLogo: 'assets/restaurants/raphaelo.png',
  items: [
    CartItem(
      id: '1',
      name: 'Tacos de boeuf',
      price: 4500,
      packagingPrice: 0,
      quantity: 1,
    ),
  ],
);
