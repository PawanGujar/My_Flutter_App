import 'package:flutter/material.dart';

void main() {
  runApp(const Aligning());
}

class Aligning extends StatelessWidget {
  const Aligning({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Nothing",
      theme: ThemeData.light(),
      debugShowCheckedModeBanner: false,
      home: MyPage(),
    );
  }
}

class MyPage extends StatelessWidget {
  MyPage({super.key});
  final myList = List<int>.generate(100, (i) => i);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            "Let's Align ELements",
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: Colors.purple,
        ),
        body: Center(
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Container(
                  margin: const EdgeInsets.all(20.0),
                  width: 130,
                  height: 50,
                  // color: Colors.red,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: Colors.red)),
              Container(
                  margin: const EdgeInsets.all(20.0),
                  width: 130,
                  height: 50,
                  // color: Colors.red,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: const Color.fromARGB(255, 54, 244, 54))),
              Container(
                  margin: const EdgeInsets.all(20.0),
                  width: 130,
                  height: 50,
                  // color: Colors.red,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: const Color.fromARGB(255, 67, 54, 244))),
              Container(
                  margin: const EdgeInsets.all(20.0),
                  width: 130,
                  height: 50,
                  // color: Colors.red,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: const Color.fromARGB(255, 231, 244, 54))),
              Container(
                  margin: const EdgeInsets.all(20.0),
                  width: 130,
                  height: 50,
                  // color: Colors.red,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: const Color.fromARGB(255, 244, 54, 133))),
              Container(
                  margin: const EdgeInsets.all(20.0),
                  width: 130,
                  height: 50,
                  // color: Colors.red,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: const Color.fromARGB(255, 54, 244, 244))),
            ],
          ),
        )
        // body: Center(
        //   child: Container(
        //       height: 100,
        //       width: 100,
        //       decoration: const BoxDecoration(
        //           shape: BoxShape.circle,
        //           boxShadow: [
        //             BoxShadow(
        //               color: Color.fromARGB(168, 135, 137, 137),
        //               spreadRadius: 2,
        //               blurRadius: 5,
        //               offset: Offset(0, 3),
        //             )
        //           ],
        //           gradient: LinearGradient(
        //             begin: Alignment.topCenter,
        //             end: Alignment.bottomCenter,
        //             colors: [
        //               Color.fromARGB(202, 248, 106, 255),
        //               Color.fromARGB(205, 238, 132, 46)
        //             ],
        //           )),
        //       // color: Colors.blueAccent,
        //       alignment: Alignment.center,
        //       // // transform: Matrix4.rotationZ(-0.24),
        //       child: const Text("Container",
        //           style: TextStyle(
        //               color: Colors.white,
        //               fontSize: 18,
        //               fontWeight: FontWeight.bold))),
        // )
        // ListView(
        //   // mainAxisAlignment: MainAxisAlignment.center,
        //   // crossAxisAlignment: CrossAxisAlignment.center,
        //   scrollDirection: Axis.horizontal,
        //   children: const [
        //     Text("Pawan"),
        //     Text("Kumar"),
        //     Text("Gujar"),
        //     Text("Pawan"),
        //     Text("Kumar"),
        //     Text("Gujar")
        //   ],
        // ),

        ,
        bottomNavigationBar: Container(
            // width: 200,
            height: 50,
            color: Colors.blue,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(
                  Icons.home,
                  color: Colors.white,
                ),
                Icon(
                  Icons.camera,
                  color: Colors.white,
                ),
                Icon(
                  Icons.add,
                  color: Colors.white,
                ),
                Icon(
                  Icons.message,
                  color: Colors.white,
                ),
                Icon(
                  Icons.delete,
                  color: Colors.white,
                ),
              ],
            )));
  }
}
