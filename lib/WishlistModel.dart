import 'package:flutter/foundation.dart';

class WishlistModel extends ChangeNotifier {
  final List<String> _items = [];

  List<String> get items => List.unmodifiable(_items);
  
  int get itemCount => _items.length;

  void add(String item) {
    if (!_items.contains(item)) {
      _items.add(item);
      notifyListeners();
    }
  }

  void remove(String item) {
    _items.remove(item);
    notifyListeners();
  }

  bool isWishlisted(String item) {
    return _items.contains(item);
  }

  void toggle(String item) {
    if (isWishlisted(item)) {
      remove(item);
    } else {
      add(item);
    }
  }
}