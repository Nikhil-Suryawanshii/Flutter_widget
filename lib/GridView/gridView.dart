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
      appBar: AppBar(title: const Text("GridView")),

      body: GridView.count(
        crossAxisCount: 2,

        // children: [
        //   Chip(label: Text("Nikhil")),
        //   Chip(label: Text("karan")),
        //   Chip(label: Text("manoj")),
        //   Chip(label: Text("ran")),
        // ],
        children: [
          Card(child: Text("NIkhil")),
          Card(child: Text("karan")),
          Card(child: Text("manoj")),
          Card(child: Text("ranR")),
        ],
      ),
    );
  }
}
