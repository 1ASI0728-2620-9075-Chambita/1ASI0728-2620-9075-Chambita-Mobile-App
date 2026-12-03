import 'dart:convert';

import 'package:chambita_mobile/app.dart';
import 'package:chambita_mobile/core/api_client.dart';
import 'package:chambita_mobile/core/app_scope.dart';
import 'package:chambita_mobile/core/session.dart';
import 'package:chambita_mobile/iam/model/authenticated_user.dart';
import 'package:chambita_mobile/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:intl/date_symbol_data_local.dart';

const valeria = AuthenticatedUser(
  id: 's1',
  email: 'valeria.rojas@upc.edu.pe',
  fullName: 'Valeria Rojas',
  role: 'STUDENT',
  studentVerified: true,
  token: 'token-123',
);

/// Fake API: maps "METHOD /path" to a handler; records every request.
class FakeApi {
  final Map<String, http.Response Function(http.Request request)> routes = {};
  final List<http.Request> requests = [];

  void on(String method, String path, Object? body, {int status = 200}) =>
      routes['$method $path'] = (_) => http.Response(jsonEncode(body), status, headers: {'content-type': 'application/json'});

  void fail(String method, String path, int status, String detail) =>
      routes['$method $path'] = (_) => http.Response(jsonEncode({'status': status, 'detail': detail}), status,
          headers: {'content-type': 'application/json; charset=utf-8'});

  MockClient get client => MockClient((request) async {
        requests.add(request);
        final handler = routes['${request.method} ${request.url.path.replaceFirst('/api/v1', '')}'];
        return handler != null ? handler(request) : http.Response('{"detail":"not found"}', 404);
      });

  List<http.Request> sent(String method, String path) =>
      requests.where((request) => request.method == method && request.url.path.endsWith(path)).toList();
}

Future<AppServices> buildServices(FakeApi api, {AuthenticatedUser? user, String language = 'es'}) async {
  await initializeDateFormatting();
  final store = MemoryKeyValueStore();
  final session = SessionController(store);
  if (user != null) await session.save(user);
  final languageController = LanguageController(store);
  await languageController.change(language);
  return AppServices(
    api: ApiClient(
      baseUrl: 'http://api.test/api/v1',
      token: () => session.token,
      language: () => languageController.languageTag,
      httpClient: api.client,
    ),
    session: session,
    language: languageController,
  );
}

/// Pumps one screen with the app theme, localizations and services.
Future<void> pumpScreen(WidgetTester tester, AppServices services, Widget screen) async {
  tester.view.physicalSize = const Size(390 * 3, 1800 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(AppScope(
    services: services,
    child: MaterialApp(
      locale: services.language.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: screen,
    ),
  ));
  await tester.pumpAndSettle();
}

Future<void> pumpApp(WidgetTester tester, AppServices services) async {
  tester.view.physicalSize = const Size(390 * 3, 1800 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(ChambitaApp(services: services, useGoogleFonts: false));
  await tester.pumpAndSettle();
}

Map<String, dynamic> projectJson({String id = 'p1', String title = 'Identidad visual para marca de ropa', double budget = 450, String createdAt = '2026-11-14T10:00:00Z', String status = 'OPEN', int proposals = 5}) => {
      'id': id,
      'clientId': 'c1',
      'clientName': 'Rosa Huamán',
      'title': title,
      'description': 'Vendo ropa juvenil por Instagram y WhatsApp.',
      'category': 'GRAPHIC_DESIGN',
      'requiredSkills': ['Illustrator', 'Canva'],
      'deliverables': ['Logo', 'Paleta', '6 plantillas'],
      'budget': budget,
      'currency': 'PEN',
      'deadline': '2099-12-31',
      'assisted': false,
      'status': status,
      'proposalsCount': proposals,
      'createdAt': createdAt,
    };

Map<String, dynamic> engagementJson({String status = 'ACTIVE', List<Map<String, dynamic>> deliverables = const []}) => {
      'id': 'e1',
      'projectId': 'p1',
      'proposalId': 'pr1',
      'clientId': 'c1',
      'studentId': 's1',
      'projectTitle': 'Identidad visual para marca de ropa',
      'category': 'GRAPHIC_DESIGN',
      'agreedPrice': 450,
      'currency': 'PEN',
      'deliveryDays': 10,
      'deadline': '2099-12-31',
      'status': status,
      'createdAt': '2026-11-14T10:00:00Z',
      'deliverables': deliverables,
    };
