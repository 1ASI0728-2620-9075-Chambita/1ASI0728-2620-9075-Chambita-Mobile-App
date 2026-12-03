import 'dart:convert';

import 'package:chambita_mobile/profiles/model/student_profile.dart';
import 'package:chambita_mobile/profiles/presentation/complete_profile_screen.dart';
import 'package:chambita_mobile/profiles/presentation/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

Map<String, dynamic> profileJson({bool complete = true}) => {
      'id': 'sp1', 'userId': 's1', 'fullName': 'Valeria Rojas', 'university': 'UPC', 'career': 'Diseño Gráfico', 'cycle': 7,
      'bio': null, 'skills': ['Illustrator'], 'serviceCategories': complete ? ['GRAPHIC_DESIGN'] : [], 'ratingAverage': 5.0,
      'ratingCount': 1, 'newInPlatform': false, 'certificateCount': 1, 'complete': complete, 'portfolio': [],
    };

void main() {
  testWidgets('M04 · requires at least one service category (US13)', (tester) async {
    final api = FakeApi();
    final profile = StudentProfile.fromJson(profileJson(complete: false));
    await pumpScreen(tester, await buildServices(api, user: valeria), CompleteProfileScreen(profile: profile, onboarding: true));
    expect(find.text('Paso 3 de 3'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Guardar y ver proyectos'));
    await tester.pumpAndSettle();
    expect(find.text('Elige al menos una categoría.'), findsOneWidget);
    expect(api.requests, isEmpty);
  });

  testWidgets('M04 · saves career, cycle, skills and categories (US13)', (tester) async {
    final api = FakeApi()..on('PUT', '/students/s1/profile', profileJson());
    final profile = StudentProfile.fromJson(profileJson(complete: false));
    await pumpScreen(tester, await buildServices(api, user: valeria), CompleteProfileScreen(profile: profile));
    await tester.tap(find.widgetWithText(FilterChip, 'Diseño gráfico'));
    await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();
    final body = jsonDecode(api.sent('PUT', '/students/s1/profile').single.body);
    expect(body['career'], 'Diseño Gráfico');
    expect(body['cycle'], 7);
    expect(body['skills'], ['Illustrator']);
    expect(body['serviceCategories'], ['GRAPHIC_DESIGN']);
  });

  testWidgets('M15 · lists certificates with their status (US33)', (tester) async {
    final api = FakeApi()
      ..on('GET', '/students/s1', profileJson())
      ..on('GET', '/students/s1/certificates', [
        {'id': 'c1', 'projectTitle': 'Identidad visual para marca de ropa', 'category': 'GRAPHIC_DESIGN', 'score': 5,
         'issuedAt': '2026-11-14T10:00:00Z', 'status': 'ISSUED', 'verificationUrl': 'https://portal/?hash=0x1'},
        {'id': 'c2', 'projectTitle': 'Banner para Facebook', 'category': 'GRAPHIC_DESIGN', 'score': 4,
         'issuedAt': '2026-11-14T11:00:00Z', 'status': 'PENDING', 'verificationUrl': 'https://portal/?hash=0x2'},
      ]);
    await pumpScreen(tester, await buildServices(api, user: valeria), const ProfileScreen());
    expect(find.text('Valeria Rojas'), findsOneWidget);
    expect(find.text('Estudiante verificado'), findsOneWidget);
    expect(find.text('Emitido'), findsOneWidget);
    expect(find.text('En proceso'), findsOneWidget);
  });
}
