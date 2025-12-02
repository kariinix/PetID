import 'package:cloud_firestore/cloud_firestore.dart';

class HistoryEntry {
  final String id;
  final String species;
  final String speciesUa;
  final String? breedKey;
  final String? breedNameUa;
  final double confidence;
  final String imageUrl;
  final DateTime createdAt;

  HistoryEntry({
    required this.id,
    required this.species,
    required this.speciesUa,
    required this.breedKey,
    required this.breedNameUa,
    required this.confidence,
    required this.imageUrl,
    required this.createdAt,
  });

  Map<String, dynamic> toFirestore() {
    return {
      'species': species,
      'speciesUa': speciesUa,
      'breedKey': breedKey,
      'breedNameUa': breedNameUa,
      'confidence': confidence,
      'imageUrl': imageUrl,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory HistoryEntry.fromFirestore(
      String id,
      Map<String, dynamic> data,
      ) {
    return HistoryEntry(
      id: id,
      species: data['species'] as String,
      speciesUa: data['speciesUa'] as String,
      breedKey: data['breedKey'] as String?,
      breedNameUa: data['breedNameUa'] as String?,
      confidence: (data['confidence'] as num).toDouble(),
      imageUrl: data['imageUrl'] as String,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }
}
