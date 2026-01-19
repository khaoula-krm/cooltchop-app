import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/restaurant.dart';

// Singleton pour gérer le panier global
class CartManager extends ChangeNotifier {
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  Cart? _currentCart;

  Cart? get currentCart => _currentCart;
  int get itemCount => _currentCart?.items.length ?? 0;
  int get totalQuantity => _currentCart?.items.fold<int>(0, (sum, item) => sum + item.quantity) ?? 0;
  int get total => _currentCart?.total ?? 0;
  bool get hasItems => _currentCart != null && _currentCart!.items.isNotEmpty;

  void addItem(MenuItem menuItem, Restaurant restaurant, {String? specialInstructions}) {
    // Si le panier existe et est d'un autre restaurant, on demande confirmation
    if (_currentCart != null && _currentCart!.restaurantId != restaurant.id) {
      // Dans une vraie app, on afficherait un dialog ici
      // Pour l'instant, on vide le panier
      clearCart();
    }

    // Créer le panier s'il n'existe pas
    if (_currentCart == null) {
      _currentCart = Cart(
        restaurantId: restaurant.id,
        restaurantName: restaurant.name,
        restaurantLogo: restaurant.imageUrl,
        items: [],
      );
    }

    // Vérifier si l'item existe déjà
    final existingIndex = _currentCart!.items.indexWhere(
          (item) => item.name == menuItem.name,
    );

    if (existingIndex != -1) {
      // Augmenter la quantité
      _currentCart!.items[existingIndex].quantity++;
    } else {
      // Ajouter un nouvel item
      _currentCart!.items.add(
        CartItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: menuItem.name,
          price: menuItem.price,
          packagingPrice: 0,
          quantity: 1,
        ),
      );
    }

    notifyListeners();
  }

  void removeItem(String itemId) {
    if (_currentCart == null) return;

    _currentCart!.items.removeWhere((item) => item.id == itemId);

    if (_currentCart!.items.isEmpty) {
      _currentCart = null;
    }

    notifyListeners();
  }

  void updateQuantity(String itemId, int delta) {
    if (_currentCart == null) return;

    final index = _currentCart!.items.indexWhere((item) => item.id == itemId);
    if (index == -1) return;

    final newQuantity = _currentCart!.items[index].quantity + delta;

    if (newQuantity <= 0) {
      removeItem(itemId);
    } else {
      _currentCart!.items[index].quantity = newQuantity;
      notifyListeners();
    }
  }

  void clearCart() {
    _currentCart = null;
    notifyListeners();
  }
}