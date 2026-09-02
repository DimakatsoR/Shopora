import 'package:flutter/foundation.dart';
import 'package:shopora/model/cart.dart';

class Cart extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  void addItem(CartItem newItem) {
    final index = _items.indexWhere(
      (item) => item.variantId == newItem.variantId,
    );

    if (index != -1) {
      _items[index].quantity += newItem.quantity;
    } else {
      _items.add(newItem);
    }
    notifyListeners();
  }

  void removeItem(String variantId) {
    _items.removeWhere((item) => item.variantId == variantId);
    notifyListeners();
  }

  void decreaseQuantity(String variantId) {
    final index = _items.indexWhere((i) => i.variantId == variantId);

    if (index != -1) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  void increaseQuantity(String variantId) {
    final index = _items.indexWhere((i) => i.variantId == variantId);

    if (index != -1) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  double get totalPrice =>
      _items.fold(0, (sum, item) => sum + item.totalPrice);

  int get totalItems =>
      _items.fold(0, (sum, item) => sum + item.quantity);

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

