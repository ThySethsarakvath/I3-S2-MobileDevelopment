import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'CartModel.dart';
import 'WishlistModel.dart';
import 'Product.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeColor = context.watch<Color>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        backgroundColor: themeColor,
        foregroundColor: Colors.white,
        actions: [
          // Undo Button
          Consumer<CartModel>(
            builder: (context, cart, _) => TextButton.icon(
              onPressed: cart.canUndo ? () => cart.undo() : null,
              icon: const Icon(Icons.undo, color: Colors.white, size: 20),
              label: const Text("Undo", style: TextStyle(color: Colors.white)),
            ),
          ),
          const SizedBox(width: 8),
          _buildWishlistBadge(),
          _buildCartBadge(),
        ],
      ),
      // responsive switch using LayoutBuilder
      body: LayoutBuilder(
        builder: (context, constraints) {
          // If width is less than 600, stack sections vertically
          if (constraints.maxWidth < 600) {
            return Column(
              children: [
                Expanded(flex: 3, child: _buildProductList()), // Product list on top
                const Divider(height: 1, thickness: 2),
                Expanded(flex: 2, child: _buildCartSection(context, themeColor)), // Cart on bottom
              ],
            );
          } else {
            // Otherwise, keep the original side-by-side Row
            return Row(
              children: [
                Expanded(child: _buildProductList()),
                Expanded(child: _buildCartSection(context, themeColor)),
              ],
            );
          }
        },
      ),
    );
  }

  // --- UI Helper Methods (Improved for better mobile spacing) ---

  Widget _buildWishlistBadge() {
    return Consumer<WishlistModel>(
      builder: (context, wishlist, _) => Padding(
        padding: const EdgeInsets.only(right: 12.0),
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Icon(wishlist.itemCount > 0 ? Icons.favorite : Icons.favorite_border, size: 26),
            if (wishlist.itemCount > 0)
              Positioned(right: -4, top: 12, child: _badgeCircle(wishlist.itemCount.toString())),
          ],
        ),
      ),
    );
  }

  Widget _buildCartBadge() {
    return Consumer<CartModel>(
      builder: (context, cart, _) => Padding(
        padding: const EdgeInsets.only(right: 16.0),
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            const Icon(Icons.shopping_cart, size: 26),
            if (cart.itemCount > 0)
              Positioned(right: -4, top: 12, child: _badgeCircle(cart.itemCount.toString())),
          ],
        ),
      ),
    );
  }

  Widget _badgeCircle(String label) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
      constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
      child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
    );
  }

  Widget _buildProductList() {
    return Container(
      color: Colors.grey[50],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('PRODUCTS', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: availableProducts.length,
              itemBuilder: (context, index) => _buildProductTile(context, availableProducts[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductTile(BuildContext context, Product product) {
    final themeColor = context.watch<Color>();
    return ListTile(
      leading: Consumer<WishlistModel>(
        builder: (context, wishlist, _) {
          final isFav = wishlist.isWishlisted(product.name);
          return IconButton(
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: isFav ? Colors.red : Colors.grey),
            onPressed: () => wishlist.toggle(product.name),
          );
        },
      ),
      title: Text(product.name),
      trailing: ElevatedButton(
        onPressed: () => context.read<CartModel>().add(CartItem(name: product.name, price: product.price)),
        style: ElevatedButton.styleFrom(backgroundColor: themeColor, foregroundColor: Colors.white),
        child: const Text('Add'),
      ),
    );
  }

  Widget _buildCartSection(BuildContext context, Color themeColor) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(left: BorderSide(color: Colors.grey[200]!)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('CART', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          Expanded(
            child: Consumer<CartModel>(
              builder: (context, cart, _) {
                final groupedItems = <String, List<CartItem>>{};
                for (var item in cart.items) {
                  groupedItems.putIfAbsent(item.name, () => []).add(item);
                }
                return ListView.builder(
                  itemCount: groupedItems.length,
                  itemBuilder: (context, index) {
                    final name = groupedItems.keys.elementAt(index);
                    return _buildCartItemTile(name, groupedItems[name]!.length, cart.getItemTotal(name), themeColor);
                  },
                );
              },
            ),
          ),
          _buildCartFooter(context, themeColor),
        ],
      ),
    );
  }

  Widget _buildCartItemTile(String name, int count, double total, Color themeColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: themeColor.withOpacity(0.05),
        border: Border(bottom: BorderSide(color: Colors.grey[100]!)),
      ),
      child: Row(
        children: [
          Expanded(child: Text(name, style: const TextStyle(fontSize: 14))),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(color: themeColor, borderRadius: BorderRadius.circular(10)),
            child: Text('×$count', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 10),
          Text('\$${total.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.bold, color: themeColor)),
        ],
      ),
    );
  }

  Widget _buildCartFooter(BuildContext context, Color themeColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey[300]!, width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('Total', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Consumer<CartModel>(
            builder: (context, cart, _) => Text(
              '\$${cart.totalPrice.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: themeColor),
            ),
          ),
        ],
      ),
    );
  }
}