import 'package:flutter/material.dart';
import 'package:qever/app.dart';
import 'package:qever/firebase_options.dart';
import 'package:qever/features/notes/models/note.dart';
import 'package:qever/core/services/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final results = await Future.wait([
    _initializeFirebase(),
    _initializeHive(),
  ]);

  final hiveService = results[1] as HiveService;

  runApp(Qever(hiveService: hiveService));
}

Future<void> _initializeFirebase() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await AuthService.initialize();
}

Future<HiveService> _initializeHive() async {
  await Hive.initFlutter();

  Hive.registerAdapter(NoteAdapter());

  final hiveService = HiveService();
  await hiveService.initialize();

  return hiveService;
}
