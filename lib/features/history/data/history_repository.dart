import 'package:cloud_firestore/cloud_firestore.dart';

import 'history_entry.dart';

class HistoryRepository {
  HistoryRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _userHistoryCol(String userId) {
    return _firestore.collection('users').doc(userId).collection('history');
  }

  Future<void> addEntry({
    required String userId,
    required HistoryEntry entry,
  }) async {
    final col = _userHistoryCol(userId);
    await col.add(entry.toFirestore());
  }

  Stream<List<HistoryEntry>> watchHistory(String userId) {
    return _userHistoryCol(userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snap) => snap.docs
          .map(
            (doc) => HistoryEntry.fromFirestore(doc.id, doc.data()),
      )
          .toList(),
    );
  }
}
