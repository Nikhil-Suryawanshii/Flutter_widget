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
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("App Bar"),
          bottom: TabBar(
            tabs: [
              Tab(text: "HomeText"),
              Tab(text: "ProfileText"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Center(child: Text("Home Screen")),
            Center(child: Text("Profile Screen")),
          ],
        ),
      ),
    );
  }
}
