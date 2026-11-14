import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../core/widgets/common.dart';
import 'sign_in_screen.dart';
import 'sign_up_screen.dart';

/// M01 · Welcome.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: ChambitaColors.orangeSoft,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight - 40),
              child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Align(alignment: Alignment.centerRight, child: LanguageToggle()),
                const SizedBox(height: 24),
                Column(children: [
                  const BrandLogo(size: 88),
                  const SizedBox(height: 16),
                  const Text('chambita', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Text(l10n.welcomeTagline,
                      textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, color: ChambitaColors.muted)),
                ]),
                const SizedBox(height: 24),
                Column(children: [
                  _Benefit(icon: Icons.work_outline, color: ChambitaColors.orangeChip, ink: ChambitaColors.orangeInk, text: l10n.welcomeBenefitProjects),
                  _Benefit(icon: Icons.lock_outline, color: ChambitaColors.blueSoft, ink: ChambitaColors.blueInk, text: l10n.welcomeBenefitPayment),
                  _Benefit(icon: Icons.verified_outlined, color: ChambitaColors.greenSoft, ink: ChambitaColors.greenInk, text: l10n.welcomeBenefitCertificates),
                ]),
                const SizedBox(height: 24),
                Column(children: [
                  FilledButton(
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SignUpScreen())),
                    child: Text(l10n.createAccount),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SignInScreen())),
                    child: Text(l10n.haveAccount),
                  ),
                ]),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

class _Benefit extends StatelessWidget {
  const _Benefit({required this.icon, required this.color, required this.ink, required this.text});

  final IconData icon;
  final Color color;
  final Color ink;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: Row(children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: ink),
          ),
          const SizedBox(width: 14),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15, height: 1.4))),
        ]),
      );
}
