import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

  // --- Utility Widgets ---

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscureText = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1C), // Slightly lighter dark for contrast
        borderRadius: BorderRadius.circular(12.0), // Consistent, soft rounded corners
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        style: const TextStyle(color: Colors.white, fontSize: 16),
        cursorColor: Colors.pinkAccent, // Pink cursor
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.white54, fontSize: 16),
          prefixIcon: Icon(
            icon,
            color: Colors.pinkAccent,
            size: 24,
          ),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 18,
            horizontal: 20,
          ),
          border: InputBorder.none, // Removes default border
        ),
      ),
    );
  }

  Widget _buildPrimaryButton({
    required String text,
    required VoidCallback? onTap,
    required bool loading,
  }) {
    return GestureDetector(
      onTap: loading ? null : onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFF3A6A), // Deeper Pink
              Color(0xFFFF699A), // Lighter Pink
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12), // Consistent rounded corners
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFF3A6A).withOpacity(0.5),
              blurRadius: 15,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: loading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                )
              : Text(
                  text,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildGoogleButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white, // Standard white for social buttons
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white38),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Google 'G' icon (using a placeholder Icon here since we can't import the actual image)
          const Icon(
            Icons.g_mobiledata_outlined,
            color: Colors.blue,
            size: 32,
          ),
          const SizedBox(width: 8),
          Text(
            'Continue with Google',
            style: TextStyle(
              color: Colors.black87,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // --- Login Logic (Mock) ---

  void loginUser() {
    setState(() {
      isLoading = true;
    });
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        isLoading = false;
      });
      // Use the email/password values if needed: emailController.text, passwordController.text
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(
          content: Text('Login successful! Welcome to Lobo 💘')));
    });
  }

  void googleSignIn() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(
        content: Text('Starting Google Sign-In process...')));
    // Add real Google Sign-In logic here
  }

  void forgotPassword() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Forgot Password clicked.')));
    // Add navigation to the forgot password screen here
  }

  // --- Main Build Method ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A), // Extra deep dark background
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // App Logo/Icon
                const Icon(
                  Icons.local_fire_department_rounded,
                  color: Colors.pinkAccent,
                  size: 90,
                ),
                const SizedBox(height: 15),

                const Text(
                  "Welcome Back to Lobo",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Sign in to find your connection.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white60, fontSize: 16),
                ),
                const SizedBox(height: 50),

                // Email field
                _buildTextField(
                  controller: emailController,
                  hintText: 'Email Address',
                  icon: Icons.alternate_email_rounded,
                ),
                const SizedBox(height: 20),

                // Password field
                _buildTextField(
                  controller: passwordController,
                  hintText: 'Password',
                  icon: Icons.lock_outline_rounded,
                  obscureText: true,
                ),
                const SizedBox(height: 15),

                // Forgot Password
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: forgotPassword,
                    child: const Text(
                      "Forgot Password?",
                      style: TextStyle(
                        color: Colors.pinkAccent,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Primary Login Button
                _buildPrimaryButton(
                  text: 'LOG IN',
                  onTap: loginUser,
                  loading: isLoading,
                ),

                const SizedBox(height: 30),

                // Divider (OR separator)
                Row(
                  children: [
                    const Expanded(
                        child: Divider(color: Colors.white24, thickness: 1.5)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Text(
                        "OR",
                        style: TextStyle(
                            color: Colors.white54,
                            fontWeight: FontWeight.bold,
                            fontSize: 14),
                      ),
                    ),
                    const Expanded(
                        child: Divider(color: Colors.white24, thickness: 1.5)),
                  ],
                ),
                const SizedBox(height: 30),

                // Continue with Google Button
                GestureDetector(
                  onTap: googleSignIn,
                  child: _buildGoogleButton(),
                ),

                const SizedBox(height: 50),

                // Signup link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don’t have an account? ",
                      style: TextStyle(color: Colors.white70, fontSize: 15),
                    ),
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(
                            const SnackBar(content: Text('Navigating to Sign Up.')));
                      },
                      child: const Text(
                        "Sign Up",
                        style: TextStyle(
                          color: Colors.pinkAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
