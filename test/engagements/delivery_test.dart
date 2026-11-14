import 'dart:convert';

import 'package:chambita_mobile/engagements/model/engagement.dart';
import 'package:chambita_mobile/engagements/presentation/delivery_screen.dart';
import 'package:chambita_mobile/engagements/presentation/engagement_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  final engagement = Engagement.fromJson(engagementJson());

  group('M12 · delivery (US25)', () {
    testWidgets('rejects an empty delivery without calling the API', (tester) async {
      final api = FakeApi();
      await pumpScreen(tester, await buildServices(api, user: valeria), DeliveryScreen(engagement: engagement, clientFirstName: 'Rosa'));
      await tester.tap(find.widgetWithText(FilledButton, 'Enviar entrega'));
      await tester.pumpAndSettle();
      expect(find.text('Adjunta un archivo o pega un enlace para entregar.'), findsOneWidget);
      expect(api.requests, isEmpty);
    });

    testWidgets('delivers a link with a comment', (tester) async {
      final api = FakeApi()..on('POST', '/engagements/e1/deliverables', {'id': 'd1'}, status: 201);
      await pumpScreen(tester, await buildServices(api, user: valeria), DeliveryScreen(engagement: engagement, clientFirstName: 'Rosa'));
      await tester.tap(find.text('Pegar enlace'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('delivery-link')), 'https://drive.google.com/entrega');
      await tester.enterText(find.byType(TextField).last, 'Logo, paleta y plantillas');
      await tester.tap(find.widgetWithText(FilledButton, 'Enviar entrega'));
      await tester.pumpAndSettle();
      expect(jsonDecode(api.sent('POST', '/engagements/e1/deliverables').single.body),
          {'fileUrl': null, 'linkUrl': 'https://drive.google.com/entrega', 'note': 'Logo, paleta y plantillas'});
    });
  });

  group('M10 · engagement', () {
    testWidgets('shows the held payment and the delivery button while active', (tester) async {
      final api = FakeApi()
        ..on('GET', '/engagements/e1', engagementJson())
        ..on('GET', '/engagements/e1/payments', {'status': 'HELD', 'studentPayout': 450})
        ..on('GET', '/projects/p1', projectJson());
      await pumpScreen(tester, await buildServices(api, user: valeria), const EngagementScreen(engagementId: 'e1'));
      expect(find.text('S/ 450.00 retenido'), findsOneWidget);
      expect(find.text('Cliente: Rosa Huamán · Entrega en ${daysToDeadline()} días'), findsOneWidget);
      expect(find.widgetWithText(FilledButton, 'Entregar trabajo'), findsOneWidget);
    });

    testWidgets('does not allow delivering while the payment is pending', (tester) async {
      final api = FakeApi()
        ..on('GET', '/engagements/e1', engagementJson(status: 'PENDING_PAYMENT'))
        ..on('GET', '/projects/p1', projectJson());
      await pumpScreen(tester, await buildServices(api, user: valeria), const EngagementScreen(engagementId: 'e1'));
      expect(find.textContaining('confirme el pago protegido'), findsOneWidget);
      expect(find.widgetWithText(FilledButton, 'Entregar trabajo'), findsNothing);
    });
  });
}

int daysToDeadline() {
  final now = DateTime.now();
  return DateTime(2099, 12, 31).difference(DateTime(now.year, now.month, now.day)).inDays;
}
