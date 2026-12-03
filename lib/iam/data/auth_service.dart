import '../../core/api_client.dart';
import '../../core/session.dart';
import '../model/authenticated_user.dart';

/// IAM bounded context: student sign-up with institutional email, verification and sign-in (US09, US11).
class AuthService {
  AuthService(this._api, this._session);

  final ApiClient _api;
  final SessionController _session;

  /// Creates the student account; the API sends the verification code to the email.
  Future<void> signUpStudent({required String fullName, required String email, required String password}) =>
      _api.post('/authentication/sign-up', {'fullName': fullName.trim(), 'email': email.trim(), 'password': password, 'role': 'STUDENT'});

  Future<void> sendNewCode(String email) => _api.post('/student-verifications', {'email': email.trim()});

  Future<void> confirmCode(String email, String code) =>
      _api.post('/student-verifications/confirmations', {'email': email.trim(), 'code': code});

  Future<AuthenticatedUser> signIn(String email, String password) async {
    final user = AuthenticatedUser.fromJson(
        await _api.post('/authentication/sign-in', {'email': email.trim(), 'password': password}) as Map<String, dynamic>);
    await _session.save(user);
    return user;
  }

  Future<void> signOut() => _session.clear();
}
