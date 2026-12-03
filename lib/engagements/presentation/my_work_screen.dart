import '../../assistance/presentation/feedback_sheet.dart';
import 'package:flutter/material.dart';

import '../../core/formatters.dart';
import '../../core/theme.dart';
import '../../core/widgets/common.dart';
import '../../projects/model/project.dart';
import '../../projects/presentation/project_detail_screen.dart';
import '../model/engagement.dart';
import 'engagement_screen.dart';

/// M09 · Engagements in progress, proposals waiting and finished work.
class MyWorkScreen extends StatefulWidget {
  const MyWorkScreen({super.key});

  @override
  State<MyWorkScreen> createState() => _MyWorkScreenState();
}

class _MyWorkScreenState extends State<MyWorkScreen> {
  Future<(List<Engagement>, List<StudentProposal>)>? _data;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _data ??= _load();
  }

  Future<(List<Engagement>, List<StudentProposal>)> _load() async {
    final services = context.services;
    final results = await Future.wait([
      services.engagements.getAll(),
      services.projects.myProposals(services.session.user!.id),
    ]);
    return (results[0] as List<Engagement>, results[1] as List<StudentProposal>);
  }

  void _reload() => setState(() => _data = _load());

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: ChambitaColors.page,
      body: SafeArea(
        child: AsyncView(
          future: _data,
          onRetry: _reload,
          builder: (context, data) {
            final (engagements, proposals) = data;
            final active = engagements.where((engagement) => engagement.isInProgress).toList();
            final finished = engagements.where((engagement) => engagement.isFinished).toList();
            final waiting = proposals.where((proposal) => proposal.status == 'PENDING' || proposal.status == 'DECLINED' || proposal.status == 'CLOSED').toList();
            return DefaultTabController(
              length: 3,
              child: Column(children: [
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(l10n.tabMyWork, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
                    TabBar(
                      isScrollable: true,
                      tabAlignment: TabAlignment.start,
                      labelColor: ChambitaColors.primary,
                      indicatorColor: ChambitaColors.primary,
                      unselectedLabelColor: ChambitaColors.muted,
                      labelStyle: const TextStyle(fontWeight: FontWeight.w700),
                      tabs: [
                        Tab(text: l10n.inProgressCount(active.length)),
                        Tab(text: l10n.proposalsTabCount(waiting.length)),
                        Tab(text: l10n.finishedCount(finished.length)),
                      ],
                    ),
                  ]),
                ),
                Expanded(
                  child: TabBarView(children: [
                    _List(
                      onRefresh: _reload,
                      empty: l10n.noActiveWork,
                      children: [for (final engagement in active) _EngagementCard(engagement: engagement, onReturn: _reload)],
                    ),
                    _List(
                      onRefresh: _reload,
                      empty: l10n.noProposals,
                      children: [for (final proposal in waiting) _ProposalTile(proposal: proposal)],
                    ),
                    _List(
                      onRefresh: _reload,
                      empty: l10n.noFinishedWork,
                      children: [for (final engagement in finished) _EngagementCard(engagement: engagement, onReturn: _reload)],
                    ),
                  ]),
                ),
              ]),
            );
          },
        ),
      ),
    );
  }
}

class _List extends StatelessWidget {
  const _List({required this.children, required this.empty, required this.onRefresh});

  final List<Widget> children;
  final String empty;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) => RefreshIndicator(
        onRefresh: () async => onRefresh(),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: children.isEmpty
              ? [Padding(padding: const EdgeInsets.only(top: 48), child: Text(empty, textAlign: TextAlign.center, style: const TextStyle(color: ChambitaColors.muted)))]
              : [for (final child in children) Padding(padding: const EdgeInsets.only(bottom: 12), child: child)],
        ),
      );
}

class _EngagementCard extends StatelessWidget {
  const _EngagementCard({required this.engagement, required this.onReturn});

  final Engagement engagement;
  final VoidCallback onReturn;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final language = context.languageCode;
    final days = daysUntil(engagement.deadline);
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: ChambitaColors.line)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () async {
          await Navigator.of(context).push(MaterialPageRoute(builder: (_) => EngagementScreen(engagementId: engagement.id)));
          onReturn();
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(categoryLabel(l10n, engagement.category), style: const TextStyle(fontSize: 13, color: ChambitaColors.muted))),
              statusPill(l10n, engagement.status),
            ]),
            const SizedBox(height: 6),
            Text(engagement.projectTitle, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(
              switch (engagement.status) {
                'PENDING_PAYMENT' => l10n.waitingClientPayment,
                'ACTIVE' => l10n.paymentHeldAmount(formatMoney(engagement.agreedPrice, language)),
                'IN_REVIEW' => l10n.waitingClientReview,
                'COMPLETED' => l10n.paymentReleasedAmount(formatMoney(engagement.agreedPrice, language)),
                _ => l10n.engagementCancelled,
              },
              style: const TextStyle(fontSize: 14, color: ChambitaColors.softText),
            ),
            if (engagement.status == 'ACTIVE') ...[
              const SizedBox(height: 6),
              Text(days >= 0 ? l10n.deliverInDays(days) : l10n.deadlinePassed,
                  style: TextStyle(fontSize: 13, color: days >= 0 ? ChambitaColors.muted : ChambitaColors.red)),
            ],
          ]),
        ),
      ),
    );
  }
}

class _ProposalTile extends StatelessWidget {
  const _ProposalTile({required this.proposal});

  final StudentProposal proposal;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: ChambitaColors.line)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        title: Text(proposal.projectTitle, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text('${formatMoney(proposal.price, context.languageCode)} · ${l10n.daysCount(proposal.deliveryDays)}'),
        trailing: statusPill(l10n, proposal.status),
        // DECLINED or CLOSED: the coach explains how to improve (M13, US42).
        onTap: () => proposal.status == 'PENDING'
            ? Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProjectDetailScreen(projectId: proposal.projectId)))
            : FeedbackSheet.show(context, proposal),
      ),
    );
  }
}
