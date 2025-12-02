import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/widgets/app_scaffold.dart';

import '../../breeds/data/breed_model.dart';
import '../../breeds/data/breeds_repository.dart';

import 'widgets/breed_card.dart';
import 'widgets/breeds_toggle.dart';

class BreedsScreen extends StatefulWidget {
  const BreedsScreen({super.key});

  @override
  State<BreedsScreen> createState() => _BreedsScreenState();
}

class _BreedsScreenState extends State<BreedsScreen> {
  BreedsToggleValue _toggle = BreedsToggleValue.cats;

  final BreedsRepository _repository = BreedsRepository();

  bool _isLoading = true;
  List<BreedModel> _breeds = [];

  @override
  void initState() {
    super.initState();
    _loadBreeds();
  }

  Future<void> _loadBreeds() async {
    setState(() => _isLoading = true);

    final type = _toggle == BreedsToggleValue.cats ? 'cat' : 'dog';

    try {
      final items = await _repository.getByType(type);
      setState(() {
        _breeds = items;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  void _onToggleChanged(BreedsToggleValue value) {
    if (_toggle == value) return;
    setState(() => _toggle = value);
    _loadBreeds();
  }

  void _onBackPressed() {
    Navigator.of(context).maybePop();
  }

  Future<void> _openExternalUrl(String url) async {
    if (url.isEmpty) return;

    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } else {
      debugPrint('Cannot open URL: $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: const AppAppBar.inner(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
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
                      onPressed: _onBackPressed,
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
                        'Породи тваринок',
                        style: AppTextStyles.sectionTitle24,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                BreedsToggle(
                  value: _toggle,
                  onChanged: _onToggleChanged,
                ),

                const SizedBox(height: 24),

                if (_isLoading)
                  const Padding(
                    padding: EdgeInsets.only(top: 24),
                    child: CircularProgressIndicator(),
                  )
                else ...[
                  for (final breed in _breeds) ...[
                    BreedCard(
                      title: breed.nameUa,
                      description: breed.descriptionUa ?? '',
                      imageUrl: breed.imageUrl ?? '',
                      onMorePressed: () {
                        if (breed.externalUrl != null && breed.externalUrl!.isNotEmpty) {
                          _openExternalUrl(breed.externalUrl!);
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                  ],
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
