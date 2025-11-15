// lib/screens/contact_support_screen.dart
import 'package:flutter/material.dart';

class ContactSupportScreen extends StatelessWidget {
  static const routeName = '/contact-support';
  const ContactSupportScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Contact Support',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 26),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(          // ← THIS FIXES THE OVERFLOW
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Big Support Icon
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF9C27B0), Color(0xFFE040FB)]),
                  borderRadius: BorderRadius.circular(55),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFE040FB).withOpacity(0.5),
                      blurRadius: 25,
                      spreadRadius: 3,
                    ),
                  ],
                ),
                child: const Icon(Icons.support_agent_rounded, size: 64, color: Colors.white),
              ),

              const SizedBox(height: 28),

              const Text(
                'We\'re here to help!',
                style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 12),

              const Text(
                'Our team typically responds within 2 hours.\nFeel free to reach out anytime.',
                style: TextStyle(color: Colors.white60, fontSize: 15.5, height: 1.6),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              // Contact Options
              _optionTile(
                icon: Icons.email_rounded,
                title: 'Email Us',
                subtitle: 'support@keyclack.com',
                onTap: () => _showCopySnackBar(context, 'support@keyclack.com'),
              ),
              _optionTile(
                icon: Icons.chat_rounded,
                title: 'Live Chat',
                subtitle: 'Available 9AM – 9PM EST',
                onTap: () => _showComingSoon(context),
              ),
              _optionTile(
                icon: Icons.discord_rounded,
                title: 'Discord Server',
                subtitle: 'Join our community',
                onTap: () => _showComingSoon(context),
              ),

              const Spacer(),

              // Final Note
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.07),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.12)),
                ),
                child: const Text(
                  'Average response time: < 2 hours\nWe reply to every message',
                  style: TextStyle(color: Colors.white70, fontSize: 14.5),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 16), // ← Safe bottom spacing
            ],
          ),
        ),
      ),
    );
  }

  Widget _optionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      leading: CircleAvatar(
        radius: 26,
        backgroundColor: const Color(0xFFE040FB).withOpacity(0.2),
        child: Icon(icon, color: const Color(0xFFE040FB), size: 28),
      ),
      title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 17)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.white60, fontSize: 14)),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white38, size: 17),
    );
  }

  void _showCopySnackBar(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Email copied: $text'),
        backgroundColor: const Color(0xFFE040FB),
        behavior: SnackBarBehavior.floating,
        shape: const StadiumBorder(),
        margin: const EdgeInsets.all(16),
        action: SnackBarAction(
          label: 'COPY',
          textColor: Colors.white,
          onPressed: () {
            // Clipboard.setData(ClipboardData(text: text)); // Uncomment when ready
          },
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Coming soon!'),
        backgroundColor: Color(0xFFE040FB),
        behavior: SnackBarBehavior.floating,
        shape: StadiumBorder(),
      ),
    );
  }
}