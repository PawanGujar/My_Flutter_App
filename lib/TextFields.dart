import 'package:flutter/material.dart';

void main() {
  runApp(Handling_TF());
}

class Handling_TF extends StatefulWidget {
  const Handling_TF({super.key});

  @override
  State<Handling_TF> createState() => _Handling_TF_State();
}

class _Handling_TF_State extends State<Handling_TF> {
  var myController = TextEditingController();
  String name = "";
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(
            title: const Text("TextField"),
            backgroundColor: Colors.blueGrey,
          ),
          body: Container(
              color: const Color.fromARGB(255, 161, 226, 170),
              padding: const EdgeInsets.all(10),
              margin: const EdgeInsets.only(left: 40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 200,
                    child: TextField(
                      controller: myController,
                      decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: "Enter Name?"),
                      style: const TextStyle(fontSize: 22),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    "Name : $name",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 19),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(
                      onPressed: () {
                        setState(() {
                          name = myController.text.trim();
                          myController.clear();
                        });
                      },
                      child: const Text("Login"))
                ],
              )),
          backgroundColor: const Color.fromARGB(255, 107, 98, 98),
        ));
  }
}
