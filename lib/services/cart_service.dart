import 'package:hive_flutter/hive_flutter.dart';
import '../models/cart_item.dart';

class CartService {
  Box<CartItem> get _box => Hive.box<CartItem>('cart');

  Future<void> addItem(String name, double price) async {
    final item = CartItem()
      ..name = name
      ..price = price
      ..quantity = 1;
    
    await _box.add(item);
  }

  Future<void> removeItem(CartItem item) async {
    await item.delete();
  }

  Future<void> incrementQty(CartItem item) async {
    item.quantity++;
    await item.save();
  }

  Future<void> decrementQty(CartItem item) async {
    if (item.quantity > 1) {
      item.quantity--;
      await item.save();
    } else {
      await item.delete();
    }
  }

  double totalPrice() {
    if (_box.isEmpty) return 0.0;
    return _box.values.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
  }

  Future<void> clearCart() async {
    await _box.clear();
  }
}