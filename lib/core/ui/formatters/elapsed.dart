import '../../l10n/app_l10n.dart';

/// How long something has been going on, in the words staff use at a glance:
/// "Vừa vào", "45 phút", "1 giờ 5 phút", "2 ngày 3 giờ".
String formatElapsed(Duration elapsed, [AppLocalizations? l10n]) {
  final t = l10n ?? currentL10n;
  final minutes = elapsed.inMinutes;
  if (minutes < 1) return t.elapsedJustNow;
  if (minutes < 60) return t.elapsedMinutes(minutes);
  final hours = minutes ~/ 60;
  if (hours < 24) {
    final rest = minutes % 60;
    return rest == 0
        ? t.elapsedHours(hours)
        : t.elapsedHoursMinutes(hours, rest);
  }
  final days = hours ~/ 24;
  final rest = hours % 24;
  return rest == 0 ? t.elapsedDays(days) : t.elapsedDaysHours(days, rest);
}
