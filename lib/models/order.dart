class OrderItem {
  final String id;
  final double amount;
  final DateTime dateTime;
  final List<OrderProduct> products;
  final String status; // e.g. 'Pending', 'Shipped', 'Delivered'

  OrderItem({
    required this.id,
    required this.amount,
    required this.dateTime,
    required this.products,
    this.status = 'Pending',
  });
}

class OrderProduct {
  final String id;
  final String name;
  final int quantity;
  final double price;
  final String imageUrl;

  OrderProduct({
    required this.id,
    required this.name,
    required this.quantity,
    required this.price,
    
    this.imageUrl = '',
    
  });
}