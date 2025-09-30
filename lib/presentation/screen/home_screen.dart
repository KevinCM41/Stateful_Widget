import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  bool isDarkMode;
  HomeScreen({super.key, this.isDarkMode = false});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget App'),
        actions: [IconButton(
          onPressed: (){
            setState(() {
            });
          }, 
          icon: Icon(Icons.dark_mode))],
      ),
      body: Center(
        child: Column(
          children: [
            const Text('Hello World!'),
            FilledButton(
              onPressed: () {}, 
              child: const Text('Click Me'))]
        )
      )
    );
  }
}