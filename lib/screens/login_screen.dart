import 'package:flutter/material.dart';
import 'package:ecommerce_app/screens/home_screen.dart';
import 'package:ecommerce_app/providers/user_provider.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 1));

    final name = _nameController.text.trim();

    Provider.of<UserProvider>(context, listen: false)
        .setUser(name, email: '$name@gmail.com'.toLowerCase().replaceAll(' ', ''));

    Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 80),
                Center(
                  child: Column(
                    children: [
                      Container(
                        height: 100, width: 100,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(colors: [Color(0xFF7B2CDF), Color(0xFFC77DFF)]),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: const Color(0xFF7B2CDF).withOpacity(0.6), blurRadius: 30, spreadRadius: 5),
                          ],
                        ),
                        child: const Icon(Icons.auto_awesome_rounded, size: 50, color: Colors.white),
                      ),
                      const SizedBox(height: 30),
                      const Text('Welcome to KeyTech!', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: Colors.white)),
                      const Text('Enter your details', style: TextStyle(fontSize: 16, color: Colors.white70)),
                    ],
                  ),
                ),
                const SizedBox(height: 60),

                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nameController,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: 'Your Name',
                          prefixIcon: Icon(Icons.person_rounded, color: Color(0xFFC77DFF)),
                          filled: true, fillColor: Colors.white10,
                          border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16)), borderSide: BorderSide.none),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16)), borderSide: BorderSide(color: Color(0xFFC77DFF), width: 2)),
                        ),
                        validator: (v) => v!.trim().length < 2 ? 'Name too short' : null,
                      ),
                      const SizedBox(height: 20),

                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: 'Password',
                          prefixIcon: Icon(Icons.lock_rounded, color: Color(0xFFC77DFF)),
                          filled: true, fillColor: Colors.white10,
                          border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16)), borderSide: BorderSide.none),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16)), borderSide: BorderSide(color: Color(0xFFC77DFF), width: 2)),
                        ),
                        validator: (v) => v!.length < 4 ? 'Password too weak' : null,
                      ),
                      const SizedBox(height: 32),

                      SizedBox(
                        width: double.infinity, height: 56,
                        child: _isLoading
                            ? const Center(child: CircularProgressIndicator(color: Color(0xFFC77DFF)))
                            : ElevatedButton(
                                onPressed: _submit,
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                                child: Ink(
                                  decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF9C27B0), Color(0xFFE040FB)]), borderRadius: BorderRadius.all(Radius.circular(16))),
                                  child: Container(
                                    alignment: Alignment.center,
                                    height: 56,
                                    child: const Text('Login', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                                  ),
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}