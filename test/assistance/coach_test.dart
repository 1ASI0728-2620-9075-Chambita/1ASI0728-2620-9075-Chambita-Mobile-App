import 'dart:convert';

import 'package:chambita_mobile/assistance/presentation/feedback_sheet.dart';
import 'package:chambita_mobile/projects/model/project.dart';
import 'package:chambita_mobile/projects/presentation/proposal_form_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  final project = Project.fromJson(projectJson());

  group('M07 · proposal coach (US41)', () {
    testWidgets('shows the suggestions of the AI without sending the proposal', (tester) async {
      final api = FakeApi()
        ..on('POST', '/assistant/proposal-reviews', {
          'suggestions': ['Menciona el plazo de cada entregable.'],
          'priceAssessment': 'ABOVE_RANGE',
          'coversDeliverables': false,
          'aiGenerated': true,
        });
      await pumpScreen(tester, await buildServices(api, user: valeria), ProposalFormScreen(project: project));
      await tester.enterText(find.byType(TextFormField).at(0), '600');
      await tester.enterText(find.byType(TextFormField).at(2), 'Hola, puedo hacerlo.');
      await tester.tap(find.widgetWithText(OutlinedButton, 'Revisar con el coach de IA'));
      await tester.pumpAndSettle();
      final body = jsonDecode(api.sent('POST', '/assistant/proposal-reviews').single.body);
      expect(body['projectId'], 'p1');
      expect(body['price'], 600.0);
      expect(find.text('Sugerido por IA'), findsOneWidget);
      expect(find.text('Menciona el plazo de cada entregable.'), findsOneWidget);
      expect(find.text('Tu precio supera el presupuesto: justifícalo o ajústalo.'), findsOneWidget);
      expect(api.sent('POST', '/projects/p1/proposals'), isEmpty);
    });

    testWidgets('lets the student continue when the assistant is unavailable', (tester) async {
      final api = FakeApi()
        ..fail('POST', '/assistant/proposal-reviews', 422, 'El asistente no está disponible en este momento. Puedes continuar sin él.');
      await pumpScreen(tester, await buildServices(api, user: valeria), ProposalFormScreen(project: project));
      await tester.enterText(find.byType(TextFormField).at(2), 'Hola, puedo hacerlo.');
      await tester.tap(find.widgetWithText(OutlinedButton, 'Revisar con el coach de IA'));
      await tester.pumpAndSettle();
      expect(find.text('El asistente no está disponible en este momento. Puedes continuar sin él.'), findsOneWidget);
      expect(find.widgetWithText(FilledButton, 'Enviar propuesta'), findsOneWidget);
    });
  });

  group('M13 · recommendations when not chosen (US42)', () {
    const declined = StudentProposal(
        id: 'pr1', projectId: 'p1', projectTitle: 'Identidad visual', projectStatus: 'IN_PROGRESS',
        category: 'GRAPHIC_DESIGN', price: 450, deliveryDays: 10, status: 'CLOSED');

    testWidgets('shows the recommendations of the coach', (tester) async {
      final api = FakeApi()
        ..on('GET', '/assistant/proposals/pr1/feedback', {
          'proposalId': 'pr1',
          'projectTitle': 'Identidad visual',
          'recommendations': ['Agrega a tu portafolio un logo para una marca de ropa.'],
          'aiGenerated': true,
        });
      await pumpScreen(tester, await buildServices(api, user: valeria), Scaffold(body: FeedbackSheet(proposal: declined)));
      await tester.pumpAndSettle();
      expect(find.text('Tu propuesta no fue elegida'), findsOneWidget);
      expect(find.text('Agrega a tu portafolio un logo para una marca de ropa.'), findsOneWidget);
    });

    testWidgets('explains when there are no recommendations yet', (tester) async {
      final api = FakeApi();
      await pumpScreen(tester, await buildServices(api, user: valeria), Scaffold(body: FeedbackSheet(proposal: declined)));
      await tester.pumpAndSettle();
      expect(find.textContaining('Aún no hay recomendaciones'), findsOneWidget);
    });
  });
}
