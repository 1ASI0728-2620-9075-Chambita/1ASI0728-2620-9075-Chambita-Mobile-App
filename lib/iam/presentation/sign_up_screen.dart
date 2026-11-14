import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/api_client.dart';
import '../../core/config.dart';
import '../../core/theme.dart';
import '../../core/widgets/common.dart';
import 'verify_code_screen.dart';

/// M02 · Student sign-up with the institutional email (US09).
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _acceptTerms = false;
  bool _submitted = false;
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    setState(() => _submitted = true);
    if (!_form.currentState!.validate() || !_acceptTerms) return;
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      await context.services.auth.signUpStudent(fullName: _name.text, email: _email.text, password: _password.text);
      if (!mounted) return;
      Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => VerifyCodeScreen(email: _email.text.trim(), password: _password.text),
      ));
    } on ApiException catch (error) {
      setState(() => _error = errorMessage(context, error));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.createAccount)),
      body: SafeArea(
        child: Form(
          key: _form,
          autovalidateMode: _submitted ? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
          child: ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24), children: [
            const SignUpSteps(current: 1),
            const SizedBox(height: 20),
            Text(l10n.signUpIntro, style: const TextStyle(fontSize: 15, color: ChambitaColors.muted)),
            const SizedBox(height: 20),
            if (_error != null) ...[NoticeBox(text: _error!, icon: Icons.error_outline, tone: NoticeTone.red), const SizedBox(height: 16)],
            TextFormField(
              controller: _name,
              textCapitalization: TextCapitalization.words,
              autofillHints: const [AutofillHints.name],
              decoration: InputDecoration(labelText: l10n.fullName),
              validator: (value) => (value ?? '').trim().isEmpty ? l10n.validationRequired : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              decoration: InputDecoration(labelText: l10n.institutionalEmail, helperText: l10n.institutionalEmailHint),
              validator: (value) => RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch((value ?? '').trim()) ? null : l10n.validationEmail,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _password,
              obscureText: true,
              autofillHints: const [AutofillHints.newPassword],
              decoration: InputDecoration(labelText: l10n.password, helperText: l10n.passwordLength),
              validator: (value) => (value ?? '').length < 8 ? l10n.passwordLength : null,
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              value: _acceptTerms,
              onChanged: (value) => setState(() => _acceptTerms = value ?? false),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
              activeColor: ChambitaColors.primary,
              title: Text.rich(TextSpan(text: '${l10n.acceptTerms} ', children: [
                TextSpan(
                  text: l10n.termsLink,
                  style: const TextStyle(color: ChambitaColors.primary, fontWeight: FontWeight.w700),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () => launchUrl(Uri.parse('${AppConfig.landingUrl}/terms.html?lang=${context.languageCode}')),
                ),
              ])),
              subtitle: _submitted && !_acceptTerms
                  ? Text(l10n.validationTerms, style: const TextStyle(color: ChambitaColors.red))
                  : null,
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: _sending ? null : _continue, child: Text(_sending ? l10n.wait : l10n.continueAction)),
            const SizedBox(height: 12),
            Text(l10n.businessHint, textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, color: ChambitaColors.muted)),
          ]),
        ),
      ),
    );
  }
}
