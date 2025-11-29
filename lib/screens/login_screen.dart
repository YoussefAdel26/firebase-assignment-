import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';
import 'register_screen.dart'; // Added navigation to RegisterScreen

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLoading = false;
  String? error;

  // Add the dispose method to clean up controllers
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // Helper function to handle the login logic
  Future<void> _loginUser() async {
    setState(() {
      isLoading = true;
      error = null;
    });

    final result = await context.read<AuthService>().login(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    setState(() {
      isLoading = false;
      error = result;
    });

    // Note: If login is successful (result == null), the StreamBuilder in main.dart
    // handles navigation automatically, but your existing navigation is fine too.
    if (result == null) {
      // Optional: Navigate to HomeScreen (though main.dart handles this via stream)
      if (mounted) { 
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomeScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Note: Provider.of<AuthService>(context) is typically used for listening.
    // We can use context.read<AuthService>() within the onPressed, or keep Provider.of here.
    // Since we only use the provider inside an async function, we will use context.read inside _loginUser().
    
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            if (error != null)
              Text(error!, style: const TextStyle(color: Colors.red)),
            
            // Login Button
            isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _loginUser,
                    child: const Text("Login"),
                  ),
            
            const SizedBox(height: 10),
            
            // 💡 Added: Link to Registration Screen
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RegisterScreen()),
                );
              },
              child: const Text("Don't have an account? Register"),
            ),
          ],
        ),
      ),
    );
  }
}