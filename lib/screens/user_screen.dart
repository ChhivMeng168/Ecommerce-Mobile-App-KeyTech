// lib/screens/user_screen.dart
import 'package:ecommerce_app/providers/user_provider.dart';
import 'package:ecommerce_app/screens/contact_support_screen.dart';
import 'package:ecommerce_app/screens/help_center_screen.dart';     // ← ADDED
import 'package:ecommerce_app/screens/orders_screen.dart';
import 'package:ecommerce_app/screens/favourites_screen.dart';
import 'package:ecommerce_app/screens/delivery_address_screen.dart';
import 'package:ecommerce_app/screens/profile_screen.dart';
import 'package:ecommerce_app/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({Key? key}) : super(key: key);

  Widget _buildTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      leading: CircleAvatar(
        radius: 24,
        backgroundColor: (iconColor ?? const Color(0xFFE040FB)).withOpacity(0.2),
        child: Icon(icon, color: iconColor ?? const Color(0xFFE040FB), size: 26),
      ),
      title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16)),
      subtitle: subtitle != null
          ? Text(subtitle, style: const TextStyle(color: Colors.white60, fontSize: 14))
          : null,
      trailing: const Icon(Icons.chevron_right_rounded, color: Colors.white60),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context);
    final name = user.userName ?? 'Guest User';
    final email = user.userEmail ?? 'guest@keyclack.com';

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Account',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 26),
        ),
      ),
      body: Column(
        children: [
          // Profile Header
          Container(
            padding: const EdgeInsets.fromLTRB(20, 40, 20, 30),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 44,
                  backgroundColor: const Color(0xFFE040FB).withOpacity(0.3),
                  child: const Icon(Icons.person_rounded, size: 56, color: Color(0xFFE040FB)),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.white)),
                      const SizedBox(height: 6),
                      Text(email, style: const TextStyle(fontSize: 15, color: Colors.white60)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Menu List
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildTile(
                  context,
                  icon: Icons.account_circle_rounded,
                  title: 'View Profile',
                  subtitle: 'Edit name, email, and preferences',
                  iconColor: const Color(0xFFE040FB),
                  onTap: () => Navigator.of(context).pushNamed(ProfileScreen.routeName),
                ),
                _buildTile(
                  context,
                  icon: Icons.shopping_bag_rounded,
                  title: 'My Orders',
                  subtitle: 'View your order history',
                  iconColor: const Color(0xFF00E5FF),
                  onTap: () => Navigator.of(context).pushNamed(OrdersScreen.routeName),
                ),
                _buildTile(
                  context,
                  icon: Icons.favorite_rounded,
                  title: 'Wishlist',
                  subtitle: 'Your saved keyboards',
                  iconColor: const Color(0xFFFF4081),
                  onTap: () => Navigator.of(context).pushNamed(WishlistScreen.routeName),
                ),

                const Divider(height: 40, thickness: 1, color: Colors.white10, indent: 20, endIndent: 20),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Text('Support & Info', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w600, fontSize: 15)),
                ),

                _buildTile(
                  context,
                  icon: Icons.help_rounded,
                  title: 'Help Center',
                  subtitle: 'FAQs, shipping, returns',
                  iconColor: const Color(0xFF64FFDA),
                  onTap: () => Navigator.of(context).pushNamed(HelpCenterScreen.routeName),
                ),
                _buildTile(
                  context,
                  icon: Icons.policy_rounded,
                  title: 'Terms & Policies',
                  subtitle: 'Privacy, refund policy',
                  iconColor: const Color(0xFFFFD93D),
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Terms & Policies'), backgroundColor: Color(0xFFE040FB)),
                  ),
                ),
                _buildTile(
                  context,
                  icon: Icons.location_on_rounded,
                  title: 'Delivery Addresses',
                  subtitle: 'Manage shipping locations',
                  iconColor: const Color(0xFFFF6B6B),
                  onTap: () => Navigator.of(context).pushNamed(DeliveryAddressScreen.routeName),
                ),
                _buildTile(
                  context,
                  icon: Icons.chat_bubble_rounded,
                  title: 'Contact Support',
                  iconColor: const Color(0xFFE040FB),
                  onTap: () => Navigator.of(context).pushNamed(ContactSupportScreen.routeName),
                ),

                const SizedBox(height: 40),

                // Logout Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: SizedBox(
                    height: 60,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          LoginScreen.routeName,
                          (route) => false,
                        );
                      },
                      icon: const Icon(Icons.logout_rounded, size: 28),
                      label: const Text('Logout', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF3B30),
                        foregroundColor: Colors.white,
                        elevation: 12,
                        shadowColor: const Color(0xFFFF3B30).withOpacity(0.6),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }
}