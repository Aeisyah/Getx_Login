import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Controller/LoginController.dart';
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Retrieve the CounterController instance that was put into memory in main().
    // This allows the LoginPage to access and modify the isLoggedIn state.
    // final LoginController controller = Get.find();
final loginController = Get.find<LoginController>();
    final TextEditingController usernameController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'), // Title of the app bar
        centerTitle: true, // Center the title
        backgroundColor: Colors.lightBlue, // Background color of the app bar
      ),
      body: Center(
        // Use SingleChildScrollView to prevent overflow if the keyboard appears
        // or if the content is too tall for smaller screens.
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0), // Padding around the content
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Vertically center content
            children: <Widget>[
              // App Icon or Logo for visual appeal.
              Icon(
                Icons.lock_person, // A lock person icon
                size: 100, // Size of the icon
                color: Colors.lightBlue.shade700, // Color of the icon
              ),
              const SizedBox(height: 30), // Vertical spacing
              // Welcome text for the login page.
              Text(
                'Welcome Back!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.lightBlue.shade800,
                ),
              ),
              const SizedBox(height: 30),
              // Username or Email input field.
              TextField(
                controller: usernameController, // Controller to manage text input
                decoration: InputDecoration(
                  labelText: 'Username or Email', // Floating label
                  hintText: 'e.g., user', // Placeholder text
                  prefixIcon: const Icon(Icons.person), // Icon inside the text field
                  border: OutlineInputBorder( // Border style
                    borderRadius: BorderRadius.circular(15), // Rounded corners
                  ),
                  filled: true, // Fill the background of the text field
                  fillColor: Colors.blueGrey.shade50, // Fill color
                ),
                keyboardType: TextInputType.emailAddress, // Optimized keyboard for email input
              ),
              const SizedBox(height: 20), // Vertical spacing
              // Password input field.
              TextField(
                controller: passwordController,
                obscureText: true, // Hides the input text (e.g., for passwords)
                decoration: InputDecoration(
                  labelText: 'Password',
                  hintText: 'e.g., password',
                  prefixIcon: const Icon(Icons.lock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  filled: true,
                  fillColor: Colors.blueGrey.shade50,
                ),
              ),
              const SizedBox(height: 30), // Vertical spacing
              // Login Button.
              ElevatedButton.icon(
                onPressed: () async {
                  // Call the login method on the controller with current input values.
                  await loginController.login(usernameController.text, passwordController.text);
                },
                icon: const Icon(Icons.login), // Login icon
                label: const Text(
                  'Login',
                  style: TextStyle(fontSize: 18),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15), // Button padding
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25), // More rounded corners for the button
                  ),
                  backgroundColor: Colors.lightBlue.shade600, // Button background color
                  foregroundColor: Colors.white, // Text/icon color
                  elevation: 8, // Shadow elevation
                  shadowColor: Colors.lightBlue.shade200, // Shadow color
                ),
              ),
              const SizedBox(height: 20), // Vertical spacing

              // Logout button: This button is conditionally visible.
              // Obx listens to changes in controller.isLoggedIn.value.
              // It will only show the button when isLoggedIn is true.
              Obx(() => loginController.isLoggedIn.value
                  ? ElevatedButton.icon(
                      onPressed: () {
                        loginController.logout(); // Call the logout method.
                      },
                      icon: const Icon(Icons.logout),
                      label: const Text('Logout'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        backgroundColor: Colors.redAccent,
                        foregroundColor: Colors.white,
                        elevation: 8,
                      ),
                    )
                  : const SizedBox.shrink()), // If not logged in, show an empty box (hide the button).
              const SizedBox(height: 20), // Vertical spacing

              // Forgot Password Text Button.
              TextButton(
                onPressed: () {
                  // Placeholder for forgot password logic.
                  Get.snackbar(
                    "Forgot Password",
                    "Feature coming soon!",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.blueGrey.withOpacity(0.8),
                    colorText: Colors.white,
                  );
                },
                child: const Text(
                  'Forgot Password?',
                  style: TextStyle(color: Colors.blueAccent, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}