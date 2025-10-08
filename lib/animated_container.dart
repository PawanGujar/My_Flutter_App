import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

void main() {
  runApp(MyContainer());
}

class MyContainer extends StatelessWidget {
  const MyContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Hello My Container",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MyAnimatedContainer(),
    );
  }
}

class MyAnimatedContainer extends StatefulWidget {
  const MyAnimatedContainer({super.key});

  @override
  State<MyAnimatedContainer> createState() => _MyAnimatedContainerState();
}

class _MyAnimatedContainerState extends State<MyAnimatedContainer> {
  bool val = false;
  void _showAlertDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text("Alert Dialog"),
            content: const Text("This is a simple Alert Dialog"),
            icon: const Icon(Icons.notifications),
            actions: [
              OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text("OK"))
            ],
            elevation: BorderSide.strokeAlignOutside,
            backgroundColor: const Color.fromARGB(255, 40, 164, 231),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Alert Dialog"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: ElevatedButton(
                onPressed: () => _showAlertDialog(context),
                child: const Text("show ALert Dilog")),
          ),
          const SizedBox(
            height: 50,
          ),
          const Divider(
            color: Colors.black,
            height: 10,
            thickness: 2,
          ),
          Container(
            width: 50,
            height: 50,
            color: Colors.blue,
          ),
          Table(
            border: TableBorder.all(),
            children: const [
              TableRow(children: [Text("Row 1"), Text("Row 2")]),
              TableRow(children: [Text("Column 1"), Text("Column 2")])
            ],
          ),
          Checkbox(
              value: val,
              onChanged: (bool? value) {
                setState(() {
                  val = value ?? true;
                });
              }),
          Card(
            elevation: 10,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ListTile(
                  leading: Icon(Icons.album),
                  title: Text("Card"),
                  subtitle: Text("Secondary text"),
                ),
                ButtonBar(
                  children: [
                    TextButton(onPressed: () {}, child: Text("Action 1"))
                  ],
                )
              ],
            ),
          )
          // LinearProgressIndicator(
          //   color: Colors.green,
          // ),
          // CircularProgressIndicator()
        ],
      ),
    );
  }
}
