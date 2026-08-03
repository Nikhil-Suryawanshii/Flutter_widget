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

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SingleChildScrollView")),

      body: SingleChildScrollView(
        child: Column(
          children: List.generate(
            10,
            (index) => Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.person),
                title: Text("Student ${index + 1}"),
                subtitle: const Text("Flutter Developer"),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
