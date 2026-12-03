import 'dart:typed_data';

import '../../core/api_client.dart';
import '../model/engagement.dart';

/// Engagements and payments bounded contexts as seen by the student (US25).
class EngagementsService {
  EngagementsService(this._api);

  final ApiClient _api;

  Future<List<Engagement>> getAll() async {
    final json = await _api.get('/engagements') as List;
    return json.map((item) => Engagement.fromJson(item as Map<String, dynamic>)).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<Engagement> getById(String engagementId) async =>
      Engagement.fromJson(await _api.get('/engagements/$engagementId') as Map<String, dynamic>);

  Future<Payment?> getPayment(String engagementId) async {
    try {
      return Payment.fromJson(await _api.get('/engagements/$engagementId/payments') as Map<String, dynamic>);
    } on ApiException catch (error) {
      if (error.status == 404) return null;
      rethrow;
    }
  }

  Future<String> uploadFile(String fileName, Uint8List bytes) => _api.upload('deliverables', fileName, bytes);

  Future<void> deliver(String engagementId, {String? fileUrl, String? linkUrl, String? note}) =>
      _api.post('/engagements/$engagementId/deliverables', {'fileUrl': fileUrl, 'linkUrl': linkUrl, 'note': note});
}
