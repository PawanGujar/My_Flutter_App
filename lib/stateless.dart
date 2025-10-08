import 'package:flutter/material.dart';

void main() {
  runApp(MyStateCheck());
}

class MyStateCheck extends StatelessWidget {
  const MyStateCheck({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(),
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Account"),
        backgroundColor: Colors.greenAccent,
      ),
      body: ListView(
        scrollDirection: Axis.vertical,
        children: const [
          Icon(Icons.person, size: 50.0),
          Center(
            child: Text(
              "Flutter Developer",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
            ),
          ),
          Icon(Icons.favorite, size: 50.0),
          Center(
            child: Text(
              "Favorites",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
            ),
          ),
          Icon(Icons.thumbs_up_down, size: 50.0),
          Center(
            child: Text(
              "Likes & DisLikes",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
            ),
          ),
        ],
      ),
    );
  }
}
