import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'app.dart';
import 'core/api_client.dart';
import 'core/app_scope.dart';
import 'core/config.dart';
import 'core/session.dart';
import 'iam/presentation/welcome_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  const store = SecureKeyValueStore();
  final session = SessionController(store);
  final language = LanguageController(store);
  await Future.wait([session.restore(), language.restore(PlatformDispatcher.instance.locale)]);

  final navigatorKey = GlobalKey<NavigatorState>();
  final api = ApiClient(
    baseUrl: AppConfig.apiBaseUrl,
    token: () => session.token,
    language: () => language.languageTag,
    // An expired session goes back to the welcome screen.
    onUnauthorized: () async {
      await session.clear();
      navigatorKey.currentState?.pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const WelcomeScreen()), (_) => false);
    },
  );
  runApp(ChambitaApp(services: AppServices(api: api, session: session, language: language), navigatorKey: navigatorKey));
}
