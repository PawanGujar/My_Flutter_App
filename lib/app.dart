import 'package:flutter/material.dart';
// import 'get.dart';
import 'login.dart';

import 'home.dart';

void main() {
  runApp(const App());
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Navigation App',
      // Initial Route
      initialRoute: '/',
      // Routes
      routes: {
        '/': (context) => const Login(),
        '/home': (context) => const Home(),
      },
      // Theme Mode
      // themeMode: ThemeMode.system,
      theme: ThemeData(
        primarySwatch: Colors.red,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
          primarySwatch: Colors.pink,
          brightness: Brightness.light,
          appBarTheme: const AppBarTheme(
            color: Color.fromARGB(255, 30, 233, 77),
          )),
      //? home: const Login(),
    );
  }
}
