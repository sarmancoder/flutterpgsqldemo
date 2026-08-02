import 'package:flutterpgsql/pages/ListOrders.dart';
import 'package:flutterpgsql/pages/Login.dart';
import 'package:go_router/go_router.dart';

// GoRouter configuration
final routeConfig = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => LoginPage(),
    ),
    GoRoute(
      path: '/orders',
      builder: (context, state) => ListOrders(),
    ),
  ],
);