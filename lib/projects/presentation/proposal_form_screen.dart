import 'package:flutter/material.dart';

import '../../assistance/model/assistant.dart';
import '../../assistance/presentation/ai_box.dart';
import '../../core/api_client.dart';
import '../../core/formatters.dart';
import '../../core/theme.dart';
import '../../core/widgets/common.dart';
import '../model/project.dart';
import 'proposal_sent_screen.dart';

/// M07 · Send a proposal with price, deadline and message (US19) and review it with the AI coach
/// before sending (US41). The coach only suggests; the student decides what to change.
class ProposalFormScreen extends StatefulWidget {
  const ProposalFormScreen({super.key, required this.project});

  final Project project;

  @override
  State<ProposalFormScreen> createState() => _ProposalFormScreenState();
}

class _ProposalFormScreenState extends State<ProposalFormScreen> {
  final _form = GlobalKey<FormState>();
  late final _price = TextEditingController(text: widget.project.budget.toStringAsFixed(2));
  late final _days = TextEditingController(text: '${daysUntil(widget.project.deadline).clamp(1, 180)}');
  final _message = TextEditingController();
  bool _sending = false;
  bool _reviewing = false;
  String? _error;
  ProposalReview? _review;
  String? _reviewError;

  @override
  void initState() {
    super.initState();
    _price.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _price.dispose();
    _days.dispose();
    _message.dispose();
    super.dispose();
  }

  Future<void> _reviewWithAi() async {
    if (!_form.currentState!.validate()) return;
    setState(() {
      _reviewing = true;
      _reviewError = null;
    });
    try {
      final review = await context.services.assistant.reviewProposal(widget.project.id,
          price: double.parse(_price.text.trim().replaceAll(',', '.')),
          deliveryDays: int.parse(_days.text.trim()),
          message: _message.text.trim());
      if (mounted) setState(() => _review = review);
    } on ApiException catch (error) {
      if (mounted) setState(() => _reviewError = errorMessage(context, error));
    } finally {
      if (mounted) setState(() => _reviewing = false);
    }
  }

  Future<void> _send() async {
    if (!_form.currentState!.validate()) return;
    setState(() {
      _sending = true;
      _error = null;
    });
    final price = double.parse(_price.text.trim().replaceAll(',', '.'));
    final days = int.parse(_days.text.trim());
    try {
      await context.services.projects
          .sendProposal(widget.project.id, price: price, deliveryDays: days, message: _message.text.trim());
      if (!mounted) return;
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (_) => ProposalSentScreen(project: widget.project, price: price, deliveryDays: days),
      ));
    } on ApiException catch (error) {
      // 422: incomplete profile (US13), 409: duplicated proposal or closed project (US19).
      if (mounted) setState(() => _error = errorMessage(context, error));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final project = widget.project;
    final language = context.languageCode;
    final client = project.clientName.split(' ').first;
    final price = double.tryParse(_price.text.trim().replaceAll(',', '.'));
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.close), tooltip: l10n.close, onPressed: () => Navigator.pop(context)),
        title: Text(l10n.sendProposal),
        shape: const Border(bottom: BorderSide(color: ChambitaColors.line)),
      ),
      body: SafeArea(
        child: Form(
          key: _form,
          child: ListView(padding: const EdgeInsets.fromLTRB(20, 14, 20, 20), children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(color: ChambitaColors.page, borderRadius: BorderRadius.circular(12)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(project.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text('${project.clientName} · ${l10n.budget} ${formatMoney(project.budget, language)}',
                    style: const TextStyle(fontSize: 13, color: ChambitaColors.muted)),
              ]),
            ),
            const SizedBox(height: 14),
            if (_error != null) ...[NoticeBox(text: _error!, icon: Icons.error_outline, tone: NoticeTone.red), const SizedBox(height: 14)],
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: TextFormField(
                  controller: _price,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(labelText: l10n.yourPrice),
                  validator: (value) {
                    final amount = double.tryParse((value ?? '').trim().replaceAll(',', '.'));
                    return amount == null || amount < 1 || amount > 99999.99 ? l10n.validationPrice : null;
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  controller: _days,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: l10n.deadlineDays),
                  validator: (value) {
                    final days = int.tryParse((value ?? '').trim());
                    return days == null || days < 1 || days > 180 ? l10n.validationDays : null;
                  },
                ),
              ),
            ]),
            const SizedBox(height: 14),
            TextFormField(
              controller: _message,
              maxLines: 6,
              maxLength: 600,
              decoration: InputDecoration(labelText: l10n.messageFor(client), alignLabelWithHint: true),
              validator: (value) => (value ?? '').trim().isEmpty ? l10n.validationRequired : null,
            ),
            const SizedBox(height: 8),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.check, color: ChambitaColors.green, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(l10n.proposalPayoutNotice(formatMoney(price, language)),
                    style: const TextStyle(fontSize: 13, color: ChambitaColors.softText)),
              ),
            ]),
            const SizedBox(height: 16),
            if (_reviewError != null) ...[NoticeBox(text: _reviewError!, icon: Icons.info_outline), const SizedBox(height: 12)],
            if (_review != null) ...[
              AiBox(title: l10n.coachTitle, label: l10n.aiSuggested, children: [
                AiBullet(
                  text: switch (_review!.priceAssessment) {
                    'BELOW_RANGE' => l10n.priceBelowRange,
                    'ABOVE_RANGE' => l10n.priceAboveRange,
                    _ => l10n.priceWithinRange,
                  },
                  icon: Icons.sell_outlined,
                ),
                AiBullet(
                  text: _review!.coversDeliverables ? l10n.coversDeliverables : l10n.missingDeliverables,
                  icon: _review!.coversDeliverables ? Icons.check_circle_outline : Icons.report_gmailerrorred_outlined,
                ),
                for (final suggestion in _review!.suggestions) AiBullet(text: suggestion),
              ]),
              const SizedBox(height: 12),
            ],
            OutlinedButton.icon(
              onPressed: _reviewing || _sending ? null : _reviewWithAi,
              icon: const Icon(Icons.auto_awesome_outlined),
              label: Text(_reviewing ? l10n.reviewingWithAi : l10n.reviewWithAi),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _sending ? null : _send,
              icon: const Icon(Icons.send_outlined),
              label: Text(_sending ? l10n.wait : l10n.sendProposal),
            ),
          ]),
        ),
      ),
    );
  }
}
