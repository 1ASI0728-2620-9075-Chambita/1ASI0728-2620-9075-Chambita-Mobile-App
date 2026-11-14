class Deliverable {
  const Deliverable({required this.id, required this.status, required this.submittedAt, this.fileUrl, this.linkUrl, this.note});

  factory Deliverable.fromJson(Map<String, dynamic> json) => Deliverable(
        id: json['id'] as String,
        fileUrl: json['fileUrl'] as String?,
        linkUrl: json['linkUrl'] as String?,
        note: json['note'] as String?,
        status: json['status'] as String,
        submittedAt: json['submittedAt'] as String,
      );

  final String id;
  final String? fileUrl;
  final String? linkUrl;
  final String? note;
  final String status;
  final String submittedAt;
}

class Engagement {
  const Engagement({
    required this.id,
    required this.projectId,
    required this.projectTitle,
    required this.category,
    required this.agreedPrice,
    required this.deliveryDays,
    required this.deadline,
    required this.status,
    required this.createdAt,
    this.deliverables = const [],
  });

  factory Engagement.fromJson(Map<String, dynamic> json) => Engagement(
        id: json['id'] as String,
        projectId: json['projectId'] as String,
        projectTitle: json['projectTitle'] as String,
        category: json['category'] as String,
        agreedPrice: (json['agreedPrice'] as num).toDouble(),
        deliveryDays: json['deliveryDays'] as int,
        deadline: json['deadline'] as String,
        status: json['status'] as String,
        createdAt: json['createdAt'] as String,
        deliverables: (json['deliverables'] as List? ?? const [])
            .map((item) => Deliverable.fromJson(item as Map<String, dynamic>))
            .toList(),
      );

  final String id;
  final String projectId;
  final String projectTitle;
  final String category;
  final double agreedPrice;
  final int deliveryDays;
  final String deadline;
  final String status;
  final String createdAt;
  final List<Deliverable> deliverables;

  bool get isInProgress => const ['PENDING_PAYMENT', 'ACTIVE', 'IN_REVIEW'].contains(status);

  bool get isFinished => status == 'COMPLETED' || status == 'CANCELLED';

  /// Only an active engagement accepts a delivery (US25).
  bool get canDeliver => status == 'ACTIVE';

  /// Step of the progress bar: 0 paid, 1 in progress, 2 in review, 3 completed; -1 before payment.
  int get step => switch (status) {
        'ACTIVE' => 1,
        'IN_REVIEW' => 2,
        'COMPLETED' => 4,
        _ => -1,
      };
}

class Payment {
  const Payment({required this.status, required this.studentPayout});

  factory Payment.fromJson(Map<String, dynamic> json) =>
      Payment(status: json['status'] as String, studentPayout: (json['studentPayout'] as num).toDouble());

  final String status;
  final double studentPayout;
}
