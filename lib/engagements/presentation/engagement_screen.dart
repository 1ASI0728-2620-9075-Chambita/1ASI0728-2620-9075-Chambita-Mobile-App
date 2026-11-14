import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/formatters.dart';
import '../../core/theme.dart';
import '../../core/widgets/common.dart';
import '../../projects/model/project.dart';
import '../model/engagement.dart';
import 'delivery_screen.dart';

/// M10 · Engagement seen by the student: status, protected payment and deliveries.
/// Messages and progress reports arrive in Sprint 2.
class EngagementScreen extends StatefulWidget {
  const EngagementScreen({super.key, required this.engagementId});

  final String engagementId;

  @override
  State<EngagementScreen> createState() => _EngagementScreenState();
}

class _EngagementScreenState extends State<EngagementScreen> {
  Future<(Engagement, Payment?, Project?)>? _data;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _data ??= _load();
  }

  Future<(Engagement, Payment?, Project?)> _load() async {
    final services = context.services;
    final engagement = await services.engagements.getById(widget.engagementId);
    final payment = await services.engagements.getPayment(engagement.id);
    Project? project;
    try {
      project = await services.projects.getById(engagement.projectId);
    } catch (_) {
      project = null;
    }
    return (engagement, payment, project);
  }

  void _reload() => setState(() => _data = _load());

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.engagement), shape: const Border(bottom: BorderSide(color: ChambitaColors.line))),
      body: AsyncView(
        future: _data,
        onRetry: _reload,
        builder: (context, data) {
          final (engagement, payment, project) = data;
          final language = context.languageCode;
          final client = project?.clientName ?? '';
          final clientFirstName = client.split(' ').first;
          final days = daysUntil(engagement.deadline);
          return Column(children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async => _reload(),
                child: ListView(padding: const EdgeInsets.all(20), children: [
                  Text(engagement.projectTitle, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, height: 1.3)),
                  const SizedBox(height: 4),
                  Text(
                    [
                      if (client.isNotEmpty) l10n.clientName(client),
                      if (engagement.status == 'ACTIVE') days >= 0 ? l10n.deliverInDays(days) : l10n.deadlinePassed,
                    ].join(' · '),
                    style: const TextStyle(color: ChambitaColors.muted),
                  ),
                  const SizedBox(height: 16),
                  if (engagement.step >= 0) ...[EngagementSteps(step: engagement.step), const SizedBox(height: 16)],
                  switch (engagement.status) {
                    'PENDING_PAYMENT' => NoticeBox(text: l10n.waitingPaymentNotice(clientFirstName), icon: Icons.hourglass_empty, tone: NoticeTone.orange),
                    'CANCELLED' => NoticeBox(text: l10n.engagementCancelled, icon: Icons.block, tone: NoticeTone.red),
                    'IN_REVIEW' => NoticeBox(text: l10n.inReviewNotice(clientFirstName), icon: Icons.schedule),
                    'COMPLETED' => NoticeBox(text: l10n.completedNotice, icon: Icons.verified_outlined, tone: NoticeTone.green),
                    _ => const SizedBox.shrink(),
                  },
                  if (payment != null && (payment.status == 'HELD' || payment.status == 'RELEASED')) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: ChambitaColors.line)),
                      child: Row(children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(color: ChambitaColors.blueSoft, borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.lock_outline, color: ChambitaColors.blueInk),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(
                              payment.status == 'HELD'
                                  ? l10n.amountHeld(formatMoney(payment.studentPayout, language))
                                  : l10n.amountReleased(formatMoney(payment.studentPayout, language)),
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            Text(payment.status == 'HELD' ? l10n.heldHint(clientFirstName) : l10n.releasedHint,
                                style: const TextStyle(fontSize: 13, color: ChambitaColors.muted)),
                          ]),
                        ),
                      ]),
                    ),
                  ],
                  const SizedBox(height: 20),
                  Text(l10n.deliveries, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  if (engagement.deliverables.isEmpty)
                    Text(l10n.noDeliveries, style: const TextStyle(color: ChambitaColors.muted)),
                  for (final deliverable in engagement.deliverables.reversed)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.description_outlined, color: ChambitaColors.primary),
                      title: Text(deliverable.note ?? l10n.delivery, maxLines: 3, overflow: TextOverflow.ellipsis),
                      subtitle: Text(formatDate(deliverable.submittedAt, language)),
                      trailing: deliverable.status == 'APPROVED' ? Pill.green(l10n.approved) : Pill.blue(l10n.statusInReview),
                      onTap: () {
                        final url = deliverable.fileUrl ?? deliverable.linkUrl;
                        if (url != null) launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
                      },
                    ),
                ]),
              ),
            ),
            if (engagement.canDeliver)
              Container(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                decoration: const BoxDecoration(border: Border(top: BorderSide(color: ChambitaColors.line))),
                child: SafeArea(
                  top: false,
                  child: FilledButton(
                    onPressed: () async {
                      final delivered = await Navigator.of(context).push<bool>(
                        MaterialPageRoute(builder: (_) => DeliveryScreen(engagement: engagement, clientFirstName: clientFirstName)),
                      );
                      if (delivered == true) _reload();
                    },
                    child: Text(l10n.deliverWork),
                  ),
                ),
              ),
          ]);
        },
      ),
    );
  }
}
