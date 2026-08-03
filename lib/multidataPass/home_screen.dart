import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Screen"), centerTitle: true),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Home Screen",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                // Navigate to Welcome Screen
                // and pass the user's name
                Navigator.pushNamed(
                  context,
                  '/welcome',
                  arguments: {"name": "Nikhil", "age": 29, "city": "Nashik"},
                );
              },
              child: const Text("Go to Welcome"),
            ),
          ],
        ),
      ),
    );
  }
}
