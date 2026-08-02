import 'package:flutter/material.dart';
import 'package:flutterpgsql/utils/ConnSQL.dart';
import 'package:flutterpgsql/pages/ListOrders.dart';
import 'package:flutterpgsql/utils/router.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: routeConfig
    );
  }

  connect() async {
    await DatabaseService.getInstance();
  }
}
