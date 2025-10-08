import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

void main() {
  runApp(MyPagy());
}

class MyPagy extends StatelessWidget {
  const MyPagy({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(),
      debugShowCheckedModeBanner: false,
      home: MyDynamic(),
    );
  }
}

class MyDynamic extends StatefulWidget {
  const MyDynamic({super.key});

  @override
  State<StatefulWidget> createState() => _MyWidget();
}

class _MyWidget extends State<MyDynamic> {
  String name = "Pk";
  int counter = 1;
  void _handle_String() {
    setState(() {
      name = "jai";
      counter += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Page"),
        backgroundColor: Colors.blue,
      ),
      backgroundColor: Colors.greenAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Center(
              child: Text("This is First Page"),
            ),
            const Center(
                child: ElevatedButton(
                    onPressed: _MyAppyState.new, child: Text("Hello"))),
            ListTile(
              title: const Text("PK"),
              onTap: () => Navigator.push(
                  context, MaterialPageRoute(builder: (context) => MyAppy())),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
          tooltip: "Next",
          onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (context) => MyAppy())),
          child: Icon(Icons.arrow_forward)),
    );
  }
}

class MyAppy extends StatefulWidget {
  const MyAppy({super.key});

  @override
  State<StatefulWidget> createState() => _MyAppyState();
}

class _MyAppyState extends State<StatefulWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Second Page"),
        backgroundColor: Colors.greenAccent,
      ),
      body: const Center(
        child: Text("This is Second Page"),
      ),
      backgroundColor: Colors.blue,
    );
  }
}
