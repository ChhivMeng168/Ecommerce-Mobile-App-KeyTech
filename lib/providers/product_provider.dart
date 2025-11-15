// lib/providers/product_provider.dart
import 'package:flutter/foundation.dart';
import 'package:ecommerce_app/models/product.dart';

class ProductProvider with ChangeNotifier {
  bool _isLoading = true;
  bool get isLoading => _isLoading;

  final List<Product> _items = [
    Product(
      id: 'p1',
      name: 'KBDfans Bella',
      description: '75% hot-swap, aluminum case, gasket mount, RGB',
      price: 299.00,
      imageUrl:
          'https://kbdfans.com/cdn/shop/files/8_d28c19ae-220f-4149-982d-046fe7ae4927_720x.jpg?v=1763023296',
      category: 'Keyboards',
      rating: 5,
    ),
    Product(
      id: 'p2',
      name: 'KBDfans Tofu60 2.0',
      description: '60% CNC aluminum case, hot-swap PCB, per-key RGB',
      price: 189.00,
      imageUrl:
          'https://kbdfans.com/cdn/shop/files/1_8fb6047d-e1fa-443b-b5dc-b2afcc7a9f93_720x.jpg?v=1761899631',
      category: 'Keyboards',
      rating: 5,
    ),
    Product(
      id: 'p3',
      name: 'KBDfans Odin V2',
      description: 'Full-size with brass weight, tri-mode wireless, QMK',
      price: 399.00,
      imageUrl:
          'https://kbdfans.com/cdn/shop/files/2_ccfee209-c0b9-4d09-9686-e0b5cadd0b04_720x.jpg?v=1762419181',
      category: 'Keyboards',
      rating: 5,
    ),
    Product(
      id: 'p4',
      name: 'KBDfans Majestic',
      description: '65% layout, frosted acrylic, south-facing LEDs',
      price: 259.00,
      imageUrl:
          'https://kbdfans.com/cdn/shop/files/6_9c38d45b-19e9-4503-941d-4dd8129da3fe_720x.jpg?v=1763107319',
      category: 'Keyboards',
      rating: 5,
    ),
    Product(
      id: 'p5',
      name: 'KBDfans Dusk',
      description: 'Minimal 40% ortholinear, low-profile, Bluetooth',
      price: 179.00,
      imageUrl:
          'https://kbdfans.com/cdn/shop/files/2_77aac19d-2868-485a-8fa9-5d3fb860a982_720x.jpg?v=1741663522',
      category: 'Keyboards',
      rating: 5,
    ),
    Product(
      id: 'p6',
      name: 'NuPhy Node 75',
      description: 'Low-profile, aluminum, magnetic switches, lunar white',
      price: 139.99,
      imageUrl:
          'https://nuphy.com/cdn/shop/files/NuPhy_Node_75_Low-Profile_Lunar_White_v2_1800x1800.jpg?v=1763019985',
      category: 'Keyboards',
      rating: 5,
    ),
    Product(
      id: 'p7',
      name: 'NuPhy Air75 V2',
      description: 'Ultra-slim 75%, hot-swap, tri-mode wireless, mint',
      price: 129.99,
      imageUrl:
          'https://nuphy.com/cdn/shop/files/Main01_7d611789-20ee-49f3-ac87-b9f0c172f51c_1800x1800.jpg?v=1748312188',
      category: 'Keyboards',
      rating: 5,
    ),
    Product(
      id: 'p8',
      name: 'NuPhy Halo75 V2',
      description: '75% premium gasket mount, Obsidian Black, RGB halo',
      price: 149.99,
      imageUrl:
          'https://nuphy.com/cdn/shop/files/nuphy-Halo75-V2-IO-ObsidianBlack-mechanical-keyboard_01_1800x1800.jpg?v=1759042203',
      category: 'Keyboards',
      rating: 5,
    ),
  ];

  List<Product> get items => List.unmodifiable(_items);

  Product findById(String id) {
    return _items.firstWhere((p) => p.id == id, orElse: () => _items[0]);
  }

  List<Product> get favoriteItems {
    return _items.where((p) => p.isFavorite).toList();
  }

  ProductProvider() {
    _init();
  }

  Future<void> _init() async {
    await Future.delayed(const Duration(seconds: 2));
    _isLoading = false;
    notifyListeners();
  }

  void toggleFavoriteStatus(String id) {
    final index = _items.indexWhere((p) => p.id == id);
    if (index >= 0) {
      final old = _items[index];
      _items[index] = Product(
        id: old.id,
        name: old.name,
        description: old.description,
        price: old.price,
        imageUrl: old.imageUrl,
        category: old.category,
        rating: old.rating,
        isFavorite: !old.isFavorite,
      );
      notifyListeners();
    }
  }
}