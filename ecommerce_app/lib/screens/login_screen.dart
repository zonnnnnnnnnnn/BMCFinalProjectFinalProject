import 'package:ecommerce_app/screens/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

// --- Color Scheme Definitions ---
// Define the color schemes you can choose from
class AppColors {
  final Color primary;
  final Color accent;
  final Color background;
  final Color text;

  const AppColors({
    required this.primary,
    required this.accent,
    required this.background,
    required this.text,
  });
}

// 1. Fixed Black & Gold Scheme (Background Lightened)
const AppColors kBlackGold = AppColors(
  primary: Color(0xFFD4AF37), // Metallic Gold
  accent: Color(0xFFF7E9C8),  // Light Cream/Gold
  background: Color(0xFF2C2C2C), // Slightly Lighter Dark Grey/Black Background (was 0xFF1E1E1E)
  text: Color(0xFFFFFFFF),    // Pure White Text
);
// --- End Color Scheme Definitions ---


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Fixed Color Scheme
  final AppColors _currentColors = kBlackGold;


  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    // Authentication logic remains the same
    if (!_formKey.currentState!.validate()) {
      return;
    }
    setState(() {
      _isLoading = true;
    });

    try {
      await _auth.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
    } on FirebaseAuthException catch (e) {
      String message = 'An error occurred';
      if (e.code == 'user-not-found') {
        message = 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        message = 'Wrong password provided.';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      print(e);
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _currentColors.background, // Lighter fixed background color
      appBar: AppBar(
        title: Text('Login', style: TextStyle(color: _currentColors.text)),
        backgroundColor: _currentColors.background,
        elevation: 0,
        actions: const [
          SizedBox(width: 16),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Card(
              margin: const EdgeInsets.all(24.0),
              // Card background matches the new, slightly lighter background
              color: _currentColors.background,
              elevation: 10,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // --- Title ---
                      Text(
                        'Secure Sign In',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: _currentColors.text, // White text on dark background
                        ),
                      ),
                      const SizedBox(height: 24),

                      // --- Email Field (Icon Removed) ---
                      TextFormField(
                        controller: _emailController,
                        style: TextStyle(color: _currentColors.text),
                        decoration: InputDecoration(
                          labelText: 'Email',
                          labelStyle: TextStyle(color: _currentColors.accent),
                          border: const OutlineInputBorder(),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: _currentColors.primary, width: 2.0),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: _currentColors.accent.withOpacity(0.5)),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          if (!value.contains('@')) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // --- Password Field (Icon Removed) ---
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        style: TextStyle(color: _currentColors.text),
                        decoration: InputDecoration(
                          labelText: 'Password',
                          labelStyle: TextStyle(color: _currentColors.accent),
                          border: const OutlineInputBorder(),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: _currentColors.primary, width: 2.0),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: _currentColors.accent.withOpacity(0.5)),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 24),

                      // --- Login Button ---
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size.fromHeight(50),
                            backgroundColor: _currentColors.primary, // Gold background
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 5,
                          ),
                          onPressed: _login,
                          child: _isLoading
                              ? const CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
                          )
                              : const Text(
                            'LOGIN',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // --- Sign Up Link ---
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const SignUpScreen(),
                            ),
                          );
                        },
                        child: Text(
                          "Don't have an account? Sign Up",
                          style: TextStyle(color: _currentColors.primary, fontSize: 16, fontWeight: FontWeight.w600), // Gold link color
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}