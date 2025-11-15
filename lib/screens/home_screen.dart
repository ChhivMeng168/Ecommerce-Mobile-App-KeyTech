import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Added only for BackdropFilter
import 'dart:ui'; // Import for ImageFilter
import 'package:ecommerce_app/providers/product_provider.dart';
import 'package:ecommerce_app/screens/cart_screen.dart';
import 'package:ecommerce_app/screens/product_detail_screen.dart';
import 'package:ecommerce_app/screens/user_screen.dart';
import 'package:ecommerce_app/widgets/cart_badge.dart';
import 'package:ecommerce_app/widgets/product_card.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';

  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  bool _isCartPressed = false;

  void _onCartTapped() {
    setState(() => _selectedIndex = 1);
  }
 
  Widget _homePage(ProductProvider productProvider) {
    final products = productProvider.items;
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'KeyTech',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        actions: [
          GestureDetector(
            onTapDown: (_) {
              setState(() {
                _isCartPressed = true;
              });
            },
            onTapUp: (_) {
              _onCartTapped();
            },
            onTapCancel: () {
              setState(() {
                _isCartPressed = false;
              });
            },
            child: Transform.scale(
              scale: _isCartPressed ? 1.1 : 1.0,
              child: Container(
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _isCartPressed ? const Color(0xFFE040FB).withOpacity(0.3) : Colors.white.withOpacity(0.1),
                  border: Border.all(color: Colors.white.withOpacity(0.3), width: 1.5),
                  boxShadow: _isCartPressed
                      ? [BoxShadow(color: const Color(0xFFE040FB).withOpacity(0.6), blurRadius: 20)]
                      : null,
                ),
                child: const CartBadge(
                  onPressed: null,
                  child: Icon(Icons.shopping_cart_rounded, color: Colors.white, size: 26),
                ),
              ),
            ),
          ),
        ],
      ),
      body: productProvider.isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFFE040FB)))
          : RefreshIndicator(
              color: const Color(0xFFE040FB),
              onRefresh: () async {},
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      const Text(
                        'Featured Products',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 20),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.75,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        itemCount: products.length,
                        itemBuilder: (ctx, i) => GestureDetector(
                          onTap: () {
                            try {
                              Navigator.of(context).pushNamed(
                                ProductDetailScreen.routeName,
                                arguments: products[i].id,
                              );
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Error: $e')),
                              );
                            }
                          },
                          child: ProductCard(product: products[i]),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  List<Widget> _pages(ProductProvider productProvider) => [
        _homePage(productProvider),
        const CartScreen(),
        const UserScreen(),
      ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages(productProvider),
      ),
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: BottomNavigationBar(
            backgroundColor: Colors.white.withOpacity(0.08),
            unselectedItemColor: Colors.white60,
            selectedItemColor: const Color(0xFFE040FB),
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart_outlined),
                activeIcon: Icon(Icons.shopping_cart_rounded),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline_rounded),
                activeIcon: Icon(Icons.person_rounded),
                label: 'Account',
              ),
            ],
          ),
        ),
      ),
    );
  }
}