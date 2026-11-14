import 'dart:convert';

import 'package:chambita_mobile/projects/model/project.dart';
import 'package:chambita_mobile/projects/presentation/projects_screen.dart';
import 'package:chambita_mobile/projects/presentation/proposal_form_screen.dart';
import 'package:chambita_mobile/projects/presentation/proposal_sent_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  group('M05 · project search (US18)', () {
    testWidgets('lists the open projects', (tester) async {
      final api = FakeApi()..on('GET', '/projects', [projectJson(), projectJson(id: 'p2', title: 'Logo y empaque para pastelería', budget: 320)]);
      await pumpScreen(tester, await buildServices(api, user: valeria), const Scaffold(body: ProjectsScreen()));
      expect(find.text('2 proyectos abiertos'), findsOneWidget);
      expect(find.text('Identidad visual para marca de ropa'), findsOneWidget);
      expect(find.text('S/ 320.00'), findsOneWidget);
      expect(api.requests.first.url.queryParameters['status'], 'OPEN');
    });

    testWidgets('suggests widening the filters when nothing matches', (tester) async {
      final api = FakeApi()..on('GET', '/projects', []);
      await pumpScreen(tester, await buildServices(api, user: valeria), const Scaffold(body: ProjectsScreen()));
      await tester.enterText(find.byType(TextField).first, 'robótica');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();
      expect(find.text('No hay proyectos con estos filtros'), findsOneWidget);
      expect(find.text('Prueba ampliar el rango de presupuesto o elegir otra categoría.'), findsOneWidget);
      expect(api.requests.last.url.queryParameters['q'], 'robótica');
    });
  });

  group('M07 · proposal (US19)', () {
    final project = Project.fromJson(projectJson());

    testWidgets('sends price, deadline and message', (tester) async {
      final api = FakeApi()..on('POST', '/projects/p1/proposals', {'id': 'pr1'}, status: 201);
      await pumpScreen(tester, await buildServices(api, user: valeria), ProposalFormScreen(project: project));
      await tester.enterText(find.byType(TextFormField).at(1), '10');
      await tester.enterText(find.byType(TextFormField).at(2), 'Te propongo tres bocetos de logo en la primera semana.');
      await tester.tap(find.widgetWithText(FilledButton, 'Enviar propuesta'));
      await tester.pumpAndSettle();
      final body = jsonDecode(api.sent('POST', '/projects/p1/proposals').single.body);
      expect(body, {'price': 450.0, 'deliveryDays': 10, 'message': 'Te propongo tres bocetos de logo en la primera semana.'});
      expect(find.byType(ProposalSentScreen), findsOneWidget);
    });

    testWidgets('shows why a duplicated proposal is rejected', (tester) async {
      final api = FakeApi()..fail('POST', '/projects/p1/proposals', 409, 'Ya enviaste una propuesta a este proyecto.');
      await pumpScreen(tester, await buildServices(api, user: valeria), ProposalFormScreen(project: project));
      await tester.enterText(find.byType(TextFormField).at(2), 'Hola');
      await tester.tap(find.widgetWithText(FilledButton, 'Enviar propuesta'));
      await tester.pumpAndSettle();
      expect(find.text('Ya enviaste una propuesta a este proyecto.'), findsOneWidget);
    });

    testWidgets('validates the message before sending', (tester) async {
      final api = FakeApi();
      await pumpScreen(tester, await buildServices(api, user: valeria), ProposalFormScreen(project: project));
      await tester.tap(find.widgetWithText(FilledButton, 'Enviar propuesta'));
      await tester.pumpAndSettle();
      expect(find.text('Este dato es obligatorio.'), findsOneWidget);
      expect(api.requests, isEmpty);
    });
  });
}
