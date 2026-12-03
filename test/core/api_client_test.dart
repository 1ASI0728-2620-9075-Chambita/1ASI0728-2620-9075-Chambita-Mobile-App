import 'dart:convert';

import 'package:chambita_mobile/core/api_client.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  late List<http.BaseRequest> requests;
  var unauthorized = 0;

  ApiClient client(http.Response Function(http.Request) answer, {String? token = 'jwt'}) => ApiClient(
        baseUrl: 'http://api.test/api/v1',
        token: () => token,
        language: () => 'es-419',
        onUnauthorized: () => unauthorized++,
        httpClient: MockClient((request) async {
          requests.add(request);
          return answer(request);
        }),
      );

  setUp(() {
    requests = [];
    unauthorized = 0;
  });

  test('sends the bearer token, the language and JSON', () async {
    final api = client((_) => http.Response('{"ok":true}', 200));
    final result = await api.post('/projects/p1/proposals', {'price': 450});
    final request = requests.single as http.Request;
    expect(request.headers['Authorization'], 'Bearer jwt');
    expect(request.headers['Accept-Language'], 'es-419');
    expect(jsonDecode(request.body), {'price': 450});
    expect(result, {'ok': true});
  });

  test('builds the query without empty filters', () async {
    final api = client((_) => http.Response('[]', 200), token: null);
    await api.get('/projects', query: {'status': 'OPEN', 'q': '', 'category': null, 'minBudget': '200.00'});
    expect(requests.single.url.queryParameters, {'status': 'OPEN', 'minBudget': '200.00'});
    expect(requests.single.headers.containsKey('Authorization'), isFalse);
  });

  test('turns problem details into ApiException with the translated message', () async {
    final api = client((_) => http.Response(
        jsonEncode({'status': 409, 'detail': 'Ya enviaste una propuesta a este proyecto.', 'fields': {'price': 'invalid'}}), 409));
    await expectLater(
      api.post('/projects/p1/proposals', {}),
      throwsA(isA<ApiException>()
          .having((error) => error.status, 'status', 409)
          .having((error) => error.message, 'message', 'Ya enviaste una propuesta a este proyecto.')
          .having((error) => error.fields['price'], 'field', 'invalid')),
    );
  });

  test('reports an expired session but not a failed sign-in', () async {
    final api = client((_) => http.Response('{}', 401));
    await expectLater(api.get('/engagements'), throwsA(isA<ApiException>()));
    await expectLater(api.post('/authentication/sign-in', {}), throwsA(isA<ApiException>()));
    expect(unauthorized, 1);
  });

  test('marks unreachable servers as network errors', () async {
    final api = ApiClient(
      baseUrl: 'http://api.test/api/v1',
      token: () => null,
      language: () => 'en-US',
      httpClient: MockClient((_) => throw const SocketLikeException()),
    );
    await expectLater(api.get('/projects'), throwsA(isA<ApiException>().having((error) => error.isNetworkError, 'network', isTrue)));
  });
}

class SocketLikeException implements Exception {
  const SocketLikeException();
}
