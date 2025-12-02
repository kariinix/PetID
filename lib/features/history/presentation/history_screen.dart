import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../auth/logic/auth_controller.dart';
import '../data/history_entry.dart';
import '../data/history_repository.dart';
import 'widgets/history_item_card.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  String _formatDate(DateTime dt) {
    final d = dt.day.toString().padLeft(2, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final y = dt.year.toString();
    return '$d.$m.$y';
  }

  void _onBack(BuildContext context) {
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final auth = AuthController.instance;
    final user = auth.currentUser;

    return AppScaffold(
      appBar: const AppAppBar.inner(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () => _onBack(context),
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
                const SizedBox(width: 38),
                Expanded(
                  child: Text(
                    'Історія перевірок',
                    style: AppTextStyles.sectionTitle24,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            if (user == null)
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Text(
                  'Щоб переглядати історію перевірок, потрібно увійти або зареєструватись.',
                  style: AppTextStyles.helper9.copyWith(fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              )
            else
              _HistoryList(
                userId: user.id,
                formatDate: _formatDate,
              ),
          ],
        ),
      ),
    );
  }
}

class _HistoryList extends StatelessWidget {
  const _HistoryList({
    required this.userId,
    required this.formatDate,
  });

  final String userId;
  final String Function(DateTime) formatDate;

  @override
  Widget build(BuildContext context) {
    final repo = HistoryRepository();

    return StreamBuilder<List<HistoryEntry>>(
      stream: repo.watchHistory(userId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.only(top: 24),
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return Padding(
            padding: const EdgeInsets.only(top: 24),
            child: Text(
              'Не вдалося завантажити історію.\nСпробуй пізніше.',
              style: AppTextStyles.helper9.copyWith(fontSize: 12),
              textAlign: TextAlign.center,
            ),
          );
        }

        final items = snapshot.data ?? [];

        if (items.isEmpty) {
          return Padding(
            padding: const EdgeInsets.only(top: 24),
            child: Text(
              'Поки що немає жодної перевірки.\nСпробуй перевірити породу на головному екрані :)',
              style: AppTextStyles.helper9.copyWith(fontSize: 12),
              textAlign: TextAlign.center,
            ),
          );
        }

        return Column(
          children: [
            for (final entry in items) ...[
              HistoryItemCard(
                dateText: formatDate(entry.createdAt),
                speciesUa: entry.speciesUa,
                breedNameUa: entry.breedNameUa ?? '',
                confidence: entry.confidence,
                imageUrl: entry.imageUrl,
              ),
              const SizedBox(height: 12),
            ],
          ],
        );
      },
    );
  }
}
