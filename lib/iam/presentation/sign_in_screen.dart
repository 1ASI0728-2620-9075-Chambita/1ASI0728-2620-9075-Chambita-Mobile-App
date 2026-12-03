import 'package:flutter/material.dart';

import '../../core/api_client.dart';
import '../../core/widgets/common.dart';
import 'onboarding_flow.dart';

/// Sign in of the student (US11).
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (!_form.currentState!.validate()) return;
    setState(() {
      _sending = true;
      _error = null;
    });
    final services = context.services;
    final navigator = Navigator.of(context);
    final l10n = context.l10n;
    try {
      final user = await services.auth.signIn(_email.text, _password.text);
      if (!user.isStudent) {
        // Clients use the web application.
        await services.auth.signOut();
        setState(() => _error = l10n.clientsUseWeb);
        return;
      }
      if (!mounted) return;
      await continueAfterSignIn(navigator, context, user);
    } on ApiException catch (error) {
      // US11: invalid credentials never say which field is wrong.
      if (mounted) setState(() => _error = error.status == 401 ? l10n.invalidCredentials : errorMessage(context, error));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.signIn)),
      body: SafeArea(
        child: Form(
          key: _form,
          child: AutofillGroup(
            child: ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24), children: [
              Text(l10n.welcomeBack, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w700)),
              const SizedBox(height: 24),
              if (_error != null) ...[NoticeBox(text: _error!, icon: Icons.error_outline, tone: NoticeTone.red), const SizedBox(height: 16)],
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.email],
                decoration: InputDecoration(labelText: l10n.email),
                validator: (value) => (value ?? '').trim().isEmpty ? l10n.validationRequired : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _password,
                obscureText: true,
                autofillHints: const [AutofillHints.password],
                decoration: InputDecoration(labelText: l10n.password),
                validator: (value) => (value ?? '').isEmpty ? l10n.validationRequired : null,
                onFieldSubmitted: (_) => _signIn(),
              ),
              const SizedBox(height: 24),
              FilledButton(onPressed: _sending ? null : _signIn, child: Text(_sending ? l10n.wait : l10n.signIn)),
            ]),
          ),
        ),
      ),
    );
  }
}
