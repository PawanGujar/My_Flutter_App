import 'package:flutter/material.dart';

void main() {
  runApp(MyRadioandCheck());
}

class MyRadioandCheck extends StatelessWidget {
  const MyRadioandCheck({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RadioandCheck(),
    );
  }
}

class RadioandCheck extends StatefulWidget {
  const RadioandCheck({super.key});

  @override
  State<RadioandCheck> createState() => _RadioandCheckState();
}

class _RadioandCheckState extends State<RadioandCheck> {
  bool status = false;
  Color color = Colors.green;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Radio and CheckBox"),
        backgroundColor: const Color.fromARGB(255, 103, 243, 33),
      ),
      body: Center(
          child: Column(
        children: [
          Icon(
            Icons.lightbulb_outline,
            size: 100,
            color: color = status ? Colors.yellow : Colors.black,
          ),
          Switch(
              value: status,
              activeColor: Colors.yellow,
              onChanged: (bool isChecked) {
                setState(() {
                  status = isChecked;
                });
              }),
        ],
      )),
      backgroundColor: Colors.blue,
      // backgroundColor: color = status ? Colors.blue : Colors.green,
    );
  }
}
