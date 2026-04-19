import 'package:flutter/foundation.dart';

class CartItem {
  final String name;
  final double price;
  
  const CartItem({
    required this.name,
    required this.price,
  });
}

class CartModel extends ChangeNotifier {
  final List<CartItem> _items = [];
  List<CartItem> get items => List.unmodifiable(_items);
  int get itemCount => _items.length;
  double get totalPrice => _items.fold(0, (sum, item) => sum + item.price);
  bool get canUndo => _items.isNotEmpty;

  void add(CartItem item) {
    _items.add(item);
    notifyListeners();
  }

  void undo() {
    if (canUndo) {
      _items.removeLast();
      notifyListeners();
    }
  }

  int getItemCount(String itemName) {
    return _items.where((item) => item.name == itemName).length;
  }

  double getItemTotal(String itemName) {
    return _items
        .where((item) => item.name == itemName)
        .fold(0, (sum, item) => sum + item.price);
  }
}