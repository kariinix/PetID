import 'package:flutter/material.dart';

import '../../../app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/form_text_field.dart';
import '../../../core/widgets/rounded_card.dart';
import '../../auth/logic/auth_controller.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();

    final user = AuthController.instance.currentUser;
    if (user != null) {
      _firstNameCtrl.text = user.firstName;
      _lastNameCtrl.text = user.lastName;
      _emailCtrl.text = user.email;
    }
  }

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  void _openHistory() {
    Navigator.of(context).pushNamed(AppRouter.history);
  }

  Future<void> _logout() async {
    await AuthController.instance.signOut();
    if (!mounted) return;
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRouter.home,
          (route) => false,
    );
  }

  Future<void> _deleteAccount() async {
    final ok = await AuthController.instance.deleteAccountAndData();
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pushNamedAndRemoveUntil(
        AppRouter.home,
            (route) => false,
      );
    }
  }

  void _onBack() {
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRouter.home,
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: const AppAppBar.inner(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: _onBack,
                      icon: const Icon(
                        AppIcons.arrowBack,
                        color: AppColors.textLight,
                      ),
                      style: ButtonStyle(
                        backgroundColor: const WidgetStatePropertyAll(
                          AppColors.orangePrimary,
                        ),
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        padding: const WidgetStatePropertyAll(
                          EdgeInsets.all(8),
                        ),
                      ),
                    ),
                    const SizedBox(width: 52),
                    Expanded(
                      child: Text(
                        'Деталі акаунта',
                        style: AppTextStyles.sectionTitle24,
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                SizedBox(
                  height: 108,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        top: 18,
                        child: RoundedCard(
                          color: AppColors.orangePrimary,
                          height: 96,
                          onTap: _openHistory,
                          child: Row(
                            children: [
                              const SizedBox(width: 56),
                              Expanded(
                                child: Text(
                                  'Тут знаходиться твоя історія перевірки порід по фото',
                                  style: AppTextStyles.tileText16,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Icon(
                                AppIcons.chevronRight,
                                color: AppColors.textLight,
                                size: 26,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 18,
                        top: -4,
                        child: Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: AppColors.accentLight,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            AppIcons.list,
                            color: AppColors.brownDark,
                            size: 28,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
                Text(
                  'Особиста інформація',
                  style: AppTextStyles.sectionTitle24.copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),

                Container(
                  width: 335,
                  decoration: BoxDecoration(
                    color: AppColors.brownDark,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 26,
                    vertical: 20,
                  ),
                  child: Column(
                    children: [
                      IgnorePointer(
                        ignoring: true,
                        child: FormTextField(
                          label: 'Імʼя',
                          controller: _firstNameCtrl,
                        ),
                      ),
                      const SizedBox(height: 12),
                      IgnorePointer(
                        ignoring: true,
                        child: FormTextField(
                          label: 'Прізвище',
                          controller: _lastNameCtrl,
                        ),
                      ),
                      const SizedBox(height: 12),
                      IgnorePointer(
                        ignoring: true,
                        child: FormTextField(
                          label: 'Електронна пошта',
                          controller: _emailCtrl,
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: 122,
                  height: 35,
                  child: TextButton(
                    onPressed: _logout,
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors.brownDark,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(17),
                      ),
                    ),
                    child: Text(
                      'Вийти',
                      style: AppTextStyles.button16Dark.copyWith(
                        color: AppColors.textLight,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                Container(
                  width: 344,
                  decoration: BoxDecoration(
                    color: AppColors.errorRed,
                    borderRadius: BorderRadius.circular(35),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 18,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Видалення акаунта',
                        style: AppTextStyles.sectionTitle24.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textLight,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: Text(
                          'Незворотна дія, що видалить усі дані, які зберігались без можливості відновлення!',
                          style: AppTextStyles.helper9.copyWith(
                            fontSize: 14,
                            color: AppColors.textLight,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 22),
                      SizedBox(
                        width: 195,
                        height: 30,
                        child: TextButton(
                          onPressed: _deleteAccount,
                          style: TextButton.styleFrom(
                            backgroundColor: AppColors.errorRedDark,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(17),
                            ),
                          ),
                          child: Text(
                            'Видалити повністю',
                            style: AppTextStyles.helper9.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textLight,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: 344,
                  child: Text(
                    'Натискаючи "Видалити повністю", Ви погоджуєтеся із тим, що вся інформація буде видалена і відповідальність лише за Вами.',
                    style: AppTextStyles.helper9.copyWith(fontSize: 10),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
