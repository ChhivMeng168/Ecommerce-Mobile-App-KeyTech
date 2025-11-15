// lib/providers/orders_provider.dart
import 'package:flutter/foundation.dart';
import 'package:ecommerce_app/models/order.dart';
import 'package:ecommerce_app/models/cart_item.dart';

class OrdersProvider with ChangeNotifier {
  bool _isLoading = true;
  bool get isLoading => _isLoading;

  final List<OrderItem> _orders = [];
  List<OrderItem> get orders => List.unmodifiable(_orders);

  OrdersProvider() {
    _loadSampleOrders();
  }

  void clearOrders() {
    _orders.clear();
    notifyListeners();
  }

  void addOrder(List<CartItem> cartProducts, double total) {
    final newOrder = OrderItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      amount: total,
      dateTime: DateTime.now(),
      products: cartProducts
          .map((cp) => OrderProduct(
                id: cp.id,
                name: cp.name,
                quantity: cp.quantity,
                price: cp.price,
                imageUrl: cp.imageUrl,
              ))
          .toList(),
      status: 'Processing',
    );

    _orders.insert(0, newOrder);
    notifyListeners();
  }

  // PREMIUM KEYBOARD SAMPLE ORDERS
  Future<void> _loadSampleOrders() async {
    await Future.delayed(const Duration(seconds: 2));

    _orders.addAll([
      OrderItem(
        id: 'ORD001',
        amount: 448.00,
        dateTime: DateTime.now().subtract(const Duration(days: 1)),
        products: [
          OrderProduct(
            id: 'p1',
            name: 'KBDfans Bella',
            quantity: 1,
            price: 299.00,
            imageUrl: 'https://kbdfans.com/cdn/shop/files/8_d28c19ae-220f-4149-982d-046fe7ae4927_720x.jpg?v=1763023296',
          ),
          OrderProduct(
            id: 'p7',
            name: 'NuPhy Air75 V2',
            quantity: 1,
            price: 149.00,
            imageUrl: 'https://nuphy.com/cdn/shop/files/Main01_7d611789-20ee-49f3-ac87-b9f0c172f51c_1800x1800.jpg?v=1748312188',
          ),
        ],
        status: 'Delivered',
      ),
      OrderItem(
        id: 'ORD002',
        amount: 259.00,
        dateTime: DateTime.now().subtract(const Duration(days: 4)),
        products: [
          OrderProduct(
            id: 'p4',
            name: 'KBDfans Majestic',
            quantity: 1,
            price: 259.00,
            imageUrl: 'https://kbdfans.com/cdn/shop/files/6_9c38d45b-19e9-4503-941d-4dd8129da3fe_720x.jpg?v=1763107319',
          ),
        ],
        status: 'Shipped',
      ),
      OrderItem(
        id: 'ORD003',
        amount: 568.99,
        dateTime: DateTime.now().subtract(const Duration(days: 7)),
        products: [
          OrderProduct(
            id: 'p3',
            name: 'KBDfans Odin V2',
            quantity: 1,
            price: 399.00,
            imageUrl: 'https://kbdfans.com/cdn/shop/files/2_ccfee209-c0b9-4d09-9686-e0b5cadd0b04_720x.jpg?v=1762419181',
          ),
          OrderProduct(
            id: 'p8',
            name: 'NuPhy Halo75 V2',
            quantity: 1,
            price: 169.99,
            imageUrl: 'https://nuphy.com/cdn/shop/files/nuphy-Halo75-V2-IO-ObsidianBlack-mechanical-keyboard_01_1800x1800.jpg?v=1759042203',
          ),
        ],
        status: 'Processing',
      ),
      OrderItem(
        id: 'ORD004',
        amount: 189.00,
        dateTime: DateTime.now().subtract(const Duration(days: 12)),
        products: [
          OrderProduct(
            id: 'p2',
            name: 'KBDfans Tofu60 2.0',
            quantity: 1,
            price: 189.00,
            imageUrl: 'https://kbdfans.com/cdn/shop/files/1_8fb6047d-e1fa-443b-b5dc-b2afcc7a9f93_720x.jpg?v=1761899631',
          ),
        ],
        status: 'Delivered',
      ),
    ]);

    _isLoading = false;
    notifyListeners();
  }
}