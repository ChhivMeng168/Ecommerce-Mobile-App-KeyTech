// lib/screens/help_center_screen.dart
import 'package:flutter/material.dart';

class HelpCenterScreen extends StatelessWidget {
  static const routeName = '/help-center';
  const HelpCenterScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Help Center',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 26),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF9C27B0), Color(0xFFE040FB)]),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: const Color(0xFFE040FB).withOpacity(0.4), blurRadius: 20)],
              ),
              child: const Column(
                children: [
                  Icon(Icons.headset_mic_rounded, size: 64, color: Colors.white),
                  SizedBox(height: 16),
                  Text('How can we help you?', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Support for orders, shipping & products', style: TextStyle(color: Colors.white70, fontSize: 16)),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Support Options
            _tile(Icons.question_answer_rounded, 'FAQs', 'Common questions', () => _showFAQs(context)),
            _tile(Icons.local_shipping_rounded, 'Track Order', 'View your orders', () => Navigator.pushNamed(context, '/orders')),
            _tile(Icons.email_rounded, 'Email Us', 'support@keyclack.com', () => _showEmailDialog(context)),
            _tile(Icons.chat_rounded, 'Live Chat', 'Available 9AM–9PM EST', () => _showComingSoon(context)),
            _tile(Icons.discord_rounded, 'Discord Community', 'Join our server', () => _showComingSoon(context)),
            _tile(Icons.policy_rounded, 'Return Policy', '30-day returns • 2-year warranty', () => _showPolicy(context)),

            const SizedBox(height: 40),

            // Footer
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.07),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withOpacity(0.12)),
              ),
              child: const Column(
                children: [
                  Text('Need help right now?', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text('Average response time: < 2 hours', style: TextStyle(color: Colors.white60)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tile(IconData icon, String title, String subtitle, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.12)),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF9C27B0), Color(0xFFE040FB)]), borderRadius: BorderRadius.all(Radius.circular(16))),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white60)),
        trailing: const Icon(Icons.chevron_right_rounded, color: Colors.white38),
      ),
    );
  }

  void _showFAQs(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.9,
        builder: (_, controller) => Container(
          decoration: const BoxDecoration(color: Color(0xFF0F0F1A), borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
          padding: const EdgeInsets.all(24),
          child: ListView(
            controller: controller,
            children: [
              Center(child: Container(width: 60, height: 6, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(3)))),
              const SizedBox(height: 20),
              const Text('Frequently Asked Questions', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              _faq('When will my order ship?', 'Most orders ship within 24–48 hours.'),
              _faq('Do you ship internationally?', 'Yes! Worldwide shipping available.'),
              _faq('What is your return policy?', '30-day hassle-free returns.'),
              _faq('Are keyboards hot-swappable?', 'Yes, all our boards are hot-swap.'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _faq(String q, String a) => ExpansionTile(
        title: Text(q, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        children: [Padding(padding: const EdgeInsets.all(16), child: Text(a, style: const TextStyle(color: Colors.white70)))],
        iconColor: const Color(0xFFE040FB),
      );

  void _showPolicy(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.8,
        builder: (_, controller) => Container(
          decoration: const BoxDecoration(color: Color(0xFF0F0F1A), borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
          padding: const EdgeInsets.all(24),
          child: ListView(
            controller: controller,
            children: [
              Center(child: Container(width: 60, height: 6, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(3)))),
              const SizedBox(height: 20),
              const Text('Return & Warranty', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              const Text('• 30-day return window\n• Full refund or exchange\n• 2-year warranty\n• Free return shipping', style: TextStyle(color: Colors.white70, fontSize: 16, height: 1.6)),
            ],
          ),
        ),
      ),
    );
  }

  void _showEmailDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: const Text('Email Support', style: TextStyle(color: Colors.white)),
        content: const Text('support@keyclack.com', style: TextStyle(color: Colors.white70)),
        actions: <Widget>[
 TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close', style: TextStyle(color: Color(0xFFE040FB)))),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Coming soon!'), backgroundColor: Color(0xFFE040FB), duration: Duration(seconds: 2)),
    );
  }
}