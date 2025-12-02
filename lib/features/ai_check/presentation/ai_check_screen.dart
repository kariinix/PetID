import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/outlined_chip.dart';
import '../../../core/widgets/primary_button.dart';
import '../../auth/logic/auth_controller.dart';
import '../../history/data/history_entry.dart';
import '../../history/data/history_repository.dart';
import '../logic/ai_check_controller.dart';
import 'widgets/ai_image_preview.dart';
import 'widgets/ai_result_card.dart';

class AiCheckScreen extends StatefulWidget {
  const AiCheckScreen({super.key});

  @override
  State<AiCheckScreen> createState() => _AiCheckScreenState();
}

class _AiCheckScreenState extends State<AiCheckScreen> {
  late final AiCheckController _controller;

  final HistoryRepository _historyRepo = HistoryRepository();
  final FirebaseStorage _storage = FirebaseStorage.instance;
  String? _lastSavedImagePath;

  @override
  void initState() {
    super.initState();
    _controller = AiCheckController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _saveCurrentResultToHistory() async {
    final user = AuthController.instance.currentUser;
    if (user == null) return;

    final result = _controller.result;
    final image = _controller.pickedImage;
    if (result == null || image == null) return;

    if (_lastSavedImagePath == image.path) return;
    _lastSavedImagePath = image.path;

    try {
      final fileName =
          'history/${user.id}/${DateTime.now().millisecondsSinceEpoch}.jpg';
      final ref = _storage.ref().child(fileName);

      final bytes = await image.readAsBytes();
      await ref.putData(bytes);
      final url = await ref.getDownloadURL();

      final isSpeciesHigh = _controller.result!.isSpeciesHigh;

      final speciesCode = isSpeciesHigh ? result.speciesKey : 'other';
      final speciesUa = isSpeciesHigh ? result.speciesUa : 'Невідомо';

      final hasBreed =
          _controller.breedNameUa != null && _controller.breedNameUa!.isNotEmpty;
      final isBreedHigh = result.isBreedHigh && hasBreed;

      final breedNameUa =
      isSpeciesHigh && isBreedHigh ? _controller.breedNameUa : 'Немає';
      final breedKey = isSpeciesHigh && isBreedHigh ? _controller.breedKey : null;

      final entry = HistoryEntry(
        id: '',
        species: speciesCode,
        speciesUa: speciesUa,
        breedKey: breedKey,
        breedNameUa: breedNameUa,
        confidence: result.confidence,
        imageUrl: url,
        createdAt: DateTime.now(),
      );

      await _historyRepo.addEntry(
        userId: user.id,
        entry: entry,
      );
    } catch (e) {
      debugPrint('Failed to save history: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: const AppAppBar.inner(),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final result = _controller.result;
          final hasImage = _controller.pickedImage != null;

          if (result != null && hasImage && _controller.isLoggedIn) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _saveCurrentResultToHistory();
            });
          }

          String speciesText = 'Невідомо';
          String breedText = 'Немає';

          if (result != null) {
            final isSpeciesHigh = result.isSpeciesHigh;
            final hasBreed =
                _controller.breedNameUa != null && _controller.breedNameUa!.isNotEmpty;
            final isBreedHigh = result.isBreedHigh && hasBreed;

            if (!isSpeciesHigh) {
              speciesText = 'Невідомо';
              breedText = 'Немає';
            } else {
              speciesText = result.speciesUa;

              if (isBreedHigh) {

                breedText = _controller.breedNameUa!;
              } else {

                breedText = 'Немає';
              }
            }
          }

          String backText = '';
          if (result != null) {
            final isSpeciesHigh = result.isSpeciesHigh;
            final hasBreed =
                _controller.breedNameUa != null && _controller.breedNameUa!.isNotEmpty;
            final isBreedHigh = result.isBreedHigh && hasBreed;

            if (!isSpeciesHigh) {
              backText =
              'На жаль, я не можу визначити хто це на фото, '
                  'але можеш спробувати додати щось із котиком або собакою, '
                  'тоді я допоможу тобі визначити, хто це та яка саме порода :)';
            } else if (!isBreedHigh) {
              backText =
              'На жаль твоя тваринка не має породи, але їй також\n'
                  'потрібна любов та турбота!\n\n'
                  'Не забувай, що ми завжди відповідаємо за тих,\n'
                  'кого приручили 🤍';
            } else {
              backText = _controller.breedDescriptionUa ??
                  'Для цієї породи ще немає детального опису, '
                      'але ти вже знаєш її назву — $breedText.';
            }
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 40),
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
                          onPressed: () => Navigator.of(context).maybePop(),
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
                          ),
                        ),
                        const SizedBox(width: 38),
                        Expanded(
                          child: Text(
                            'Перевірка породи',
                            style: AppTextStyles.sectionTitle24,
                            textAlign: TextAlign.left,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    const OutlinedChip(
                      label: 'використовує штучний інтелект',
                      textStyle: AppTextStyles.aiCaption10,
                      borderColor: AppColors.accentLight,
                      backgroundColor: AppColors.accentLight,
                      padding: EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 6,
                      ),
                    ),

                    const SizedBox(height: 28),

                    SizedBox(
                      width: 285,
                      child: PrimaryButton(
                        label: 'Обрати фото з галереї',
                        onPressed: _controller.isLoading
                            ? null
                            : () {
                          _lastSavedImagePath = null;
                          _controller.pickImage(context);
                        },
                      ),
                    ),

                    const SizedBox(height: 16),

                    SizedBox(
                      width: 285,
                      child: Text(
                        'Зазвичай модель дає 98% впевненості, але як і ми всі — '
                            'може помилятись, тому не варто повністю їй довіряти :)',
                        style: AppTextStyles.helper9,
                        textAlign: TextAlign.center,
                      ),
                    ),

                    const SizedBox(height: 32),

                    if (_controller.isLoading)
                      const CircularProgressIndicator()
                    else if (hasImage && result != null) ...[
                      AiImagePreview(
                        image: _controller.pickedImage!,
                        backText: backText,
                      ),
                      const SizedBox(height: 24),
                      AiResultCard(
                        speciesUa: speciesText,
                        breedNameUa: breedText,
                        confidence: result.confidence,
                        isRegistered: _controller.isLoggedIn,
                      ),
                    ] else if (hasImage) ...[
                      AiImagePreview(
                        image: _controller.pickedImage!,
                        backText: '',
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
