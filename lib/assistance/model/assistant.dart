/// Suggestions of the coach before sending a proposal (US41). They are not stored.
class ProposalReview {
  const ProposalReview({required this.suggestions, required this.priceAssessment, required this.coversDeliverables});

  factory ProposalReview.fromJson(Map<String, dynamic> json) => ProposalReview(
        suggestions: [for (final item in json['suggestions'] as List? ?? const []) item as String],
        priceAssessment: json['priceAssessment'] as String? ?? 'WITHIN_RANGE',
        coversDeliverables: json['coversDeliverables'] as bool? ?? false,
      );

  final List<String> suggestions;

  /// BELOW_RANGE, WITHIN_RANGE or ABOVE_RANGE compared with the budget of the project.
  final String priceAssessment;
  final bool coversDeliverables;
}

/// Recommendations when a proposal was not chosen (US42).
class ProposalFeedback {
  const ProposalFeedback({required this.projectTitle, required this.recommendations});

  factory ProposalFeedback.fromJson(Map<String, dynamic> json) => ProposalFeedback(
        projectTitle: json['projectTitle'] as String? ?? '',
        recommendations: [for (final item in json['recommendations'] as List? ?? const []) item as String],
      );

  final String projectTitle;
  final List<String> recommendations;
}
