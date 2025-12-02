import 'package:cloud_firestore/cloud_firestore.dart';

import 'breed_model.dart';

class BreedsRepository {
  BreedsRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _col =>
      _firestore.collection('breeds');

  Future<BreedModel?> getByModelLabel(String modelLabel) async {
    final snap = await _col
        .where('modelLabel', isEqualTo: modelLabel)
        .limit(1)
        .get();

    if (snap.docs.isEmpty) return null;

    final doc = snap.docs.first;
    return BreedModel.fromFirestore(doc.id, doc.data());
  }

  Future<List<BreedModel>> getByType(String type) async {
    final snap = await _col
        .where('type', isEqualTo: type)
        .orderBy('order')
        .get();

    return snap.docs
        .map((doc) => BreedModel.fromFirestore(doc.id, doc.data()))
        .toList();
  }
}
