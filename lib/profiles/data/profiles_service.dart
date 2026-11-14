import '../../core/api_client.dart';
import '../model/student_profile.dart';

/// Profiles bounded context: professional profile and portfolio (US13, US14).
class ProfilesService {
  ProfilesService(this._api);

  final ApiClient _api;

  Future<StudentProfile> getStudent(String studentId) async =>
      StudentProfile.fromJson(await _api.get('/students/$studentId') as Map<String, dynamic>);

  /// The profile is created by the StudentVerified event, so it can take a moment to appear.
  Future<StudentProfile> waitForStudent(String studentId, {int attempts = 10}) async {
    for (var attempt = 1; ; attempt++) {
      try {
        return await getStudent(studentId);
      } on ApiException catch (error) {
        if (error.status != 404 || attempt >= attempts) rethrow;
        await Future<void>.delayed(const Duration(milliseconds: 700));
      }
    }
  }

  Future<StudentProfile> updateProfile(
    String studentId, {
    required String career,
    required int cycle,
    String? bio,
    required List<String> skills,
    required List<String> serviceCategories,
  }) async =>
      StudentProfile.fromJson(await _api.put('/students/$studentId/profile', {
        'career': career,
        'cycle': cycle,
        'bio': bio,
        'skills': skills,
        'serviceCategories': serviceCategories,
      }) as Map<String, dynamic>);

  Future<PortfolioItem> addPortfolioItem(String studentId,
          {required String title, String? description, String? externalUrl}) async =>
      PortfolioItem.fromJson(await _api.post('/students/$studentId/portfolio-items', {
        'title': title,
        'description': description,
        'externalUrl': externalUrl,
      }) as Map<String, dynamic>);

  Future<void> deletePortfolioItem(String studentId, String itemId) =>
      _api.delete('/students/$studentId/portfolio-items/$itemId');
}
