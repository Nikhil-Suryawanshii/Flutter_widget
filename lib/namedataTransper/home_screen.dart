import 'package:flutter/material.dart';
import 'welcomePage.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreen();
}

class _HomeScreen extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // Controller is used to read the text entered by the user.
    final TextEditingController nameController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Home Screen")),

      body: Form(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            const Text("This is my Home Screen"),
            SizedBox(height: 10),

            TextFormField(
              controller: nameController,

              decoration: InputDecoration(
                labelText: "Name",
                hintText: "Enter Your Name",
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        WelcomePage(name: nameController.text),
                  ),
                );
              },
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
