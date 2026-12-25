import 'package:timezone/timezone.dart' as tz;

/// iOS ignores the date of a repeating notification, so "skip today" needs one
/// notification per day. iOS keeps at most 64 per app; 4 daily slots use 56.
const iosReminderDays = 14;

/// The next [iosReminderDays] occurrences of [hour], without today when
/// [skipToday] is set or the time is (nearly) past.
List<tz.TZDateTime> iosReminderDates(
  tz.TZDateTime now,
  int hour, {
  required bool skipToday,
}) {
  tz.TZDateTime at(int offset) => tz.TZDateTime(
      now.location, now.year, now.month, now.day + offset, hour);
  final isPast = at(0).isBefore(now.add(const Duration(minutes: 1)));
  final first = isPast || skipToday ? 1 : 0;
  return [for (var i = 0; i < iosReminderDays; i++) at(first + i)];
}
