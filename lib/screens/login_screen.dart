import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/auth_provider.dart';
import '../routes/app_route.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.08),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Login",
              style: TextStyle(
                fontSize: height * 0.035,
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Welcome back to your account",
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),

            SizedBox(height: height * 0.04),

            const Text("Username",
                style: TextStyle(color: Colors.white70, fontSize: 14)),
            const SizedBox(height: 6),
            TextField(
              controller: usernameController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Enter your username",
                hintStyle: const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: const Color(0xFF1C1C1C),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.orange),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),

            SizedBox(height: height * 0.025),
            const Text("Password",
                style: TextStyle(color: Colors.white70, fontSize: 14)),
            const SizedBox(height: 6),
            TextField(
              controller: passwordController,
              obscureText: true,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Enter your password",
                hintStyle: const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: const Color(0xFF1C1C1C),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.orange),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),

            SizedBox(height: height * 0.02),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: const [
                    Checkbox(
                      value: false,
                      onChanged: null,
                      side: BorderSide(color: Colors.orange),
                    ),
                    Text("Remember me",
                        style: TextStyle(color: Colors.white70)),
                  ],
                ),
                Text("Forgot Password?",
                    style: TextStyle(color: Colors.orange)),
              ],
            ),

            SizedBox(height: height * 0.03),
            GestureDetector(
              onTap: () async {
                if (usernameController.text.isEmpty ||
                    passwordController.text.isEmpty) {
                  showError(context, "Enter username and password");
                  return;
                }

                final auth =
                Provider.of<AuthProvider>(context, listen: false);

                final success = await auth.login(
                  usernameController.text,
                  passwordController.text,
                );

                if (success) {
                  Navigator.pushReplacementNamed(
                      context, AppRoutes.home);
                } else {
                  showError(context, "Invalid credentials");
                }
              },
              child: Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFD38A63),
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: const Text(
                  "Login",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            SizedBox(height: height * 0.02),

            Center(
              child: RichText(
                text: TextSpan(
                  text: "Don't have account? ",
                  style: const TextStyle(color: Colors.white70),
                  children: [
                    TextSpan(
                      text: "Register",
                      style: TextStyle(
                          color: Colors.orange.shade300,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showError(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.red),
    );
  }
}
