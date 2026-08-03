import 'package:flutter/material.dart';
import 'custom_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Custom Widget")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomButton(
              icons: Icons.person,
              title: "Login",
              onPressed: () {
                print("Login Pressed");
              },
            ),

            const SizedBox(height: 15),

            CustomButton(
              icons: Icons.person_add,
              title: "Register",
              onPressed: () {
                print("Register Pressed");
              },
            ),

            const SizedBox(height: 15),

            CustomButton(
              icons: Icons.logout,
              title: "Logout",
              onPressed: () {
                print("Logout Pressed");
              },
            ),
          ],
        ),
      ),
    );
  }
}
