import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:password_manager/src/constants/constants.dart';
import 'package:password_manager/src/ui/pages/home/home.dart';
import 'package:password_manager/src/ui/pages/login/login.dart';

/// Router config, contains (go)_router, routes,
/// Use via GetIt
class MyRouterConfig {
  GoRouter get router => _router;

  /// Router config
  late final GoRouter _router = GoRouter(routes: _routes);

  /// All available routes in app
  final List<RouteBase> _routes = <RouteBase>[
    GoRoute(
      path: '/',
      name: RoutesNamings.splash.name,
      builder: (BuildContext context, GoRouterState state) {
        return LoginPage();
      },
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) {
            return HomePage();
          },
        ),
      ],
    ),
  ];
}
