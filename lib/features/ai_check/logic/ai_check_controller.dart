import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/services/image_picker_service.dart';
import '../../auth/logic/auth_controller.dart';
import '../../history/data/history_entry.dart';
import '../../history/data/history_repository.dart';
import '../../breeds/data/breeds_repository.dart';
import '../../breeds/data/breed_model.dart';
import '../data/prediction_result.dart';
import 'pawenta_classifier.dart';

class AiCheckController extends ChangeNotifier {
  AiCheckController({
    PawentaClassifier? classifier,
    ImagePickerService? imagePicker,
    HistoryRepository? historyRepository,
    BreedsRepository? breedsRepository,
  })  : _classifier = classifier ?? PawentaClassifier(),
        _imagePicker = imagePicker ?? ImagePickerService(),
        _historyRepository = historyRepository ?? HistoryRepository(),
        _breedsRepository = breedsRepository ?? BreedsRepository();

  final PawentaClassifier _classifier;
  final ImagePickerService _imagePicker;
  final HistoryRepository _historyRepository;
  final BreedsRepository _breedsRepository;

  XFile? _pickedImage;
  PredictionResult? _result;
  bool _isLoading = false;

  String? _breedNameUa;
  String? _breedKey;
  String? _breedDescriptionUa;

  XFile? get pickedImage => _pickedImage;
  PredictionResult? get result => _result;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => AuthController.instance.isLoggedIn;

  String? get breedNameUa => _breedNameUa;
  String? get breedKey => _breedKey;
  String? get breedDescriptionUa => _breedDescriptionUa;

  void _setLoading(bool v) {
    _isLoading = v;
    notifyListeners();
  }

  Future<void> pickImage(BuildContext context) async {
    final file = await _imagePicker.pickFromGallery(imageQuality: 90);
    if (file == null) return;

    _pickedImage = file;
    _result = null;
    _breedNameUa = null;
    _breedKey = null;
    _breedDescriptionUa = null;
    notifyListeners();

    await _classifyCurrentImage();
  }

  Future<void> _classifyCurrentImage() async {
    if (_pickedImage == null) return;

    _setLoading(true);
    try {
      final imageFile = File(_pickedImage!.path);

      final prediction = await _classifier.classify(imageFile);
      _result = prediction;

      _breedNameUa = null;
      _breedKey = null;
      _breedDescriptionUa = null;

      if (prediction.isKnownBreed) {
        await _loadBreedForResult(prediction);
      }

      notifyListeners();

      await _saveHistoryIfLoggedIn(imageFile);
    } catch (e) {
      debugPrint('AiCheckController._classifyCurrentImage error: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> _loadBreedForResult(PredictionResult result) async {
    try {
      debugPrint('Prediction modelLabel: ${result.modelLabel}');
      final BreedModel? breed =
      await _breedsRepository.getByModelLabel(result.modelLabel);

      if (breed != null) {
        _breedKey = breed.id;
        _breedNameUa = breed.nameUa;
        _breedDescriptionUa =
            breed.descriptionFullUa ?? breed.descriptionUa ?? '';
      } else {
        _breedKey = null;
        _breedNameUa = 'Невідомо';
        _breedDescriptionUa = null;
      }
    } catch (e) {
      debugPrint('AiCheckController._loadBreedForResult error: $e');
      _breedKey = null;
      _breedNameUa = null;
      _breedDescriptionUa = null;
    }
  }

  Future<void> _saveHistoryIfLoggedIn(File imageFile) async {
    final user = AuthController.instance.currentUser;
    final result = _result;
    if (user == null || result == null) return;

    try {
      final imageUrl = imageFile.path;

      final hasBreed =
          _breedNameUa != null && _breedNameUa!.isNotEmpty;
      final isSpeciesHigh = result.isSpeciesHigh;
      final isBreedHigh = result.isBreedHigh && hasBreed;

      final speciesCode = isSpeciesHigh ? result.speciesKey : 'other';
      final speciesUa   = isSpeciesHigh ? result.speciesUa : 'Невідомо';

      final String? breedKey =
      isSpeciesHigh && isBreedHigh ? _breedKey : null;
      final String? breedNameUa =
      isSpeciesHigh && isBreedHigh ? _breedNameUa : 'Немає';

      final entry = HistoryEntry(
        id: '',
        species: speciesCode,
        speciesUa: speciesUa,
        breedKey: breedKey,
        breedNameUa: breedNameUa,
        confidence: result.confidence,
        imageUrl: imageUrl,
        createdAt: DateTime.now(),
      );

      await _historyRepository.addEntry(
        userId: user.id,
        entry: entry,
      );
    } catch (e) {
      debugPrint('AiCheckController._saveHistoryIfLoggedIn error: $e');
    }
  }

  @override
  void dispose() {
    _classifier.dispose();
    super.dispose();
  }
}
