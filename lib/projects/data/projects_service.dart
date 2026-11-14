import '../../core/api_client.dart';
import '../model/project.dart';

/// Projects bounded context: search, detail and proposals (US18, US19).
class ProjectsService {
  ProjectsService(this._api);

  final ApiClient _api;

  Future<List<Project>> search(ProjectFilters filters) async {
    final json = await _api.get('/projects', query: {
      'status': 'OPEN',
      'q': filters.query.trim(),
      'category': filters.category,
      'minBudget': filters.minBudget?.toStringAsFixed(2),
      'maxBudget': filters.maxBudget?.toStringAsFixed(2),
    }) as List;
    final projects = json.map((item) => Project.fromJson(item as Map<String, dynamic>)).toList();
    return sortProjects(projects, filters.sort);
  }

  Future<Project> getById(String projectId) async =>
      Project.fromJson(await _api.get('/projects/$projectId') as Map<String, dynamic>);

  Future<void> sendProposal(String projectId, {required double price, required int deliveryDays, required String message}) =>
      _api.post('/projects/$projectId/proposals', {'price': price, 'deliveryDays': deliveryDays, 'message': message});

  Future<List<StudentProposal>> myProposals(String studentId) async {
    final json = await _api.get('/students/$studentId/proposals') as List;
    return json.map((item) => StudentProposal.fromJson(item as Map<String, dynamic>)).toList();
  }
}
