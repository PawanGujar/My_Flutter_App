// ignore: file_names
import 'package:flutter/material.dart';

void main() {
  runApp(const MyWebApp());
}

class MyWebApp extends StatelessWidget {
  const MyWebApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "This is An App",
      theme: ThemeData.light(),
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 146, 147, 222),
          title: const Text(
            "This is My Todo App",
            style: TextStyle(
              color: Color.fromARGB(255, 218, 109, 30),
              fontSize: 22,
              fontWeight: FontWeight.bold,
              wordSpacing: 3,
            ),
          )),
      body: const Center(
        child: Text("Welcome to Flutter App Development, I am Pawan Kumar",
            selectionColor: Color.fromARGB(255, 218, 10, 255)),
      ),
      backgroundColor: const Color.fromARGB(255, 182, 255, 99),
    );
  }
}
