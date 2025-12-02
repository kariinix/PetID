import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'app_router.dart';

class PetIdApp extends StatelessWidget {
  const PetIdApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pet ID',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRouter.home,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
