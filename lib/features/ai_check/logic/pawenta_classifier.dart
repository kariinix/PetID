import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart' as tfl;

import '../data/prediction_result.dart';

class PawentaClassifier {
  PawentaClassifier._internal();

  static final PawentaClassifier _instance = PawentaClassifier._internal();

  factory PawentaClassifier() => _instance;

  tfl.Interpreter? _interpreter;
  List<String> _labels = [];

  bool get isLoaded => _interpreter != null && _labels.isNotEmpty;

  Future<void> ensureLoaded() async {
    if (isLoaded) return;

    try {
      debugPrint('Loading TFLite model from assets...');
      final interpreter = await tfl.Interpreter.fromAsset(
        'assets/pawenta_efficientnetb0_other.tflite',
      );

      final labels = await _loadLabelsFromAssets('assets/pawenta_labels.txt');

      _interpreter = interpreter;
      _labels = labels;

      debugPrint('Interpreter created, '
          'input=${interpreter.getInputTensor(0).shape}, '
          'output=${interpreter.getOutputTensor(0).shape}');
    } catch (e, st) {
      debugPrint('PawentaClassifier.ensureLoaded() error: $e');
      debugPrint('STACK TRACE:\n$st');
      rethrow;
    }
  }


  Future<List<String>> _loadLabelsFromAssets(String path) async {
    final raw = await rootBundle.loadString(path);
    return raw
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();
  }

  Future<PredictionResult> classify(File imageFile) async {
    await ensureLoaded();

    final interpreter = _interpreter!;
    final inputTensor = interpreter.getInputTensor(0);
    final inputShape = inputTensor.shape;
    final int inputHeight = inputShape[1];
    final int inputWidth = inputShape[2];

    final bytes = await imageFile.readAsBytes();
    final img.Image? originalImage = img.decodeImage(bytes);
    if (originalImage == null) {
      throw Exception('Не вдалося декодувати зображення');
    }

    final img.Image resized = img.copyResize(
      originalImage,
      width: inputWidth,
      height: inputHeight,
    );

    final input = List.generate(
      1,
          (_) => List.generate(
        inputHeight,
            (_) => List.generate(
          inputWidth,
              (_) => List.filled(3, 0.0),
        ),
      ),
    );

    for (int y = 0; y < inputHeight; y++) {
      for (int x = 0; x < inputWidth; x++) {
        final pixel = resized.getPixel(x, y);
        input[0][y][x][0] = img.getRed(pixel).toDouble();
        input[0][y][x][1] = img.getGreen(pixel).toDouble();
        input[0][y][x][2] = img.getBlue(pixel).toDouble();
      }
    }

    interpreter.runInference([input]);

    final outputTensor = interpreter.getOutputTensor(0);
    final outputShape = outputTensor.shape;
    final int numClasses = outputShape.last;

    final output = List.generate(
      1,
          (_) => List<double>.filled(numClasses, 0.0),
    );

    outputTensor.copyTo(output);
    final probs = output[0];

    int bestIndex = 0;
    double bestProb = -1;
    for (int i = 0; i < probs.length; i++) {
      if (probs[i] > bestProb) {
        bestProb = probs[i];
        bestIndex = i;
      }
    }

    final rawLabel =
    (bestIndex >= 0 && bestIndex < _labels.length) ? _labels[bestIndex] : 'other';

    double otherProb = 0.0;
    final otherIndex = _labels.indexOf('other');
    if (otherIndex != -1 && otherIndex < probs.length) {
      otherProb = probs[otherIndex];
    }
    double speciesConfidence = 1.0 - otherProb;
    speciesConfidence = speciesConfidence.clamp(0.0, 1.0);

    final species = _getSpecies(rawLabel);
    final speciesUa = _getSpeciesUa(species, rawLabel);

    return PredictionResult(
      species: species,
      speciesUa: speciesUa,
      modelLabel: rawLabel,
      confidence: bestProb,
      speciesConfidence: speciesConfidence,
    );
  }

  Species _getSpecies(String label) {
    if (label == 'other') return Species.other;
    if (label.startsWith('cat')) return Species.cat;
    if (label.startsWith('dog')) return Species.dog;
    return Species.other;
  }

  String _getSpeciesUa(Species species, String label) {
    if (label == 'other') return 'Невідомо';
    switch (species) {
      case Species.cat:
        return 'Кіт';
      case Species.dog:
        return 'Собака';
      case Species.other:
        return 'Невідомо';
    }
  }

  void dispose() {
    _interpreter?.close();
    _interpreter = null;
    _labels = [];
  }
}
