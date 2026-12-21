import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// my app in and out

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
      ),

      home: Scaffold(
        
        appBar: AppBar(title: Text('Flutter map'), centerTitle: false),
        drawer: SafeArea(
          child: SafeArea(
            child: Drawer(
              child: Column(
                children: [
                  DrawerHeader(child: Text('drawer header')),
                  ListTile(title: Text("data"),),
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(onPressed: () {
         
        },
        child: Icon(Icons.add),


        ),
        bottomNavigationBar: NavigationBar(
          destinations: [
            NavigationDestination(
              icon: Icon(Icons.notification_add),
              label: "home",
            ),
            
              NavigationDestination(
                icon: Icon(Icons.home),
                label: 'label',
              ),

            
          ],
        ),
      ),
    );
  }
}
