import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectCity = "Null";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Screen")),
      body: Center(
        child: Column(
          children: [
            const Text("Select City"),
            const SizedBox(height: 10),
            const Text(
              "Not Selected",
              style: TextStyle(color: Colors.blueAccent, fontSize: 23),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.pushNamed(context, '/city');

                if (result != null) {
                  selectCity = result as String;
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
