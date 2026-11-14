import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

/// Error answered by the API (RFC 9457 problem detail, already translated).
class ApiException implements Exception {
  ApiException(this.status, this.message, {this.fields = const {}});

  /// 0 when the API could not be reached.
  final int status;
  final String? message;
  final Map<String, String> fields;

  bool get isNetworkError => status == 0;

  @override
  String toString() => 'ApiException($status, $message)';
}

/// HTTP client of the RESTful API: JSON, bearer token and Accept-Language on every call.
class ApiClient {
  ApiClient({
    required this.baseUrl,
    required this.token,
    required this.language,
    http.Client? httpClient,
    this.onUnauthorized,
  }) : _http = httpClient ?? http.Client();

  final String baseUrl;
  final String? Function() token;
  final String Function() language;
  final void Function()? onUnauthorized;
  final http.Client _http;

  Future<dynamic> get(String path, {Map<String, String?>? query}) => _send('GET', path, query: query);

  Future<dynamic> post(String path, [Object? body]) => _send('POST', path, body: body);

  Future<dynamic> put(String path, Object body) => _send('PUT', path, body: body);

  Future<dynamic> delete(String path) => _send('DELETE', path);

  /// Multipart upload to POST /files; returns the public URL of the stored file.
  Future<String> upload(String folder, String fileName, Uint8List bytes) async {
    final request = http.MultipartRequest('POST', _uri('/files', {'folder': folder}))
      ..headers.addAll(_headers(json: false))
      ..files.add(http.MultipartFile.fromBytes('file', bytes, filename: fileName));
    final response = await _guard(() async => http.Response.fromStream(await _http.send(request)));
    return (_decode(response, isAuthCall: false) as Map<String, dynamic>)['url'] as String;
  }

  Future<dynamic> _send(String method, String path, {Object? body, Map<String, String?>? query}) async {
    final request = http.Request(method, _uri(path, query))..headers.addAll(_headers());
    if (body != null) request.body = jsonEncode(body);
    final response = await _guard(() async => http.Response.fromStream(await _http.send(request)));
    return _decode(response, isAuthCall: path.startsWith('/authentication'));
  }

  Uri _uri(String path, Map<String, String?>? query) {
    final parameters = <String, String>{
      for (final entry in (query ?? const {}).entries)
        if (entry.value != null && entry.value!.isNotEmpty) entry.key: entry.value!,
    };
    return Uri.parse('$baseUrl$path').replace(queryParameters: parameters.isEmpty ? null : parameters);
  }

  Map<String, String> _headers({bool json = true}) {
    final currentToken = token();
    return {
      if (json) 'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Accept-Language': language(),
      if (currentToken != null) 'Authorization': 'Bearer $currentToken',
    };
  }

  Future<http.Response> _guard(Future<http.Response> Function() call) async {
    try {
      return await call();
    } on ApiException {
      rethrow;
    } catch (_) {
      throw ApiException(0, null);
    }
  }

  dynamic _decode(http.Response response, {required bool isAuthCall}) {
    final text = utf8.decode(response.bodyBytes);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return text.isEmpty ? null : jsonDecode(text);
    }
    if (response.statusCode == 401 && !isAuthCall) onUnauthorized?.call();
    String? detail;
    var fields = <String, String>{};
    try {
      final problem = jsonDecode(text) as Map<String, dynamic>;
      detail = problem['detail'] as String?;
      fields = (problem['fields'] as Map<String, dynamic>? ?? const {}).map((key, value) => MapEntry(key, '$value'));
    } catch (_) {
      detail = null;
    }
    throw ApiException(response.statusCode, detail, fields: fields);
  }
}
