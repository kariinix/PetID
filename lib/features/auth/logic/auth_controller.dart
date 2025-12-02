import 'package:flutter/foundation.dart';

import '../data/app_user.dart';
import '../data/auth_repository.dart';

class AuthController extends ChangeNotifier {
  AuthController._internal() {
    _repo.authStateChanges().listen((firebaseUser) async {
      if (firebaseUser == null) {
        _currentUser = null;
        notifyListeners();
        return;
      }

      try {
        final user = await _repo.loadUser(firebaseUser.uid);
        _currentUser = user;
        notifyListeners();
      } catch (e) {
        debugPrint('AuthController: loadUser error: $e');
      }
    });
  }

  static final AuthController instance = AuthController._internal();

  final AuthRepository _repo = AuthRepository();

  AppUser? _currentUser;
  bool _isLoading = false;
  String? _error;

  AppUser? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => _currentUser != null;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? message) {
    _error = message;
    notifyListeners();
  }

  Future<bool> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    _setError(null);
    _setLoading(true);
    try {
      final user = await _repo.register(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
      );
      _currentUser = user;
      _setLoading(false);
      return true;
    } catch (e) {
      debugPrint('AuthController.register error: $e');
      _setError(_friendlyError(e));
      _setLoading(false);
      return false;
    }
  }

  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    _setError(null);
    _setLoading(true);
    try {
      final user = await _repo.signIn(
        email: email,
        password: password,
      );
      _currentUser = user;
      _setLoading(false);
      return true;
    } catch (e) {
      debugPrint('AuthController.signIn error: $e');
      _setError(_friendlyError(e));
      _setLoading(false);
      return false;
    }
  }

  Future<void> signOut() async {
    _setError(null);
    _setLoading(true);
    try {
      await _repo.signOut();
      _currentUser = null;
    } catch (e) {
      debugPrint('AuthController.signOut error: $e');
      _setError(_friendlyError(e));
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> deleteAccountAndData() async {
    _setError(null);
    _setLoading(true);
    try {
      await _repo.deleteAccountAndData();
      _currentUser = null;
      _setLoading(false);
      return true;
    } catch (e) {
      debugPrint('AuthController.deleteAccount error: $e');
      _setError(_friendlyError(e));
      _setLoading(false);
      return false;
    }
  }

  String _friendlyError(Object e) {
    final msg = e.toString();
    if (msg.contains('wrong-password')) {
      return 'Невірний пароль';
    }
    if (msg.contains('user-not-found')) {
      return 'Користувача з такою поштою не знайдено';
    }
    if (msg.contains('email-already-in-use')) {
      return 'Ця пошта вже використовується';
    }
    return 'Сталася помилка. Спробуй ще раз.';
  }
}
