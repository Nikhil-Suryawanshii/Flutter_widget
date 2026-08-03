import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isDarkMode = false;
  bool isNotification = false;
  bool isLocation = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Switch Example")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Switch(
              value: isDarkMode,
              onChanged: (value) {
                setState(() {
                  isDarkMode = value;
                });
              },
            ),

            const SizedBox(height: 20),

            Text(
              isDarkMode ? "Dark Mode ON" : "Dark Mode OFF",
              style: const TextStyle(fontSize: 20),
            ),

            Switch(
              value: isNotification,
              onChanged: (value) {
                setState(() {
                  isNotification = value;
                });
              },
            ),

            const SizedBox(height: 20),

            Text(
              isNotification
                  ? "isNotification Mode ON"
                  : "isNotification Mode OFF",
              style: const TextStyle(fontSize: 20),
            ),

            Switch(
              value: isLocation,
              onChanged: (value) {
                setState(() {
                  isLocation = value;
                });
              },
            ),

            const SizedBox(height: 20),

            Text(
              isLocation ? "isLocation Mode ON" : "isLocation Mode OFF",
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
