import 'package:flutter/material.dart';
import 'package:flutterpgsql/ConnSQL.dart';
import 'package:flutterpgsql/ListOrders.dart';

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
          child: FutureBuilder<dynamic>(
            future: connect(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                return ListOrders();
              } else if (snapshot.hasError) {
                return Text("${snapshot.error}");
              }
              return Center(child: CircularProgressIndicator());
            },
          ),
        ),
      ),
    );
  }

  connect() async {
    await DatabaseService.getInstance();
  }
}
