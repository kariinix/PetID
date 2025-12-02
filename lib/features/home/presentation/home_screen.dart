import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../app_router.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/widgets/app_scaffold.dart';
import 'widgets/home_tiles.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  bool _isLoggedIn() => FirebaseAuth.instance.currentUser != null;

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = _isLoggedIn();

    return AppScaffold(
      appBar: const AppAppBar.home(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 4),
            const Text(
              'Привіт, любитель\nкотиків та собачок',
              style: AppTextStyles.title24,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 54),

            HomeTiles(
              isLoggedIn: isLoggedIn,
              onAiTap: () =>
                  Navigator.of(context).pushNamed(AppRouter.aiCheck),
              onBreedsTap: () =>
                  Navigator.of(context).pushNamed(AppRouter.breeds),
              onAccountTap: () {
                if (isLoggedIn) {
                  Navigator.of(context).pushNamed(AppRouter.account);
                } else {
                  Navigator.of(context).pushNamed(AppRouter.register);
                }
              },
            ),

            const Text(
              'Ми не будемо поширювати дані поза межами програми, але '
                  'будьте обережні, адже відповідальність лишається за вами.',
              style: AppTextStyles.helper9,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
