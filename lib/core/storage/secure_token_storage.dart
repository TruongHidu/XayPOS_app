import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../features/auth/domain/entities/auth_tokens.dart';
import 'token_storage.dart';

class SecureTokenStorage implements TokenStorage {
  SecureTokenStorage({FlutterSecureStorage? storage})
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(resetOnError: true),
          );

  static const _tokensKey = 'auth.tokens';

  final FlutterSecureStorage _storage;

  @override
  Future<AuthTokens?> read() async {
    final String? raw;
    try {
      raw = await _storage.read(key: _tokensKey);
    } on PlatformException {
      await _clearSafely();
      return null;
    }
    if (raw == null) {
      return null;
    }
    try {
      final json = jsonDecode(raw) as Map<String, dynamic>;
      return AuthTokens(
        accessToken: json['accessToken'] as String,
        refreshToken: json['refreshToken'] as String,
        expiresAt: DateTime.parse(json['expiresAt'] as String),
      );
    } on FormatException {
      await _clearSafely();
      return null;
    } on TypeError {
      await _clearSafely();
      return null;
    }
  }

  Future<void> _clearSafely() async {
    try {
      await clear();
    } on PlatformException {
      // Ignore secondary keystore deletion failure; returning null sends the
      // user cleanly to Login instead of locking them on a bootstrap error.
    }
  }

  @override
  Future<void> replace(AuthTokens tokens) async {
    await _storage.write(
      key: _tokensKey,
      value: jsonEncode({
        'accessToken': tokens.accessToken,
        'refreshToken': tokens.refreshToken,
        'expiresAt': tokens.expiresAt.toUtc().toIso8601String(),
      }),
    );
  }

  @override
  Future<void> clear() => _storage.delete(key: _tokensKey);
}
