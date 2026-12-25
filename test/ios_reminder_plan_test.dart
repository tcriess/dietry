import 'package:dietry/services/ios_reminder_plan.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

void main() {
  late tz.Location berlin;

  setUpAll(() {
    tzdata.initializeTimeZones();
    berlin = tz.getLocation('Europe/Berlin');
  });

  test('starts today while the time is still ahead', () {
    final now = tz.TZDateTime(berlin, 2026, 12, 25, 12, 30);
    final dates = iosReminderDates(now, 15, skipToday: false);
    expect(dates, hasLength(iosReminderDays));
    expect(dates.first, tz.TZDateTime(berlin, 2026, 12, 25, 15));
    expect(dates.last, tz.TZDateTime(berlin, 2027, 1, 7, 15));
  });

  test('skipToday starts tomorrow', () {
    final now = tz.TZDateTime(berlin, 2026, 12, 25, 12, 30);
    final dates = iosReminderDates(now, 15, skipToday: true);
    expect(dates, hasLength(iosReminderDays));
    expect(dates.first, tz.TZDateTime(berlin, 2026, 12, 26, 15));
  });

  test('a time that is past starts tomorrow', () {
    final now = tz.TZDateTime(berlin, 2026, 12, 25, 15, 0, 1);
    final dates = iosReminderDates(now, 15, skipToday: false);
    expect(dates.first, tz.TZDateTime(berlin, 2026, 12, 26, 15));
  });

  test('keeps the local hour across a clock change', () {
    final now = tz.TZDateTime(berlin, 2026, 10, 20, 9);
    final dates = iosReminderDates(now, 12, skipToday: false);
    expect(dates.map((d) => d.hour).toSet(), {12});
  });

  test('all reminders together stay within the iOS limit', () {
    expect(iosReminderDays * 4, lessThanOrEqualTo(64));
  });
}
