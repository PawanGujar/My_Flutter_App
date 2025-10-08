import 'package:flutter/material.dart';

void main() {
  runApp(MyImages());
}

class MyImages extends StatelessWidget {
  const MyImages({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Dummy Image Viewer",
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: MyPage(),
    );
  }
}

class MyPage extends StatelessWidget {
  const MyPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Image Viewer",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: const Color.fromARGB(255, 152, 255, 187),
      ),
      body: Center(
        child: Image.asset('assets/images/pk.png',
            // width: 200,
            // height: 200,
            // scale: 4.0,W
            semanticLabel: "Pk Site",
            fit: BoxFit.cover),
      ),
    );
  }
}
