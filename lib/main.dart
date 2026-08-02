import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter sql demo'),
          actions: [
            IconButton(
              icon: const Icon(Icons.more_vert),
              onPressed: () {
                // Handle action
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(8),
          child: Column(
            spacing: 20,
            children: [
              Text('Hello World!', style: Theme.of(context).textTheme.displayMedium),
            ],
          )),
      ),
    );
  }
}
