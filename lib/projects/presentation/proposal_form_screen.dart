import 'package:flutter/material.dart';

import '../../core/api_client.dart';
import '../../core/formatters.dart';
import '../../core/theme.dart';
import '../../core/widgets/common.dart';
import '../model/project.dart';
import 'proposal_sent_screen.dart';

/// M07 · Send a proposal with price, deadline and message (US19). The AI coach arrives in Sprint 2.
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
  String? _error;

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
            const SizedBox(height: 24),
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
