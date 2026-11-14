class Certificate {
  const Certificate({
    required this.id,
    required this.projectTitle,
    required this.category,
    required this.score,
    required this.issuedAt,
    required this.status,
    required this.verificationUrl,
  });

  factory Certificate.fromJson(Map<String, dynamic> json) => Certificate(
        id: json['id'] as String,
        projectTitle: json['projectTitle'] as String,
        category: json['category'] as String,
        score: json['score'] as int,
        issuedAt: json['issuedAt'] as String,
        status: json['status'] as String,
        verificationUrl: json['verificationUrl'] as String,
      );

  final String id;
  final String projectTitle;
  final String category;
  final int score;
  final String issuedAt;
  final String status;
  final String verificationUrl;

  bool get isIssued => status == 'ISSUED';
}
