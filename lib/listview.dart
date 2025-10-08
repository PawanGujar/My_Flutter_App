import 'package:flutter/material.dart';

void main() {
  runApp(Handling_L());
}

class Handling_L extends StatelessWidget {
  const Handling_L({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Handling_List(),
    );
  }
}

class Handling_List extends StatefulWidget {
  const Handling_List({super.key});

  @override
  State<Handling_List> createState() => _Handling_List_State();
}

class _Handling_List_State extends State<Handling_List> {
  String name = "";
  Color color = const Color.fromARGB(255, 198, 157, 157);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("List View"),
        backgroundColor: color,
      ),
      body: ListView(
        itemExtent: 60,
        shrinkWrap: true,
        children: [
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Pawan"),
            onTap: () => Navigator.push(
                context, MaterialPageRoute(builder: (context) => MyProfile())),
            subtitle: const Text(
              "Student",
              style: TextStyle(fontSize: 10),
            ),
            trailing: IconButton(
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (context) => MyProfile())),
                icon: const Icon(Icons.menu)),
            shape: const Border(
              bottom: BorderSide(
                  width: 3, color: Color.fromARGB(255, 255, 255, 255)),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Jai"),
            subtitle: const Text(
              "Student",
              style: TextStyle(fontSize: 10),
            ),
            trailing: const Icon(Icons.info),
            shape: const Border(
              bottom: BorderSide(
                  width: 3, color: Color.fromARGB(255, 255, 255, 255)),
            ),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Kapil"),
            subtitle: const Text(
              "Student",
              style: TextStyle(fontSize: 10),
            ),
            trailing: const Icon(Icons.info),
            shape: const Border(
              bottom: BorderSide(
                  width: 3, color: Color.fromARGB(255, 255, 255, 255)),
            ),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Pawan"),
            onTap: () => Navigator.push(
                context, MaterialPageRoute(builder: (context) => MyProfile())),
            subtitle: const Text(
              "Student",
              style: TextStyle(fontSize: 10),
            ),
            trailing: IconButton(
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (context) => MyProfile())),
                icon: const Icon(Icons.info)),
            shape: const Border(
              bottom: BorderSide(
                  width: 3, color: Color.fromARGB(255, 255, 255, 255)),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Jai"),
            subtitle: const Text(
              "Student",
              style: TextStyle(fontSize: 10),
            ),
            trailing: const Icon(Icons.info),
            shape: const Border(
              bottom: BorderSide(
                  width: 3, color: Color.fromARGB(255, 255, 255, 255)),
            ),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Kapil"),
            subtitle: const Text(
              "Student",
              style: TextStyle(fontSize: 10),
            ),
            trailing: const Icon(Icons.info),
            shape: const Border(
              bottom: BorderSide(
                  width: 3, color: Color.fromARGB(255, 255, 255, 255)),
            ),
            onTap: () {},
          ),
        ],
      ),
      backgroundColor: const Color.fromARGB(255, 159, 106, 245),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // AlertDialog(
          //   title: Text("Hello"),
          //   content: TextField(),
          // );
        },
        // onPressed: () => Navigator.push(
        //     context, MaterialPageRoute(builder: (context) => MyProfile())),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class MyProfile extends StatefulWidget {
  const MyProfile({super.key});

  @override
  State<MyProfile> createState() => _MyProfileState();
}

class _MyProfileState extends State<MyProfile> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("My Profile"),
          backgroundColor: Colors.greenAccent,
        ),
        backgroundColor: const Color.fromARGB(255, 166, 213, 250),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("My Name Is Pawan Kumar"),
              const SizedBox(
                height: 10,
              ),
              ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Icon(Icons.arrow_back))
            ],
          ),
        ),
      ),
    );
  }
}
