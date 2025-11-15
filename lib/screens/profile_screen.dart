import 'package:flutter/material.dart';
import 'package:ecommerce_app/providers/user_provider.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  static const routeName = '/profile';
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _name;

  @override
  void initState() {
    super.initState();
    _name = Provider.of<UserProvider>(context, listen: false).userName ?? 'Guest';
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final name = _name.trim();
    final email = '$name@gmail.com'.toLowerCase().replaceAll(' ', '');

    Provider.of<UserProvider>(context, listen: false)
        .setUser(name, email: email);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile saved!'), backgroundColor: Color(0xFFE040FB)),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final autoEmail = '${_name.toLowerCase().replaceAll(' ', '')}@gmail.com';

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Edit Profile', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const CircleAvatar(radius: 50, backgroundColor: Color(0xFFE040FB), child: Icon(Icons.person_rounded, size: 60, color: Colors.white)),
              const SizedBox(height: 40),

              TextFormField(
                initialValue: _name,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Your Name',
                  prefixIcon: Icon(Icons.person_rounded, color: Color(0xFFE040FB)),
                  filled: true, fillColor: Colors.white10,
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16)), borderSide: BorderSide.none),
                ),
                validator: (v) => v!.trim().length < 2 ? 'Name too short' : null,
                onChanged: (v) => setState(() => _name = v),
              ),

              const SizedBox(height: 20),

              TextFormField(
                initialValue: autoEmail,
                enabled: false,
                style: const TextStyle(color: Colors.white70),
                decoration: const InputDecoration(
                  labelText: 'Email (auto-generated)',
                  prefixIcon: Icon(Icons.email_rounded, color: Colors.white38),
                  filled: true, fillColor: Colors.white10,
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16)), borderSide: BorderSide.none),
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity, height: 56,
                child: ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE040FB), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                  child: const Text('Save Changes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}