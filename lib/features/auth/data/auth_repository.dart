import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'app_user.dart';

class AuthRepository {
  AuthRepository({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  FirebaseAuth get rawAuth => _auth;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  CollectionReference<Map<String, dynamic>> get _usersCol =>
      _firestore.collection('users');

  Future<AppUser> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final uid = cred.user!.uid;
    final now = DateTime.now();

    final appUser = AppUser(
      id: uid,
      email: email.trim(),
      firstName: firstName.trim(),
      lastName: lastName.trim(),
      checksThisMonth: 0,
      createdAt: now,
    );

    await _usersCol.doc(uid).set(appUser.toFirestore());
    return appUser;
  }

  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final uid = cred.user!.uid;
    return loadUser(uid);
  }

  Future<void> signOut() => _auth.signOut();

  Future<AppUser> loadUser(String uid) async {
    final doc = await _usersCol.doc(uid).get();
    if (!doc.exists) {
      throw Exception('User document not found');
    }
    return AppUser.fromFirestore(doc.id, doc.data()!);
  }

  Future<void> deleteAccountAndData() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final uid = user.uid;

    final historyCol = _usersCol.doc(uid).collection('history');
    final historySnap = await historyCol.get();
    for (final doc in historySnap.docs) {
      await doc.reference.delete();
    }

    await _usersCol.doc(uid).delete();

    await user.delete();
  }

  Future<void> updateChecksThisMonth(String uid, int newValue) {
    return _usersCol.doc(uid).update({'checksThisMonth': newValue});
  }
}
