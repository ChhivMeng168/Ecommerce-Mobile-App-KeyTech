// lib/screens/delivery_address_screen.dart
import 'package:flutter/material.dart';

class DeliveryAddressScreen extends StatefulWidget {
  static const routeName = '/delivery-address';
  const DeliveryAddressScreen({Key? key}) : super(key: key);

  @override
  State<DeliveryAddressScreen> createState() => _DeliveryAddressScreenState();
}

class _DeliveryAddressScreenState extends State<DeliveryAddressScreen> {
  int? _selectedIndex;

  // Sample addresses (in real app: fetch from provider or API)
  final List<Map<String, String>> addresses = [
    {
      'name': 'Alex Chen',
      'phone': '+1 (555) 123-4567',
      'address': '123 Cherry Blossom St\nApt 4B, Tokyo District\nCalifornia 90210, USA',
      'tag': 'Home',
    },
    {
      'name': 'Alex Chen',
      'phone': '+1 (555) 987-6543',
      'address': '789 Neon Lights Ave\nSuite 12C, Cyber City\nNevada 89101, USA',
      'tag': 'Office',
    },
    {
      'name': 'Alex Chen',
      'phone': '+1 (555) 555-0000',
      'address': '456 RGB Lane\nUnit 8, Mechanical Town\nWashington 98101, USA',
      'tag': 'Apartment',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Delivery Address',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 26),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 16, 24, 8),
              child: Text(
                'Choose where to deliver your order',
                style: TextStyle(color: Colors.white60, fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: addresses.length,
                itemBuilder: (ctx, i) {
                  final addr = addresses[i];
                  final isSelected = _selectedIndex == i;

                  return GestureDetector(
                    onTap: () {
                      setState(() => _selectedIndex = i);
                      // In real app: save selected address to provider
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Delivery set to ${addr['tag']}'),
                          backgroundColor: const Color(0xFFE040FB),
                          behavior: SnackBarBehavior.floating,
                          shape: const StadiumBorder(),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(isSelected ? 0.12 : 0.07),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFFE040FB)
                              : Colors.white.withOpacity(0.15),
                          width: isSelected ? 2 : 1,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: const Color(0xFFE040FB).withOpacity(0.4),
                                  blurRadius: 20,
                                  spreadRadius: 2,
                                )
                              ]
                            : null,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: isSelected
                                    ? [const Color(0xFFE040FB), const Color(0xFF9C27B0)]
                                    : [Colors.white24, Colors.white10],
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              addr['tag'] == 'Home'
                                  ? Icons.home_rounded
                                  : addr['tag'] == 'Office'
                                      ? Icons.work_rounded
                                      : Icons.apartment_rounded,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      addr['name']!,
                                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFE040FB).withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        addr['tag']!,
                                        style: const TextStyle(color: Color(0xFFE040FB), fontSize: 12, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(addr['phone']!, style: const TextStyle(color: Colors.white60, fontSize: 14)),
                                const SizedBox(height: 6),
                                Text(
                                  addr['address']!,
                                  style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.4),
                                ),
                              ],
                            ),
                          ),
                          if (isSelected)
                            const Icon(Icons.check_circle_rounded, color: Color(0xFFE040FB), size: 28),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Add New Address Button
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                height: 60,
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Add New Address - Coming soon!'),
                        backgroundColor: Color(0xFFE040FB),
                        behavior: SnackBarBehavior.floating,
                        shape: StadiumBorder(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.add_circle_outline_rounded, size: 26),
                  label: const Text('Add New Address', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE040FB),
                    foregroundColor: Colors.white,
                    elevation: 12,
                    shadowColor: const Color(0xFFE040FB).withOpacity(0.5),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}