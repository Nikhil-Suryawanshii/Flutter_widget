import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int counter = 0;
  bool isVisible = false;

  void toggleButton() {
    setState(() {
      isVisible = !isVisible;
    });
  }

  void increement() {
    setState(() {
      counter++;
    });
  }

  void decreement() {
    setState(() {
      if (counter > 0) {
        counter--;
      }
    });
  }

  void reset() {
    setState(() {
      counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Flutter"), backgroundColor: Colors.amber),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "$counter",
                style: TextStyle(fontSize: 25, color: Colors.amber),
              ),
              const SizedBox(height: 10),

              Wrap(
                direction: Axis.vertical,
                runAlignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 10,
                runSpacing: 10,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      increement();
                    },
                    child: const Text("Increement"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      decreement();
                    },
                    child: const Text("Decreement"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      reset();
                    },
                    child: const Text("Reset"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      toggleButton();
                    },
                    child: isVisible
                        ? const Text("Counter is  visible")
                        : const Text("Counter is not visible"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
