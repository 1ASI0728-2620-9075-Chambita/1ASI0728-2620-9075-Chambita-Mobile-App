import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/app_scope.dart';
import 'core/theme.dart';
import 'home/home_shell.dart';
import 'iam/presentation/welcome_screen.dart';
import 'l10n/app_localizations.dart';

class ChambitaApp extends StatelessWidget {
  const ChambitaApp({super.key, required this.services, this.useGoogleFonts = true, this.navigatorKey});

  final AppServices services;
  final bool useGoogleFonts;
  final GlobalKey<NavigatorState>? navigatorKey;

  @override
  Widget build(BuildContext context) => AppScope(
        services: services,
        child: ListenableBuilder(
          listenable: services.language,
          builder: (context, _) => MaterialApp(
            navigatorKey: navigatorKey,
            onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
            debugShowCheckedModeBanner: false,
            theme: buildChambitaTheme(useGoogleFonts: useGoogleFonts),
            locale: services.language.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            // A saved, verified session goes straight to the projects (US11).
            home: services.session.user?.studentVerified == true ? const HomeShell() : const WelcomeScreen(),
          ),
        ),
      );
}
