import '../../core/api_client.dart';
import '../model/assistant.dart';

/// Assistance bounded context (Chambita IA): it only suggests; the student decides.
class AssistantService {
  AssistantService(this._api);

  final ApiClient _api;

  Future<ProposalReview> reviewProposal(String projectId,
      {required double price, required int deliveryDays, required String message}) async {
    final json = await _api.post('/assistant/proposal-reviews',
        {'projectId': projectId, 'price': price, 'deliveryDays': deliveryDays, 'message': message});
    return ProposalReview.fromJson(json as Map<String, dynamic>);
  }

  /// Null while there are no recommendations yet (404).
  Future<ProposalFeedback?> feedback(String proposalId) async {
    try {
      final json = await _api.get('/assistant/proposals/$proposalId/feedback');
      return ProposalFeedback.fromJson(json as Map<String, dynamic>);
    } on ApiException catch (error) {
      if (error.status == 404) return null;
      rethrow;
    }
  }
}
