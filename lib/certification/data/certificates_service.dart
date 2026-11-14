import '../../core/api_client.dart';
import '../model/certificate.dart';

/// Certification bounded context: certificates of the signed-in student (US33).
class CertificatesService {
  CertificatesService(this._api);

  final ApiClient _api;

  Future<List<Certificate>> mine(String studentId) async {
    final json = await _api.get('/students/$studentId/certificates') as List;
    return json.map((item) => Certificate.fromJson(item as Map<String, dynamic>)).toList();
  }
}
