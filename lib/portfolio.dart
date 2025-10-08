import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MyPortfolio());
}

class MyPortfolio extends StatelessWidget {
  const MyPortfolio({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Portfolio(),
    );
  }
}

class Portfolio extends StatefulWidget {
  const Portfolio({super.key});

  @override
  State<StatefulWidget> createState() => _PortfolioState();
}

class _PortfolioState extends State<Portfolio> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
      child: Container(
        color: const Color.fromARGB(255, 190, 221, 247),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              // color: Colors.blue,
              child: const Column(
                children: [
                  CircleAvatar(
                    // backgroundColor: Colors.blue,
                    foregroundImage: AssetImage("assets/images/pk.png"),
                    maxRadius: 34,
                  ),
                  Text(
                    "Pawan Kumar",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  Text("Software Engineer at Google"),
                ],
              ),
            ),
            Container(
              // color: Color.fromARGB(255, 156, 222, 175),
              margin: const EdgeInsets.only(top: 20, bottom: 20),
              // padding: EdgeInsets.only(top: 20),
              child: ListView(
                itemExtent: 50,
                shrinkWrap: true,
                children: [
                  ListTile(
                    leading: const Icon(Icons.person),
                    title: const Text("Pawan Kumar"),
                    onLongPress: () {},
                  ),
                  ListTile(
                    leading: const Icon(Icons.cast_for_education),
                    title: const Text("Education"),
                    // selectedColor: Colors.blue,
                    onTap: () {},
                  ),
                  ListTile(
                    leading: const Icon(Icons.location_city),
                    title: const Text("Address"),
                    // selectedColor: Colors.blue,
                    onTap: () {},
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              child: const Text(
                "Click Me",
              ),
            )
          ],
        ),
      ),
    ));
  }
}
