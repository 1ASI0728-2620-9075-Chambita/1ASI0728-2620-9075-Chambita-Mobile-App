import 'dart:convert';

import 'package:chambita_mobile/iam/presentation/sign_in_screen.dart';
import 'package:chambita_mobile/iam/presentation/sign_up_screen.dart';
import 'package:chambita_mobile/iam/presentation/verify_code_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  group('M02 · student sign-up (US09)', () {
    testWidgets('requires accepting the terms before calling the API', (tester) async {
      final api = FakeApi();
      await pumpScreen(tester, await buildServices(api), const SignUpScreen());
      await tester.enterText(find.byType(TextFormField).at(0), 'Valeria Rojas');
      await tester.enterText(find.byType(TextFormField).at(1), 'valeria.rojas@upc.edu.pe');
      await tester.enterText(find.byType(TextFormField).at(2), 'Chambita2026!');
      await tester.tap(find.text('Continuar'));
      await tester.pumpAndSettle();
      expect(find.text('Debes aceptar los términos y condiciones.'), findsOneWidget);
      expect(api.requests, isEmpty);
    });

    testWidgets('shows the API message for a non-university email', (tester) async {
      final api = FakeApi()..fail('POST', '/authentication/sign-up', 422, 'Usa el correo de tu universidad para registrarte como estudiante.');
      await pumpScreen(tester, await buildServices(api), const SignUpScreen());
      await tester.enterText(find.byType(TextFormField).at(0), 'Valeria Rojas');
      await tester.enterText(find.byType(TextFormField).at(1), 'valeria@gmail.com');
      await tester.enterText(find.byType(TextFormField).at(2), 'Chambita2026!');
      await tester.tap(find.byType(Checkbox));
      await tester.tap(find.text('Continuar'));
      await tester.pumpAndSettle();
      expect(find.text('Usa el correo de tu universidad para registrarte como estudiante.'), findsOneWidget);
      expect(jsonDecode(api.sent('POST', '/authentication/sign-up').single.body)['role'], 'STUDENT');
    });

    testWidgets('opens the code screen after a valid sign-up', (tester) async {
      final api = FakeApi()..on('POST', '/authentication/sign-up', {'id': 's1'}, status: 201);
      await pumpScreen(tester, await buildServices(api), const SignUpScreen());
      await tester.enterText(find.byType(TextFormField).at(0), 'Valeria Rojas');
      await tester.enterText(find.byType(TextFormField).at(1), 'valeria.rojas@upc.edu.pe');
      await tester.enterText(find.byType(TextFormField).at(2), 'Chambita2026!');
      await tester.tap(find.byType(Checkbox));
      await tester.tap(find.text('Continuar'));
      await tester.pumpAndSettle();
      expect(find.byType(VerifyCodeScreen), findsOneWidget);
      expect(find.textContaining('valeria.rojas@upc.edu.pe', findRichText: true), findsOneWidget);
    });
  });

  group('M03 · verification code (US09)', () {
    testWidgets('asks for the six digits and shows a wrong code message', (tester) async {
      final api = FakeApi()..fail('POST', '/student-verifications/confirmations', 400, 'El código de verificación es incorrecto.');
      await pumpScreen(tester, await buildServices(api), const VerifyCodeScreen(email: 'valeria.rojas@upc.edu.pe', password: 'x'));
      await tester.enterText(find.byKey(const Key('verification-code')), '123');
      await tester.tap(find.text('Verificar'));
      await tester.pumpAndSettle();
      expect(find.text('Ingresa los 6 dígitos del código.'), findsOneWidget);
      await tester.enterText(find.byKey(const Key('verification-code')), '000000');
      await tester.tap(find.text('Verificar'));
      await tester.pumpAndSettle();
      expect(find.text('El código de verificación es incorrecto.'), findsOneWidget);
    });
  });

  group('sign-in (US11)', () {
    testWidgets('does not say which credential is wrong', (tester) async {
      final api = FakeApi()..fail('POST', '/authentication/sign-in', 401, 'Credenciales inválidas para valeria@upc.edu.pe');
      await pumpScreen(tester, await buildServices(api), const SignInScreen());
      await tester.enterText(find.byType(TextFormField).at(0), 'valeria@upc.edu.pe');
      await tester.enterText(find.byType(TextFormField).at(1), 'wrong');
      await tester.tap(find.widgetWithText(FilledButton, 'Iniciar sesión'));
      await tester.pumpAndSettle();
      expect(find.text('El correo o la contraseña no son correctos.'), findsOneWidget);
    });

    testWidgets('sends clients to the web application', (tester) async {
      final api = FakeApi()
        ..on('POST', '/authentication/sign-in', {
          'id': 'c1', 'email': 'rosa@gmail.com', 'fullName': 'Rosa Huamán', 'role': 'CLIENT', 'studentVerified': false, 'token': 't',
        });
      final services = await buildServices(api);
      await pumpScreen(tester, services, const SignInScreen());
      await tester.enterText(find.byType(TextFormField).at(0), 'rosa@gmail.com');
      await tester.enterText(find.byType(TextFormField).at(1), 'Chambita2026!');
      await tester.tap(find.widgetWithText(FilledButton, 'Iniciar sesión'));
      await tester.pumpAndSettle();
      expect(find.textContaining('aplicación web'), findsOneWidget);
      expect(services.session.isSignedIn, isFalse);
    });
  });
}
