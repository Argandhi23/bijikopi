import 'package:flutter/material.dart';
import 'package:project_bijikopi/screens/home_screen.dart';
import 'package:project_bijikopi/screens/home_screen2.dart';
import 'package:project_bijikopi/screens/register_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32.0), // Padding horizontal
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Logo Aplikasi
              Image.asset('assets/logo.png', height: 120), // Tinggi disesuaikan agar tidak terlalu besar
              const SizedBox(height: 32),

              // Teks "Log In Now"
              const Text(
                'Log In Now',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),

              // Teks deskripsi
              const Text(
                'Please login to continue using our app',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),

              // Input Email
              _buildTextField(label: 'Email', keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 20), // Spasi antar input

              // Input Password
              _buildTextField(label: 'Password', obscureText: true),
              const SizedBox(height: 48), // Spasi sebelum tombol login

              // Tombol Login
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black, // Warna tombol hitam
                  foregroundColor: Colors.white, // Warna teks putih
                  minimumSize: const Size(double.infinity, 50), // Lebar penuh, tinggi 50
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12), // Border radius lebih besar
                  ),
                  elevation: 5, // Sedikit efek bayangan
                ),
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => const HomeScreen2()),
                  );
                },
                child: const Text(
                  'Log In',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 24), // Spasi sebelum teks "Don't have an account?"

              // Teks "Don't have an account? Sign Up"
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: Colors.black),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => const RegisterScreen()),
                      );
                    },
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(
                        color: Colors.black, // Warna hitam untuk "Sign Up"
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget pembantu untuk membuat TextField
  Widget _buildTextField({required String label, bool obscureText = false, TextInputType keyboardType = TextInputType.text}) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.black54), // Warna label abu-abu
        filled: true,
        fillColor: Colors.white, // Latar belakang input putih
        contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12), // Border radius lebih besar
          borderSide: const BorderSide(color: Colors.black26), // Border abu-abu muda
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.black26),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.black), // Border hitam saat fokus
        ),
      ),
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.black), // Warna teks input hitam
      cursorColor: Colors.black, // Warna kursor hitam
    );
  }
}