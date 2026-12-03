import 'package:flutter/material.dart';

import '../../core/api_client.dart';
import '../../core/widgets/common.dart';
import '../../projects/model/project.dart';
import '../../projects/presentation/project_detail_screen.dart';
import '../model/assistant.dart';
import 'ai_box.dart';

/// M13 · Recommendations of the coach when the proposal was not chosen (US42).
class FeedbackSheet extends StatefulWidget {
  const FeedbackSheet({super.key, required this.proposal});

  final StudentProposal proposal;

  static Future<void> show(BuildContext context, StudentProposal proposal) => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (_) => FeedbackSheet(proposal: proposal),
      );

  @override
  State<FeedbackSheet> createState() => _FeedbackSheetState();
}

class _FeedbackSheetState extends State<FeedbackSheet> {
  late Future<ProposalFeedback?> _feedback;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _feedback = context.services.assistant.feedback(widget.proposal.id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: FutureBuilder<ProposalFeedback?>(
          future: _feedback,
          builder: (context, snapshot) {
            final children = <Widget>[
              Text(l10n.notChosenTitle, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(widget.proposal.projectTitle, style: const TextStyle(fontSize: 14)),
              const SizedBox(height: 14),
            ];
            if (snapshot.connectionState != ConnectionState.done) {
              children.add(const Center(child: Padding(padding: EdgeInsets.all(16), child: CircularProgressIndicator())));
            } else if (snapshot.hasError) {
              children.add(NoticeBox(
                  text: snapshot.error is ApiException ? errorMessage(context, snapshot.error! as ApiException) : l10n.assistantUnavailable,
                  icon: Icons.error_outline,
                  tone: NoticeTone.red));
            } else if (snapshot.data == null || snapshot.data!.recommendations.isEmpty) {
              children.add(NoticeBox(text: l10n.feedbackNotReady, icon: Icons.hourglass_empty));
            } else {
              children.add(AiBox(
                title: l10n.coachFeedbackTitle,
                label: l10n.aiSuggested,
                children: [for (final item in snapshot.data!.recommendations) AiBullet(text: item)],
              ));
            }
            children.addAll([
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => ProjectDetailScreen(projectId: widget.proposal.projectId))),
                child: Text(l10n.viewProject),
              ),
            ]);
            return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: children);
          },
        ),
      ),
    );
  }
}
