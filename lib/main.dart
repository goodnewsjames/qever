import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:qever/app.dart';
import 'package:qever/firebase_options.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/features/notes/models/note.dart';
import 'package:qever/core/services/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:userorient_flutter/userorient_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
    );

    final results = await Future.wait([
      _initializeFirebase(),
      _initializeHive(),
    ]);

    final hiveService = results[1] as HiveService;

    await AuthService.initialize(hiveService);

    if (userOrientApiKey.isNotEmpty) {
      UserOrient.configure(
        apiKey: userOrientApiKey,
        accentColor: primary,
        darkAccentColor: primary,
        keepWatermark: true,
      );
    }

    runApp(Qever(hiveService: hiveService));
  } catch (error, stackTrace) {
    debugPrint('Application initialization failed: $error');
    debugPrintStack(stackTrace: stackTrace);

    runApp(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'Qever could not start. Please restart the application.\n\n$error',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> _initializeFirebase() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  if (!kIsWeb) {
    await GoogleSignIn.instance.initialize();
  }
}

Future<HiveService> _initializeHive() async {
  await Hive.initFlutter();
  Hive.registerAdapter(NoteAdapter());
  final hiveService = HiveService();
  await hiveService.initialize();
  return hiveService;
}
