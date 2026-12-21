import 'package:flutter/material.dart';
import 'package:recap_app/widget/navigation_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 224, 230, 229),
          brightness: Brightness.light,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: Text('Recap time'), centerTitle: true),
        bottomNavigationBar:  Navigation(),
        ),
      );
  }
}
