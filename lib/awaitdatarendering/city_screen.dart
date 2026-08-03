import 'package:flutter/material.dart';

class CityScreen extends StatelessWidget {
  const CityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("City Screen"), centerTitle: true),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            ElevatedButton(
              onPressed: () {
                // Return Nashik
                Navigator.pop(context, "Nashik");
              },
              child: const Text("Nashik"),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                // Return Pune
                Navigator.pop(context, "Pune");
              },
              child: const Text("Pune"),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                // Return Mumbai
                Navigator.pop(context, "Mumbai");
              },
              child: const Text("Mumbai"),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                // Return Delhi
                Navigator.pop(context, "Delhi");
              },
              child: const Text("Delhi"),
            ),
          ],
        ),
      ),
    );
  }
}
