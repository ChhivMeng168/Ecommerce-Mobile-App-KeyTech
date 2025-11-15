// lib/screens/cart_screen.dart
import 'package:ecommerce_app/models/cart_item.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:ecommerce_app/providers/orders_provider.dart';
import 'package:ecommerce_app/screens/orders_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  static const routeName = '/cart';
  const CartScreen({Key? key}) : super(key: key);

  void _checkout(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);
    if (cart.items.isEmpty) return;

    Provider.of<OrdersProvider>(context, listen: false)
        .addOrder(cart.items.values.toList(), cart.totalAmount);
    cart.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Order placed successfully!'),
        backgroundColor: Color(0xFFE040FB),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(20),
        shape: StadiumBorder(),
      ),
    );

    Navigator.of(context).pushReplacementNamed(OrdersScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text('My Cart', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 26)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: cart.items.isEmpty
          ? _buildEmptyState()
          : Column(
              children: [
                const SizedBox(height: 10),

                // Total Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF9C27B0), Color(0xFFE040FB)]),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [BoxShadow(color: const Color(0xFFE040FB).withOpacity(0.5), blurRadius: 25, spreadRadius: 3)],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Amount', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      Text('\$${cart.totalAmount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900)),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Checkout Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SizedBox(
                    height: 64,
                    child: ElevatedButton(
                      onPressed: () => _checkout(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE040FB),
                        elevation: 12,
                        shadowColor: const Color(0xFFE040FB).withOpacity(0.7),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                      ),
                      child: const Text('Checkout Now', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Cart Items List
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: cart.items.length,
                    itemBuilder: (_, i) {
                      final item = cart.items.values.toList()[i];
                      final id = cart.items.keys.toList()[i];
                      return CartItemCard(cartItem: item, productId: id);
                    },
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag_outlined, size: 120, color: Colors.white24),
          const SizedBox(height: 24),
          const Text('Your cart is empty', style: TextStyle(color: Colors.white70, fontSize: 22, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          const Text('Add items and come back!', style: TextStyle(color: Colors.white38, fontSize: 16)),
        ],
      ),
    );
  }
}

// FIXED: No more overflow!
class CartItemCard extends StatelessWidget {
  final CartItem cartItem;
  final String productId;

  const CartItemCard({Key? key, required this.cartItem, required this.productId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(cartItem.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(color: Colors.red.shade600, borderRadius: BorderRadius.circular(20)),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 30),
        child: const Icon(Icons.delete_forever_rounded, size: 44, color: Colors.white),
      ),
      confirmDismiss: (_) => showDialog(
        context: context,
        builder: (_) => AlertDialog(
          backgroundColor: const Color(0xFF1A1A2E),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('Remove Item?', style: TextStyle(color: Colors.white)),
          content: Text('Delete "${cartItem.name}"?', style: const TextStyle(color: Colors.white70)),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel', style: TextStyle(color: Colors.white60))),
            TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete', style: TextStyle(color: Colors.red))),
          ],
        ),
      ),
      onDismissed: (_) => Provider.of<CartProvider>(context, listen: false).removeItem(productId),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.07),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.12)),
        ),
        child: Row(
          children: [
            // Product Image
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(cartItem.imageUrl, width: 90, height: 90, fit: BoxFit.cover),
            ),
            const SizedBox(width: 16),

            // Product Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(cartItem.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 6),
                  Text('\$${cartItem.price.toStringAsFixed(2)} each', style: const TextStyle(color: Colors.white60)),
                  const SizedBox(height: 8),
                  Text('\$${cartItem.totalPrice.toStringAsFixed(2)}', style: const TextStyle(color: Color(0xFFE040FB), fontSize: 20, fontWeight: FontWeight.w900)),
                ],
              ),
            ),

            // Quantity Controls
            Column(
              children: [
                _qtyButton(Icons.remove, () => Provider.of<CartProvider>(context, listen: false).removeSingleItem(productId)),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text('${cartItem.quantity}', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                ),
                _qtyButton(Icons.add, () => Provider.of<CartProvider>(context, listen: false).addItem(productId, cartItem.name, cartItem.price, cartItem.imageUrl)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFFE040FB).withOpacity(0.25),
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFE040FB), width: 1.5),
        ),
        child: Icon(icon, color: const Color(0xFFE040FB), size: 20),
      ),
    );
  }
}