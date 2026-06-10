import 'package:flutter/material.dart';
import 'main.dart'; // Imports your main file so we can navigate to StudentFormScreen

class MobileLoginPage extends StatefulWidget {
  const MobileLoginPage({super.key});

  @override
  State<MobileLoginPage> createState() => _MobileLoginPageState();
}

class _MobileLoginPageState extends State<MobileLoginPage> {
  // Controllers to spy on what the user types for login
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _loginErrorMessage = "";

  void _executeLoginCheck() {
    String username = _usernameController.text.trim();
    String password = _passwordController.text.trim();

    // Verification check using standard school testing credentials
    if (username == "admin@school.ac.ke" && password == "pass123") {
      setState(() {
        _loginErrorMessage = ""; // Clear any errors
      });

      // Clear the text fields so they are blank if the user logs out later
      _usernameController.clear();
      _passwordController.clear();

      // Navigate forward to your Student Registration Form Screen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const StudentFormScreen()),
      );
    } else {
      // If credentials fail, update the error message text inline
      setState(() {
        _loginErrorMessage = "❌ Access Denied! Incorrect username or password.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7), // Clean light gray
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.lock_person, size: 80, color: Colors.orange),
              const SizedBox(height: 16),
              const Text(
                "Portal Security Login",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              const SizedBox(height: 8),
              const Text(
                "Please authenticate to access the registry",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 32),

              // Username input box
              TextField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: "Username (admin@school.ac.ke)",
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
              ),
              const SizedBox(height: 16),

              // Password input box
              TextField(
                controller: _passwordController,
                obscureText: true, // Hides the password characters as dots
                decoration: const InputDecoration(
                  labelText: "Password (pass123)",
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              const SizedBox(height: 24),

              // Sign In Button
              ElevatedButton(
                onPressed: _executeLoginCheck,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text("AUTHENTICATE SYSTEM", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
              const SizedBox(height: 24),

              // Error display message line
              Text(
                _loginErrorMessage,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ],
          ),
          ),
      ),
    );
  }
}
