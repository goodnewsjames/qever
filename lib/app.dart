import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/core/utils/theme/theme.dart';
import 'package:qever/features/authentication/controllers/registration_controller.dart';
import 'package:qever/features/notes/controllers/notes_provider.dart';
import 'package:qever/features/notes/controllers/trash_controller.dart';
import 'package:qever/features/notes/screens/main_page.dart';
import 'package:qever/features/authentication/screens/registration_page.dart';
import 'package:qever/core/services/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fleather/fleather.dart';
import 'package:flutter/material.dart' as flutter;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class Qever extends StatelessWidget {
  final HiveService hiveService;
  final Widget? home;
  const Qever({
    required this.hiveService,
    this.home,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<HiveService>.value(value: hiveService),
        Provider<CloudService>(
          create: (_) => CloudService(),
        ),
        Provider<SyncService>(
          lazy: false,
          create: (context) {
            final cloud = context.read<CloudService>();
            final hive = context.read<HiveService>();
            return SyncService(cloud: cloud, hive: hive);
          },
          dispose: (_, sync) => sync.dispose(),
        ),
        ChangeNotifierProvider(
          create: (context) {
            final provider = NotesProvider(
              context.read<HiveService>(),
            );
            context.read<SyncService>().addListener(
              () async {
                await provider.loadAllNotes();
              },
            );
            WidgetsBinding.instance.addPostFrameCallback((
              _,
            ) async {
              await provider.loadAllNotes();
            });
            return provider;
          },
        ),
        ChangeNotifierProvider(
          create: (context) {
            final controller = TrashController(
              context.read<HiveService>(),
              context.read<CloudService>(),
            );
            context.read<SyncService>().addListener(() {
              controller.loadTrashNotes();
            });
            return controller..loadTrashNotes();
          },
        ),
        ChangeNotifierProvider(
          create: (context) => RegistrationController(),
        ),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Qever',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        builder: (context, child) {
          final hostTheme = Theme.of(context);
          return flutter.Theme(
            data: flutter.ThemeData(
              brightness: hostTheme.brightness,
              fontFamily: hostTheme
                  .textTheme
                  .bodyMedium
                  ?.fontFamily,
            ),
            child: child ?? const flutter.SizedBox.shrink(),
          );
        },
        localizationsDelegates:
            FleatherLocalizations.localizationsDelegates,

        supportedLocales:
            FleatherLocalizations.supportedLocales,
        home:
            home ??
            StreamBuilder<User?>(
              stream: AuthService.userStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return CircularProgressIndicator(
                    color: primary,
                  );
                }
                final user = snapshot.data;

                return (user != null &&
                        (user.emailVerified ||
                            user.isAnonymous))
                    ? MainPage()
                    : RegistrationPage();
              },
            ),
      ),
    );
  }
}
