import 'package:flutter/material.dart';
import 'core/services/firebase_initializer.dart';
import 'app.dart';

Future<void> main() async {
  await FirebaseInitializer.init();
  runApp(const PetIdApp());
}

