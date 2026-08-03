import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Initially no city is selected
  String selectedCity = "Not Selected";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Screen"), centerTitle: true),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Selected City",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            Text(
              selectedCity,
              style: const TextStyle(fontSize: 22, color: Colors.blue),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: () async {
                // Open City Screen and wait for a result
                final result = await Navigator.pushNamed(context, '/city');

                // If user selected a city
                if (result != null) {
                  setState(() {
                    selectedCity = result as String;
                  });
                }
              },
              child: const Text("Choose City"),
            ),
          ],
        ),
      ),
    );
  }
}
