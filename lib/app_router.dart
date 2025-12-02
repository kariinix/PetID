import 'package:flutter/material.dart';

import 'package:program/features/home/presentation/home_screen.dart';
import 'package:program/features/ai_check/presentation/ai_check_screen.dart';
import 'package:program/features/breeds/presentation/breeds_screen.dart';

import 'features/auth/presentation/sign_in_screen.dart';
import 'features/auth/presentation/register_screen.dart';
import 'features/auth/presentation/account_screen.dart';

import 'package:program/features/history/presentation/history_screen.dart';

class AppRouter {
  static const String home     = '/';
  static const String aiCheck  = '/ai-check';
  static const String breeds   = '/breeds';
  static const String signIn   = '/sign-in';
  static const String register = '/register';
  static const String account  = '/account';
  static const String history  = '/history';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case aiCheck:
        return MaterialPageRoute(
          builder: (_) => const AiCheckScreen(),
          settings: settings,
        );

      case breeds:
        return MaterialPageRoute(
          builder: (_) => const BreedsScreen(),
          settings: settings,
        );

      case signIn:
        return MaterialPageRoute(
          builder: (_) => const SignInScreen(),
          settings: settings,
        );

      case register:
        return MaterialPageRoute(
          builder: (_) => const RegisterScreen(),
          settings: settings,
        );

      case account:
        return MaterialPageRoute(
          builder: (_) => const AccountScreen(),
          settings: settings,
        );

      case history:
        return MaterialPageRoute(
          builder: (_) => const HistoryScreen(),
          settings: settings,
        );

      case home:
      default:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );
    }
  }
}
