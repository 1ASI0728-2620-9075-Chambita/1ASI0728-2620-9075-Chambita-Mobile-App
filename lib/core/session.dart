import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../iam/model/authenticated_user.dart';

/// Key-value storage of the session; secure storage on devices, memory in tests.
abstract class KeyValueStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

class SecureKeyValueStore implements KeyValueStore {
  const SecureKeyValueStore([this._storage = const FlutterSecureStorage()]);

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) => _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}

class MemoryKeyValueStore implements KeyValueStore {
  final Map<String, String> values = {};

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async => values[key] = value;

  @override
  Future<void> delete(String key) async => values.remove(key);
}

/// Signed-in student; the token is kept in secure storage (US11).
class SessionController extends ChangeNotifier {
  SessionController(this._store);

  static const _key = 'chambita.session';
  final KeyValueStore _store;
  AuthenticatedUser? _user;

  AuthenticatedUser? get user => _user;
  String? get token => _user?.token;
  bool get isSignedIn => _user != null;

  Future<void> restore() async {
    try {
      final saved = await _store.read(_key);
      if (saved != null) _user = AuthenticatedUser.fromJson(jsonDecode(saved) as Map<String, dynamic>);
    } catch (_) {
      _user = null;
    }
    notifyListeners();
  }

  Future<void> save(AuthenticatedUser user) async {
    _user = user;
    notifyListeners();
    await _store.write(_key, jsonEncode(user.toJson()));
  }

  Future<void> clear() async {
    _user = null;
    notifyListeners();
    await _store.delete(_key);
  }
}

/// Language of the app (es_419 by default, en_US on demand), kept between sessions.
class LanguageController extends ChangeNotifier {
  LanguageController(this._store);

  static const _key = 'chambita.language';
  final KeyValueStore _store;
  Locale _locale = const Locale('es');

  Locale get locale => _locale;

  /// BCP 47 tag sent to the API as Accept-Language.
  String get languageTag => _locale.languageCode == 'en' ? 'en-US' : 'es-419';

  Future<void> restore(Locale deviceLocale) async {
    final saved = await _store.read(_key);
    final code = saved ?? deviceLocale.languageCode;
    _locale = Locale(code == 'en' ? 'en' : 'es');
    notifyListeners();
  }

  Future<void> change(String languageCode) async {
    _locale = Locale(languageCode == 'en' ? 'en' : 'es');
    notifyListeners();
    await _store.write(_key, _locale.languageCode);
  }
}
