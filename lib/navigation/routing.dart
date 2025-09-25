import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:login_page_ui/navigation/routing-path.dart';
import 'package:login_page_ui/pages/forget_page.dart';
import 'package:login_page_ui/pages/login_page.dart';
import 'package:login_page_ui/pages/register_page.dart';
import 'package:login_page_ui/pages/verify%20_page.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: RoutePaths.loginPage,
      builder: (BuildContext context, GoRouterState state) {
        return LoginPage();
      },
      routes: <RouteBase>[
        GoRoute(
          path: RoutePaths.register,
          builder: (BuildContext context, GoRouterState state) {
            return RegisterPage();
          },
        ),
        GoRoute(
          path: RoutePaths.ForgetPage,
          builder: (BuildContext context, GoRouterState state) {
            return ForgetPage();
          },
        ),
        GoRoute(
          path: RoutePaths.VerifyPage,
          builder: (BuildContext context, GoRouterState state) {
            return VerifyPage();
          },
        ),
      ],
    ),
  ],
);
