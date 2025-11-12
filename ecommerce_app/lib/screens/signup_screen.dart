// // import 'package:ecommerce_app/screens/login_screen.dart';
// // import 'package:flutter/material.dart';
// // import 'package:firebase_auth/firebase_auth.dart';
// //
// // class SignUpScreen extends StatefulWidget {
// //   const SignUpScreen({super.key});
// //
// //   @override
// //   State<SignUpScreen> createState() => _SignUpScreenState();
// // }
// //
// // class _SignUpScreenState extends State<SignUpScreen> {
// //   final _formKey = GlobalKey<FormState>();
// //   final TextEditingController _emailController = TextEditingController();
// //   final TextEditingController _passwordController = TextEditingController();
// //
// //   bool _isLoading = false;
// //   final FirebaseAuth _auth = FirebaseAuth.instance;
// //
// //   @override
// //   void dispose() {
// //     _emailController.dispose();
// //     _passwordController.dispose();
// //     super.dispose();
// //   }
// //
// //   Future<void> _signUp() async {
// //     if (!_formKey.currentState!.validate()) {
// //       return;
// //     }
// //
// //     setState(() {
// //       _isLoading = true;
// //     });
// //
// //     try {
// //       // 1. This is the Firebase command to CREATE a user
// //       await _auth.createUserWithEmailAndPassword(
// //         email: _emailController.text.trim(),
// //         password: _passwordController.text.trim(),
// //       );
// //
// //       // 2. AuthWrapper will auto-navigate to HomeScreen.
// //
// //     } on FirebaseAuthException catch (e) {
// //       // 3. Handle specific sign-up errors
// //       String message = 'An error occurred';
// //       if (e.code == 'weak-password') {
// //         message = 'The password provided is too weak.';
// //       } else if (e.code == 'email-already-in-use') {
// //         message = 'An account already exists for that email.';
// //       }
// //
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Text(message),
// //           backgroundColor: Colors.red,
// //         ),
// //       );
// //     } catch (e) {
// //       print(e);
// //     }
// //
// //     if (mounted) {
// //       setState(() {
// //         _isLoading = false;
// //       });
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     // 1. A Scaffold provides the basic screen structure
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('Sign Up'),
// //       ),
// //       body: SingleChildScrollView(
// //         child: Padding(
// //           padding: const EdgeInsets.all(16.0),
// //           child: Form(
// //             key: _formKey, // 5. Assign our key to the Form
// //             child: Column(
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: [
// //
// //                 const SizedBox(height: 20),
// //                 TextFormField(
// //                   controller: _emailController, // 3. Link the controller
// //                   decoration: const InputDecoration(
// //                     labelText: 'Email',
// //                     border: OutlineInputBorder(), // 4. Nice border
// //                   ),
// //                   keyboardType: TextInputType.emailAddress,
// //                   validator: (value) {
// //                     if (value == null || value.isEmpty) {
// //                       return 'Please enter your email';
// //                     }
// //                     if (!value.contains('@')) {
// //                       return 'Please enter a valid email';
// //                     }
// //                     return null; // 'null' means the input is valid
// //                   },
// //                 ),
// //                 const SizedBox(height: 16),
// //                 TextFormField(
// //                   controller: _passwordController, // 9. Link the controller
// //                   obscureText: true, // 10. This hides the password
// //                   decoration: const InputDecoration(
// //                     labelText: 'Password',
// //                     border: OutlineInputBorder(),
// //                   ),
// //                   validator: (value) {
// //                     if (value == null || value.isEmpty) {
// //                       return 'Please enter your password';
// //                     }
// //                     if (value.length < 6) {
// //                       return 'Password must be at least 6 characters';
// //                     }
// //                     return null;
// //                   },
// //                 ),
// //
// //                 const SizedBox(height: 20),
// //                 ElevatedButton(
// //                   style: ElevatedButton.styleFrom(
// //                     minimumSize: const Size.fromHeight(50), // 3. Make it wide
// //                   ),
// //
// //                   onPressed: _signUp,
// //
// //                   // 2. Show a spinner OR text
// //                   child: _isLoading
// //                       ? const CircularProgressIndicator(
// //                     valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
// //                   )
// //                       : const Text('Sign Up'),
// //                 ),
// //
// //                 const SizedBox(height: 10),
// //                 TextButton(
// //                   onPressed: () {
// //                     // 8. Navigate to the Sign Up screen
// //                     Navigator.of(context).pushReplacement(
// //                       MaterialPageRoute(
// //                         builder: (context) => const SignUpScreen(),
// //                       ),
// //                     );
// //                   },
// //                   child: const Text("Already have an account? Login"),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class SignUpScreen extends StatefulWidget {
//   const SignUpScreen({super.key});
//
//   @override
//   State<SignUpScreen> createState() => _SignUpScreenState();
// }
//
// class _SignUpScreenState extends State<SignUpScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   bool _isLoading = false;
//
//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }
//
//   Future<void> _signUp() async {
//     if (!_formKey.currentState!.validate()) return;
//
//     setState(() => _isLoading = true);
//
//     try {
//       final UserCredential userCredential =
//       await _auth.createUserWithEmailAndPassword(
//         email: _emailController.text.trim(),
//         password: _passwordController.text.trim(),
//       );
//
//       if (userCredential.user != null) {
//         await _firestore.collection('users').doc(userCredential.user!.uid).set({
//           'email': _emailController.text.trim(),
//           'role': 'user',
//           'createdAt': FieldValue.serverTimestamp(),
//         });
//       }
//
//       // Navigate or show success message
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Sign Up Successful!')),
//       );
//     } on FirebaseAuthException catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error: ${e.message}')),
//       );
//     } finally {
//       if (mounted) setState(() => _isLoading = false);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Sign Up')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 controller: _emailController,
//                 decoration: const InputDecoration(labelText: 'Email'),
//                 validator: (value) => value!.isEmpty ? 'Enter email' : null,
//               ),
//               TextFormField(
//                 controller: _passwordController,
//                 decoration: const InputDecoration(labelText: 'Password'),
//                 obscureText: true,
//                 validator: (value) => value!.isEmpty ? 'Enter password' : null,
//               ),
//               const SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: _isLoading ? null : _signUp,
//                 child: _isLoading
//                     ? const CircularProgressIndicator()
//                     : const Text('Sign Up'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//

import 'package:ecommerce_app/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen ({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {

  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;


  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();


  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // 3. This is the same: create the user
      final UserCredential userCredential =
      await _auth.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      // 4. --- THIS IS THE NEW PART ---
      // After creating the user, save their info to Firestore
      if (userCredential.user != null) {
        // 5. Create a document in a 'users' collection
        //    We use the user's unique UID as the document ID
        await _firestore.collection('users').doc(userCredential.user!.uid).set({
          'email': _emailController.text.trim(),
          'role': 'user', // 6. Set the default role to 'user'
          'createdAt': FieldValue.serverTimestamp(), // For our records
        });
      }

      // 2. AuthWrapper will auto-navigate to HomeScreen.


    } on FirebaseAuthException catch (e) {
      // ... (your existing error handling)
    } finally {
      if(mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),

          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                TextFormField(
                  controller: _emailController, // 3. Link the controller
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(), // 4. Nice border
                  ),
                  keyboardType: TextInputType.emailAddress, // 5. Show '@' on keyboard

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!value.contains('@')) {
                      return 'Please enter a valid email';
                    }
                    return null; // 'null' means the input is valid
                  },
                ),

                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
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
                const SizedBox(height: 20),

                // 2. The Login Button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50), // 3. Make it wide
                  ),
                  // 4. onPressed is the click handler
                  onPressed: _signUp,

                  // 2. Show a spinner OR text
                  child: _isLoading
                      ? const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  )
                      : const Text('Sign Up'),
                ),
                // 6. A spacer
                const SizedBox(height: 10),

                // 7. The "Sign Up" toggle button
                TextButton(
                  onPressed: () {
                    // 8. Navigate to the Sign Up screen
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                    );
                  },
                  child: const Text("Already have an account? Login"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
