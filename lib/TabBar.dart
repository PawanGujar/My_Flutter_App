import 'package:flutter/material.dart';
import 'package:myapp/building_ui.dart';
import 'package:myapp/listview.dart';
import 'package:myapp/radio%20and%20checkbox.dart';

void main() {
  runApp(MyTabbar());
}

class MyTabbar extends StatelessWidget {
  const MyTabbar({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyTabar(),
    );
  }
}

class MyTabar extends StatefulWidget {
  const MyTabar({super.key});

  @override
  State<MyTabar> createState() => _MyTabarState();
}

class _MyTabarState extends State<MyTabar> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            bottom: const TabBar(
              labelColor: Color.fromARGB(255, 22, 220, 55),
              unselectedLabelColor: Color.fromARGB(255, 215, 213, 213),
              tabs: [
                Tab(
                  icon: Icon(Icons.chat),
                  child: Text("chats"),
                ),
                Tab(
                  icon: Icon(Icons.update),
                  child: Text("updates"),
                ),
                Tab(
                  icon: Icon(Icons.call),
                  child: Text("calls"),
                )
              ],
            ),
            title: const Text("Tabs Demo"),
            backgroundColor: const Color.fromARGB(255, 76, 111, 175),
          ),
          body: TabBarView(children: [
            MyRadioandCheck(),
            MyApplication(),
            Handling_L(),
          ]),
          backgroundColor: Colors.blue,
        ));
  }
}
