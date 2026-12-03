import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/api_client.dart';
import '../../core/theme.dart';
import '../../core/widgets/common.dart';
import 'onboarding_flow.dart';

/// M03 · Six-digit code sent to the institutional email (US09).
class VerifyCodeScreen extends StatefulWidget {
  const VerifyCodeScreen({super.key, required this.email, this.password, this.sendCodeFirst = false});

  final String email;

  /// Known after sign-up, to sign in once the email is verified.
  final String? password;

  /// A student who signed in without verifying asks for a new code first.
  final bool sendCodeFirst;

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final _code = TextEditingController();
  final _focus = FocusNode();
  bool _sending = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _code.addListener(() => setState(() {}));
    if (widget.sendCodeFirst) WidgetsBinding.instance.addPostFrameCallback((_) => _resend(silent: true));
  }

  @override
  void dispose() {
    _code.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (_code.text.length != 6) {
      setState(() => _error = context.l10n.codeIncomplete);
      return;
    }
    setState(() {
      _sending = true;
      _error = null;
    });
    final services = context.services;
    final navigator = Navigator.of(context);
    try {
      await services.auth.confirmCode(widget.email, _code.text);
      final user = widget.password != null
          ? await services.auth.signIn(widget.email, widget.password!)
          : services.session.user!.copyWith(studentVerified: true);
      await services.session.save(user);
      if (!mounted) return;
      await continueAfterSignIn(navigator, context, user);
    } on ApiException catch (error) {
      if (mounted) setState(() => _error = errorMessage(context, error));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<void> _resend({bool silent = false}) async {
    try {
      await context.services.auth.sendNewCode(widget.email);
      if (mounted && !silent) showMessage(context, context.l10n.codeResent);
    } on ApiException catch (error) {
      if (mounted) setState(() => _error = errorMessage(context, error));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.verifyEmailTitle)),
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24), children: [
          const SignUpSteps(current: 2),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(color: ChambitaColors.orangeChip, borderRadius: BorderRadius.circular(20)),
              child: const Icon(Icons.mail_outline, size: 36, color: ChambitaColors.orangeInk),
            ),
          ),
          const SizedBox(height: 24),
          Text(l10n.checkInbox, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text.rich(TextSpan(text: l10n.codeSentTo, children: [
            TextSpan(text: widget.email, style: const TextStyle(fontWeight: FontWeight.w700, color: ChambitaColors.ink)),
          ]), style: const TextStyle(fontSize: 15, color: ChambitaColors.muted)),
          const SizedBox(height: 24),
          _CodeBoxes(controller: _code, focusNode: _focus, label: l10n.verificationCode),
          const SizedBox(height: 16),
          Row(children: [
            const Icon(Icons.schedule, size: 18, color: ChambitaColors.muted),
            const SizedBox(width: 8),
            Expanded(child: Text(l10n.codeExpires, style: const TextStyle(fontSize: 14, color: ChambitaColors.muted))),
          ]),
          if (_error != null) ...[const SizedBox(height: 16), NoticeBox(text: _error!, icon: Icons.error_outline, tone: NoticeTone.red)],
          const SizedBox(height: 32),
          FilledButton(onPressed: _sending ? null : _verify, child: Text(_sending ? l10n.wait : l10n.verify)),
          const SizedBox(height: 8),
          TextButton(onPressed: _resend, child: Text(l10n.resendCode)),
        ]),
      ),
    );
  }
}

/// Six boxes over a single numeric field, so paste and the keyboard work as usual.
class _CodeBoxes extends StatelessWidget {
  const _CodeBoxes({required this.controller, required this.focusNode, required this.label});

  final TextEditingController controller;
  final FocusNode focusNode;
  final String label;

  @override
  Widget build(BuildContext context) {
    final digits = controller.text;
    return Stack(children: [
      Row(children: [
        for (var index = 0; index < 6; index++) ...[
          Expanded(
            child: GestureDetector(
              onTap: focusNode.requestFocus,
              child: Container(
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: index == digits.length && focusNode.hasFocus ? ChambitaColors.primary : ChambitaColors.inputLine,
                    width: index == digits.length && focusNode.hasFocus ? 2 : 1,
                  ),
                ),
                child: Text(index < digits.length ? digits[index] : '',
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
              ),
            ),
          ),
          if (index < 5) const SizedBox(width: 8),
        ],
      ]),
      Positioned.fill(
        // Invisible but kept in the semantics tree, so screen readers reach the code field.
        child: Opacity(
          opacity: 0,
          alwaysIncludeSemantics: true,
          child: TextField(
            key: const Key('verification-code'),
            controller: controller,
            focusNode: focusNode,
            autofocus: true,
            keyboardType: TextInputType.number,
            autofillHints: const [AutofillHints.oneTimeCode],
            inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(6)],
            decoration: InputDecoration(labelText: label),
          ),
        ),
      ),
    ]);
  }
}
