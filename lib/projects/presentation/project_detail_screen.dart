import 'package:flutter/material.dart';

import '../../core/formatters.dart';
import '../../core/theme.dart';
import '../../core/widgets/common.dart';
import '../model/project.dart';
import 'proposal_form_screen.dart';

/// M06 · Detail of a project before applying.
class ProjectDetailScreen extends StatefulWidget {
  const ProjectDetailScreen({super.key, required this.projectId});

  final String projectId;

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  Future<(Project, StudentProposal?)>? _data;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _data ??= _load();
  }

  Future<(Project, StudentProposal?)> _load() async {
    final services = context.services;
    final results = await Future.wait([
      services.projects.getById(widget.projectId),
      services.projects.myProposals(services.session.user!.id),
    ]);
    final mine = (results[1] as List<StudentProposal>).where((proposal) => proposal.projectId == widget.projectId);
    return (results[0] as Project, mine.isEmpty ? null : mine.first);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.project), shape: const Border(bottom: BorderSide(color: ChambitaColors.line))),
      body: AsyncView(
        future: _data,
        onRetry: () => setState(() => _data = _load()),
        builder: (context, data) {
          final (project, myProposal) = data;
          final language = context.languageCode;
          return Column(children: [
            Expanded(
              child: ListView(padding: const EdgeInsets.fromLTRB(20, 16, 20, 16), children: [
                Align(alignment: Alignment.centerLeft, child: Pill.blue(categoryLabel(l10n, project.category))),
                const SizedBox(height: 12),
                Text(project.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, height: 1.3)),
                const SizedBox(height: 12),
                Row(children: [
                  InitialsAvatar(initials(project.clientName), size: 44, blue: true),
                  const SizedBox(width: 12),
                  Expanded(child: Text(project.clientName, style: const TextStyle(fontWeight: FontWeight.w700))),
                ]),
                const SizedBox(height: 16),
                Row(children: [
                  _Stat(label: l10n.budget, value: formatMoney(project.budget, language)),
                  const SizedBox(width: 8),
                  _Stat(label: l10n.deadline, value: l10n.daysCount(daysUntil(project.deadline))),
                  const SizedBox(width: 8),
                  _Stat(label: l10n.proposals, value: '${project.proposalsCount}'),
                ]),
                const SizedBox(height: 20),
                Text(l10n.description, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text(project.description, style: const TextStyle(fontSize: 15, height: 1.5, color: ChambitaColors.softText)),
                if (project.deliverables.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(l10n.deliverables, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  for (final deliverable in project.deliverables)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text('•  $deliverable', style: const TextStyle(fontSize: 15, color: ChambitaColors.softText)),
                    ),
                ],
                if (project.requiredSkills.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(l10n.requiredSkills, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Wrap(spacing: 8, runSpacing: 8, children: [for (final skill in project.requiredSkills) Pill(skill)]),
                ],
                const SizedBox(height: 20),
                NoticeBox(text: l10n.protectedPaymentNotice(project.clientName.split(' ').first)),
              ]),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              decoration: const BoxDecoration(border: Border(top: BorderSide(color: ChambitaColors.line))),
              child: SafeArea(
                top: false,
                child: myProposal != null
                    ? Row(children: [
                        Expanded(child: Text(l10n.alreadyApplied, style: const TextStyle(fontWeight: FontWeight.w700))),
                        statusPill(l10n, myProposal.status),
                      ])
                    : FilledButton(
                        onPressed: project.isOpen
                            ? () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProposalFormScreen(project: project)))
                            : null,
                        child: Text(project.isOpen ? l10n.apply : l10n.projectClosed),
                      ),
              ),
            ),
          ]);
        },
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Expanded(
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: ChambitaColors.page, borderRadius: BorderRadius.circular(12)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: const TextStyle(fontSize: 12, color: ChambitaColors.muted)),
            const SizedBox(height: 2),
            Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          ]),
        ),
      );
}
