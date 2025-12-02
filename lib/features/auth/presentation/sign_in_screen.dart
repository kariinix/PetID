import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/form_text_field.dart';
import '../presentation/widgets/auth_form_card.dart';
import '../presentation/widgets/auth_text_link.dart';
import '../../../app_router.dart';
import '../logic/auth_controller.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();

  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  bool _isSubmitting = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    final ok = await AuthController.instance.signIn(
      email: _emailCtrl.text,
      password: _passwordCtrl.text,
    );

    if (!mounted) return;

    setState(() => _isSubmitting = false);

    if (ok) {
      Navigator.of(context).pushNamedAndRemoveUntil(
        AppRouter.account,
            (route) => false,
      );
    } else {
      final msg = AuthController.instance.error ?? 'Сталася помилка входу';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(msg),
        ),
      );
    }
  }

  void _goToRegister() {
    Navigator.of(context).pushReplacementNamed(AppRouter.register);
  }

  void _onBack() {
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: const AppAppBar.inner(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: _onBack,
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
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
                const SizedBox(width: 100),
                Expanded(
                  child: Text(
                    'Увійти',
                    style: AppTextStyles.sectionTitle24,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Text(
              'Це дасть можливість доступу до таких функцій:\n'
                  '• Сторінка особистого облікового запису\n'
                  '• Перегляд історії AI перевірок фото породи\n'
                  '• Додаткова інформація після перевірки\n'
                  '• 50 можливих перевірок на місяць',
              style: AppTextStyles.helper9.copyWith(fontSize: 12),
              textAlign: TextAlign.left,
            ),

            const SizedBox(height: 16),

            AuthFormCard(
              height: 230,
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    FormTextField(
                      label: 'Електронна пошта',
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 12),
                    FormTextField(
                      label: 'Пароль',
                      controller: _passwordCtrl,
                      obscureText: true,
                      textInputAction: TextInputAction.done,
                    ),
                    const SizedBox(height: 26),

                    SizedBox(
                      width: 130,
                      height: 33,
                      child: TextButton(
                        onPressed: _isSubmitting ? null : _onSubmit,
                        style: TextButton.styleFrom(
                          backgroundColor: AppColors.textLight,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(17),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: Text(
                          _isSubmitting ? 'Зачекай...' : 'Увійти',
                          style: AppTextStyles.button16Dark.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 4),
            AuthTextLink(
              description:
              'Ще немає акаунта?\nМожна зареєструватись натиснувши кнопку знизу :)',
              buttonLabel: 'Зареєструватись',
              onPressed: _goToRegister,
            ),
          ],
        ),
      ),
    );
  }
}
