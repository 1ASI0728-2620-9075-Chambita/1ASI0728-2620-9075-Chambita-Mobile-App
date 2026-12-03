const serviceCategories = ['GRAPHIC_DESIGN', 'SOFTWARE_DEVELOPMENT', 'DIGITAL_MARKETING', 'COPYWRITING'];

class Project {
  const Project({
    required this.id,
    required this.clientName,
    required this.title,
    required this.description,
    required this.category,
    required this.budget,
    required this.deadline,
    required this.status,
    required this.createdAt,
    this.requiredSkills = const [],
    this.deliverables = const [],
    this.proposalsCount = 0,
  });

  factory Project.fromJson(Map<String, dynamic> json) => Project(
        id: json['id'] as String,
        clientName: json['clientName'] as String? ?? '',
        title: json['title'] as String,
        description: json['description'] as String,
        category: json['category'] as String,
        requiredSkills: List<String>.from(json['requiredSkills'] as List? ?? const []),
        deliverables: List<String>.from(json['deliverables'] as List? ?? const []),
        budget: (json['budget'] as num).toDouble(),
        deadline: json['deadline'] as String,
        status: json['status'] as String,
        proposalsCount: json['proposalsCount'] as int? ?? 0,
        createdAt: json['createdAt'] as String,
      );

  final String id;
  final String clientName;
  final String title;
  final String description;
  final String category;
  final List<String> requiredSkills;
  final List<String> deliverables;
  final double budget;
  final String deadline;
  final String status;
  final int proposalsCount;
  final String createdAt;

  bool get isOpen => status == 'OPEN';

  /// Published in the last 48 hours.
  bool isNew({DateTime? now}) =>
      (now ?? DateTime.now()).difference(DateTime.parse(createdAt)).inHours < 48;
}

/// Proposal as seen by the student who sent it (GET /students/{id}/proposals).
class StudentProposal {
  const StudentProposal({
    required this.id,
    required this.projectId,
    required this.projectTitle,
    required this.projectStatus,
    required this.category,
    required this.price,
    required this.deliveryDays,
    required this.status,
  });

  factory StudentProposal.fromJson(Map<String, dynamic> json) => StudentProposal(
        id: json['id'] as String,
        projectId: json['projectId'] as String,
        projectTitle: json['projectTitle'] as String,
        projectStatus: json['projectStatus'] as String,
        category: json['category'] as String,
        price: (json['price'] as num).toDouble(),
        deliveryDays: json['deliveryDays'] as int,
        status: json['status'] as String,
      );

  final String id;
  final String projectId;
  final String projectTitle;
  final String projectStatus;
  final String category;
  final double price;
  final int deliveryDays;
  final String status;
}

/// Filters of the project search (US18).
class ProjectFilters {
  const ProjectFilters({this.query = '', this.category, this.minBudget, this.maxBudget, this.sort = ProjectSort.recent});

  final String query;
  final String? category;
  final double? minBudget;
  final double? maxBudget;
  final ProjectSort sort;

  bool get hasFilters => query.isNotEmpty || category != null || minBudget != null || maxBudget != null;

  ProjectFilters copyWith({
    String? query,
    String? Function()? category,
    double? Function()? minBudget,
    double? Function()? maxBudget,
    ProjectSort? sort,
  }) =>
      ProjectFilters(
        query: query ?? this.query,
        category: category != null ? category() : this.category,
        minBudget: minBudget != null ? minBudget() : this.minBudget,
        maxBudget: maxBudget != null ? maxBudget() : this.maxBudget,
        sort: sort ?? this.sort,
      );
}

enum ProjectSort { recent, budget }

/// Most recent first, or highest budget first (6.2.3).
List<Project> sortProjects(List<Project> projects, ProjectSort sort) {
  final sorted = [...projects];
  switch (sort) {
    case ProjectSort.recent:
      sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    case ProjectSort.budget:
      sorted.sort((a, b) => b.budget.compareTo(a.budget));
  }
  return sorted;
}
