import 'package:flutter/material.dart';

import '../../core/formatters.dart';
import '../../core/theme.dart';
import '../../core/widgets/common.dart';
import '../../home/home_shell.dart';
import '../model/project.dart';

/// M08 · Confirmation of the proposal.
class ProposalSentScreen extends StatelessWidget {
  const ProposalSentScreen({super.key, required this.project, required this.price, required this.deliveryDays});

  final Project project;
  final double price;
  final int deliveryDays;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final client = project.clientName.split(' ').first;
    return Scaffold(
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.fromLTRB(24, 48, 24, 24), children: [
          Center(
            child: Container(
              width: 88,
              height: 88,
              decoration: const BoxDecoration(color: ChambitaColors.greenSoft, shape: BoxShape.circle),
              child: const Icon(Icons.check, size: 44, color: ChambitaColors.green),
            ),
          ),
          const SizedBox(height: 20),
          Text(l10n.proposalSentTitle, textAlign: TextAlign.center, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text(l10n.proposalSentText(client), textAlign: TextAlign.center, style: const TextStyle(color: ChambitaColors.muted, fontSize: 15)),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: ChambitaColors.line)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(project.title, style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              _Row(l10n.yourPriceShort, formatMoney(price, context.languageCode)),
              _Row(l10n.deadline, l10n.daysCount(deliveryDays)),
              Row(children: [Expanded(child: Text(l10n.status, style: const TextStyle(color: ChambitaColors.muted))), statusPill(l10n, 'PENDING')]),
            ]),
          ),
          const SizedBox(height: 16),
          NoticeBox(text: l10n.proposalNotChosenNotice(client), icon: Icons.notifications_none),
          const SizedBox(height: 32),
          FilledButton(
            onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const HomeShell(initialTab: 1)), (_) => false),
            child: Text(l10n.seeInMyWork),
          ),
          const SizedBox(height: 8),
          TextButton(onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst), child: Text(l10n.keepExploring)),
        ]),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(children: [
          Expanded(child: Text(label, style: const TextStyle(color: ChambitaColors.muted))),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ]),
      );
}
