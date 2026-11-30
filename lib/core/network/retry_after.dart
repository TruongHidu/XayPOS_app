import 'package:dio/dio.dart';

/// How long the server asked the client to wait before retrying, read from
/// the `Retry-After` header: either delta-seconds or an HTTP-date, measured
/// against the response `Date` (device clock when absent).
///
/// Returns null when the header is missing or unreadable, so each caller
/// picks its own fallback. The value is not clamped and may be zero or
/// negative.
Duration? retryAfterDelay(Response<dynamic>? response) {
  final header = response?.headers.value('retry-after')?.trim();
  if (header == null || header.isEmpty) return null;
  final seconds = int.tryParse(header);
  if (seconds != null) return Duration(seconds: seconds);
  final deadline = _httpDate(header);
  if (deadline == null) return null;
  final serverNow =
      _httpDate(response?.headers.value('date')) ?? DateTime.now();
  return deadline.difference(serverNow);
}

DateTime? _httpDate(String? header) {
  if (header == null) return null;
  final parsed = DateTime.tryParse(header);
  if (parsed != null) return parsed;
  final match = RegExp(
    r'^\w{3}, (\d{2}) (\w{3}) (\d{4}) (\d{2}):(\d{2}):(\d{2}) GMT$',
  ).firstMatch(header);
  if (match == null) return null;
  final month =
      const [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ].indexOf(match[2]!) +
      1;
  if (month == 0) return null;
  return DateTime.utc(
    int.parse(match[3]!),
    month,
    int.parse(match[1]!),
    int.parse(match[4]!),
    int.parse(match[5]!),
    int.parse(match[6]!),
  );
}
