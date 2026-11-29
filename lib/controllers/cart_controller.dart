
import 'package:flutter/material.dart';
import '../models/product.dart';

class CartController extends ChangeNotifier {
  // Liste des produits ajoutés au panier
  final Map<int, CartItem> _items = {};

  // Récupérer les produits du panier
  List<CartItem> get items => _items.values.toList();

  // Nombre total de produits
  int get totalQuantity {
    int total = 0;

    for (var item in _items.values) {
      total += item.quantity;
    }

    return total;
  }

  // Prix total du panier
  double get totalPrice {
    double total = 0;

    for (var item in _items.values) {
      total += item.product.price * item.quantity;
    }

    return total;
  }

  // Ajouter un produit au panier
  void addToCart(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity++;
    } else {
      _items[product.id] = CartItem(
        product: product,
        quantity: 1,
      );
    }

    notifyListeners();
  }

  // Augmenter la quantité
  void increaseQuantity(int productId) {
    if (_items.containsKey(productId)) {
      _items[productId]!.quantity++;
      notifyListeners();
    }
  }

  // Diminuer la quantité
  void decreaseQuantity(int productId) {
    if (_items.containsKey(productId)) {
      if (_items[productId]!.quantity > 1) {
        _items[productId]!.quantity--;
      } else {
        _items.remove(productId);
      }

      notifyListeners();
    }
  }

  // Supprimer un produit
  void removeFromCart(int productId) {
    _items.remove(productId);
    notifyListeners();
  }
}

// Modèle représentant un produit dans le panier
class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    required this.quantity,
  });
}
