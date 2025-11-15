// lib/main.dart
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:ecommerce_app/providers/orders_provider.dart';
import 'package:ecommerce_app/providers/product_provider.dart';
import 'package:ecommerce_app/providers/user_provider.dart';
import 'package:ecommerce_app/screens/cart_screen.dart';
import 'package:ecommerce_app/screens/contact_support_screen.dart';     // ← ADDED
import 'package:ecommerce_app/screens/help_center_screen.dart';
import 'package:ecommerce_app/screens/home_screen.dart';
import 'package:ecommerce_app/screens/login_screen.dart';
import 'package:ecommerce_app/screens/delivery_address_screen.dart';
import 'package:ecommerce_app/screens/orders_screen.dart';
import 'package:ecommerce_app/screens/product_detail_screen.dart';
import 'package:ecommerce_app/screens/profile_screen.dart';
import 'package:ecommerce_app/screens/favourites_screen.dart';           // ← Renamed to match class name
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:device_preview/device_preview.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true, // Set to false before release
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => OrdersProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: MaterialApp(
        title: 'KeyClack',
        debugShowCheckedModeBanner: false,
        useInheritedMediaQuery: true,
        locale: DevicePreview.locale(context),
        builder: DevicePreview.appBuilder,
        theme: ThemeData(
          scaffoldBackgroundColor: const Color(0xFF0F0F1A),
          fontFamily: 'SF Pro',
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE040FB)),
          useMaterial3: true,
        ),
        routes: {
          '/': (_) => const LoginScreen(),
          HomeScreen.routeName: (_) => const HomeScreen(),
          CartScreen.routeName: (_) => const CartScreen(),
          OrdersScreen.routeName: (_) => const OrdersScreen(),
          WishlistScreen.routeName: (_) => const WishlistScreen(),
          ProductDetailScreen.routeName: (_) => const ProductDetailScreen(),
          ProfileScreen.routeName: (_) => const ProfileScreen(),
          HelpCenterScreen.routeName: (_) => const HelpCenterScreen(),
          ContactSupportScreen.routeName: (_) => const ContactSupportScreen(), // ← FIXED
          DeliveryAddressScreen.routeName: (_) => const DeliveryAddressScreen(), // ← FIXED
        },
        initialRoute: '/',
      ),
    );
  }
}