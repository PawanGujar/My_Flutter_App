import 'package:flutter/material.dart';

void main() {
  runApp(MyApplication());
}

class MyApplication extends StatelessWidget {
  const MyApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(233, 125, 137, 248),
        appBar: AppBar(
          title: const Text("Let's Make UI"),
          backgroundColor: const Color.fromARGB(255, 7, 73, 206),
          actions: [
            const Padding(
              padding: EdgeInsets.only(right: 20),
            ),
            IconButton(
              icon: const Icon(Icons.info),
              onPressed: () {
                const AlertDialog(
                  title: Text("This is Information"),
                  content: Center(
                    child: Text("My Data"),
                  ),
                );
              },
            )
          ],
        ),
        drawer: Drawer(
          backgroundColor: const Color.fromARGB(255, 78, 115, 251),
          width: 200,
          child: ListView(
            children: [
              Container(
                margin: const EdgeInsets.all(10),
                width: 100,
                height: 100,
                foregroundDecoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Color.fromARGB(168, 26, 25, 25),
                        spreadRadius: 1,
                        blurRadius: 3,
                        offset: Offset(1, 1),
                      )
                    ],
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color.fromARGB(199, 250, 250, 250),
                        Color.fromARGB(205, 10, 50, 249)
                      ],
                    )),
              ),
              ListTile(
                shape: const Border(
                  bottom: BorderSide(
                      width: 3, color: Color.fromARGB(255, 255, 255, 255)),
                ),
                leading: const Icon(Icons.people),
                title: const Text("Profile"),
                onTap: () {},
              ),
              ListTile(
                shape: const Border(
                  bottom: BorderSide(
                      width: 3, color: Color.fromARGB(255, 255, 255, 255)),
                ),
                leading: const Icon(Icons.home),
                title: const Text("Home"),
                onTap: () {},
              ),
              ListTile(
                shape: const Border(
                  bottom: BorderSide(
                      width: 3, color: Color.fromARGB(255, 255, 255, 255)),
                ),
                leading: const Icon(Icons.settings),
                title: const Text("Settings"),
                onTap: () {},
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          color: const Color.fromARGB(255, 51, 73, 237),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: const Icon(Icons.home),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.settings),
                onPressed: () {},
              )
            ],
          ),
        ),
        body: const Center(
          child: Text(
            "Wow! I like this UI...",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Color.fromARGB(255, 248, 237, 233)),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          splashColor: const Color.fromARGB(255, 88, 217, 240),
          onPressed: () {},
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
