import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class SignupScreen extends StatefulWidget {
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool loading = false;

  void signup() async {
    final username = usernameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    if (username.isEmpty || email.isEmpty || password.isEmpty) {
      showError('Please enter all fields.');
      return;
    }
    setState(() => loading = true);

    final response = await http.post(
      Uri.parse('http://localhost:5000/api/users/signup'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(
          {'username': username, 'email': email, 'password': password}),
    );

    setState(() => loading = false);

    if (response.statusCode == 201) {
      Navigator.pop(context); // Go back to login page
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('Registration Successful'),
          content: Text('Please login with your credentials.'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context), child: Text('OK'))
          ],
        ),
      );
    } else {
      final msg = jsonDecode(response.body)['error'] ?? 'Signup failed!';
      showError(msg);
    }
  }

  void showError(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Error'),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('OK'))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Cookify Signup',
                    style: Theme.of(context).textTheme.headlineMedium),
                TextField(
                    controller: usernameController,
                    decoration: InputDecoration(labelText: 'Username')),
                TextField(
                    controller: emailController,
                    decoration: InputDecoration(labelText: 'Email')),
                TextField(
                    controller: passwordController,
                    decoration: InputDecoration(labelText: 'Password'),
                    obscureText: true),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: loading ? null : signup,
                  child:
                      loading ? CircularProgressIndicator() : Text('Sign Up'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Already have an account? Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
