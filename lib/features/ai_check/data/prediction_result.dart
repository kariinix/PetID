enum Species {
  cat,
  dog,
  other,
}

class PredictionResult {
  final Species species;
  final String speciesUa;
  final String modelLabel;
  final double confidence;
  final double speciesConfidence;

  const PredictionResult({
    required this.species,
    required this.speciesUa,
    required this.modelLabel,
    required this.confidence,
    required this.speciesConfidence,
  });

  bool get isOther => species == Species.other || modelLabel == 'other';

  bool get isKnownBreed => !isOther;

  String get speciesKey {
    switch (species) {
      case Species.cat:
        return 'cat';
      case Species.dog:
        return 'dog';
      case Species.other:
        return 'other';
    }
  }

  bool get isSpeciesHigh  => confidence >= 0.40;
  bool get isBreedHigh  => confidence >= 0.80;
}
