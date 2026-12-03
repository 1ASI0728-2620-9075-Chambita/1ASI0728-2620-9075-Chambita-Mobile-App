import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../certification/model/certificate.dart';
import '../../core/formatters.dart';
import '../../core/theme.dart';
import '../../core/widgets/common.dart';
import '../../iam/presentation/welcome_screen.dart';
import '../model/student_profile.dart';
import 'complete_profile_screen.dart';
import 'portfolio_sheet.dart';

/// M15 · Profile of the student with the certificates (US33).
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<(StudentProfile, List<Certificate>)>? _data;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _data ??= _load();
  }

  Future<(StudentProfile, List<Certificate>)> _load() async {
    final services = context.services;
    final id = services.session.user!.id;
    final results = await Future.wait([services.profiles.getStudent(id), services.certificates.mine(id)]);
    return (results[0] as StudentProfile, results[1] as List<Certificate>);
  }

  void _reload() => setState(() => _data = _load());

  Future<void> _signOut() async {
    final navigator = Navigator.of(context);
    await context.services.auth.signOut();
    navigator.pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const WelcomeScreen()), (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: ChambitaColors.page,
      appBar: AppBar(
        title: Text(l10n.tabProfile),
        actions: [
          const Padding(padding: EdgeInsets.only(right: 4), child: LanguageToggle()),
          IconButton(onPressed: _signOut, icon: const Icon(Icons.logout), tooltip: l10n.signOut),
        ],
      ),
      body: AsyncView(
        future: _data,
        onRetry: _reload,
        builder: (context, data) {
          final (profile, certificates) = data;
          return RefreshIndicator(
            onRefresh: () async => _reload(),
            child: ListView(padding: const EdgeInsets.all(16), children: [
              _Header(
                profile: profile,
                onPortfolio: () async {
                  await showPortfolioSheet(context, profile.portfolio);
                  _reload();
                },
                onEdit: () async {
                  final updated = await Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => CompleteProfileScreen(profile: profile)),
                  );
                  if (updated != null) _reload();
                },
              ),
              const SizedBox(height: 16),
              Text(l10n.myCertificates, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              if (certificates.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(l10n.noCertificatesYet, style: const TextStyle(color: ChambitaColors.muted)),
                ),
              for (final certificate in certificates) _CertificateTile(certificate: certificate),
              const SizedBox(height: 8),
              NoticeBox(text: l10n.certificateStatusHint, icon: Icons.info_outline),
            ]),
          );
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.profile, required this.onPortfolio, required this.onEdit});

  final StudentProfile profile;
  final VoidCallback onPortfolio;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rating = profile.newInPlatform
        ? l10n.newOnChambita
        : l10n.ratingSummary(profile.ratingCount, profile.ratingAverage?.toStringAsFixed(1) ?? '0');
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: ChambitaColors.line)),
      child: Column(children: [
        InitialsAvatar(initials(profile.fullName), size: 80),
        const SizedBox(height: 12),
        Text(profile.fullName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text(
          [profile.career, if (profile.cycle != null) l10n.cycleLabel(profile.cycle!)].whereType<String>().join(' · '),
          style: const TextStyle(color: ChambitaColors.muted),
        ),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center, children: [
          Pill.green(l10n.verifiedStudent, icon: Icons.check),
          Pill(rating),
        ]),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(child: OutlinedButton(onPressed: onPortfolio, child: Text(l10n.portfolio))),
          const SizedBox(width: 8),
          Expanded(child: OutlinedButton(onPressed: onEdit, child: Text(l10n.editProfile))),
        ]),
      ]),
    );
  }
}

class _CertificateTile extends StatelessWidget {
  const _CertificateTile({required this.certificate});

  final Certificate certificate;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: ChambitaColors.line)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: ChambitaColors.greenSoft, borderRadius: BorderRadius.circular(12)),
          child: const Icon(Icons.verified_outlined, color: ChambitaColors.green),
        ),
        title: Text(certificate.projectTitle, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(
            '${categoryLabel(l10n, certificate.category)} · ${l10n.scoreOutOfFive(certificate.score)} · ${formatDate(certificate.issuedAt, context.languageCode)}'),
        trailing: certificatePill(l10n, certificate.status),
        // US36: the link opens the public verification portal.
        onTap: certificate.isIssued ? () => launchUrl(Uri.parse(certificate.verificationUrl), mode: LaunchMode.externalApplication) : null,
      ),
    );
  }
}
