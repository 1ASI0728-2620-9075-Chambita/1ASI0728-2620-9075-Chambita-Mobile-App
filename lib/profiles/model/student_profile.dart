class PortfolioItem {
  const PortfolioItem({required this.id, required this.title, this.description, this.imageUrl, this.externalUrl});

  factory PortfolioItem.fromJson(Map<String, dynamic> json) => PortfolioItem(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String?,
        imageUrl: json['imageUrl'] as String?,
        externalUrl: json['externalUrl'] as String?,
      );

  final String id;
  final String title;
  final String? description;
  final String? imageUrl;
  final String? externalUrl;
}

/// GET /students/{id}
class StudentProfile {
  const StudentProfile({
    required this.userId,
    required this.fullName,
    this.university,
    this.career,
    this.cycle,
    this.bio,
    this.skills = const [],
    this.serviceCategories = const [],
    this.ratingAverage,
    this.ratingCount = 0,
    this.newInPlatform = true,
    this.certificateCount = 0,
    this.complete = false,
    this.portfolio = const [],
  });

  factory StudentProfile.fromJson(Map<String, dynamic> json) => StudentProfile(
        userId: json['userId'] as String,
        fullName: json['fullName'] as String,
        university: json['university'] as String?,
        career: json['career'] as String?,
        cycle: json['cycle'] as int?,
        bio: json['bio'] as String?,
        skills: List<String>.from(json['skills'] as List? ?? const []),
        serviceCategories: List<String>.from(json['serviceCategories'] as List? ?? const []),
        ratingAverage: (json['ratingAverage'] as num?)?.toDouble(),
        ratingCount: json['ratingCount'] as int? ?? 0,
        newInPlatform: json['newInPlatform'] as bool? ?? true,
        certificateCount: json['certificateCount'] as int? ?? 0,
        complete: json['complete'] as bool? ?? false,
        portfolio: (json['portfolio'] as List? ?? const [])
            .map((item) => PortfolioItem.fromJson(item as Map<String, dynamic>))
            .toList(),
      );

  final String userId;
  final String fullName;
  final String? university;
  final String? career;
  final int? cycle;
  final String? bio;
  final List<String> skills;
  final List<String> serviceCategories;
  final double? ratingAverage;
  final int ratingCount;
  final bool newInPlatform;
  final int certificateCount;
  final bool complete;
  final List<PortfolioItem> portfolio;
}
