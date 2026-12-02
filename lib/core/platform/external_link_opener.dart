import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/environment.dart';

/// Opens a page in the browser; returns false when nothing could open it.
final externalLinkOpenerProvider = Provider<Future<bool> Function(Uri)>(
  (ref) =>
      (uri) => launchUrl(uri, mode: LaunchMode.externalApplication),
);

/// Public legal links shown on the login screen and in Cài đặt.
final legalLinksProvider = Provider<({String privacy, String terms})>(
  (ref) => (privacy: Environment.privacyPolicyUrl, terms: Environment.termsUrl),
);

/// Parses an external web URL; rejects empty, relative or non-HTTP(S) values.
Uri? parseExternalWebUri(String raw) {
  final uri = Uri.tryParse(raw.trim());
  if (uri == null ||
      (uri.scheme != 'https' && uri.scheme != 'http') ||
      uri.host.isEmpty) {
    return null;
  }
  return uri;
}

/// Safely opens an external web URL; catches platform failures and returns
/// false so callers can show a user-facing message.
Future<bool> openExternalWebLink(
  Future<bool> Function(Uri) opener,
  String rawUrl,
) async {
  final uri = parseExternalWebUri(rawUrl);
  if (uri == null) return false;
  try {
    return await opener(uri);
  } on Object {
    return false;
  }
}
