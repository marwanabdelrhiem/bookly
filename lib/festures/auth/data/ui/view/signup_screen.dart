import 'package:flutter/material.dart';
import 'package:bookly/core/routing/routes.dart';

import '../../../../../core/network/auth_api_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _controllers = {
    'userName': TextEditingController(),
    'email': TextEditingController(),
    'password': TextEditingController(),
    'cPassword': TextEditingController(),
    'address': TextEditingController(),
    'phone': TextEditingController(),
  };
  bool _isLoading = false;

  // الكلاس الجديد
  final AuthApiService _api = AuthApiService();

  Future<void> _signup() async {
    if (_controllers['password']!.text.trim() != _controllers['cPassword']!.text.trim()) {
      _showMsg('Passwords do not match.');
      return;
    }

    setState(() => _isLoading = true);
    try {
      final res = await _api.signup(
        _controllers['userName']!.text.trim(),
        _controllers['email']!.text.trim(),
        _controllers['password']!.text.trim(),
        _controllers['cPassword']!.text.trim(),
        _controllers['address']!.text.trim(),
        _controllers['phone']!.text.trim(),
      );
      if (res['status'] == 'success') {
        _showMsg('Signup successful!');
        Navigator.pushReplacementNamed(context, Routes.login);
      } else {
        _showMsg(res['message'] ?? 'Signup failed');
      }
    } catch (e) {
      _showMsg('Error: $e');
    }
    setState(() => _isLoading = false);
  }

  void _showMsg(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  Widget _field(String label, String key, {bool pass = false, bool email = false}) {
    return TextField(
      controller: _controllers[key],
      obscureText: pass,
      keyboardType: email ? TextInputType.emailAddress : TextInputType.text,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Colors.grey.withOpacity(0.2),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(5), borderSide: BorderSide.none),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Text('Sign Up', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              _field('Username', 'userName'),
              const SizedBox(height: 16),
              _field('Email', 'email', email: true),
              const SizedBox(height: 16),
              _field('Password', 'password', pass: true),
              const SizedBox(height: 16),
              _field('Confirm Password', 'cPassword', pass: true),
              const SizedBox(height: 16),
              _field('Address', 'address'),
              const SizedBox(height: 16),
              _field('Phone', 'phone'),
              const SizedBox(height: 24),
              _isLoading
                  ? const CircularProgressIndicator(color: Colors.red)
                  : ElevatedButton(
                onPressed: _signup,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Sign Up', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, Routes.login),
                child: const Text("Already have an account? Sign In", style: TextStyle(color: Colors.white70)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}