import 'dart:async';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:timezone/timezone.dart' as tz;
import 'ios_reminder_plan.dart';
import 'tz_helper.dart';
import 'reminder_strings.dart';
import '../main_web_imports_web.dart'
    if (dart.library.io) '../main_web_imports.dart' as html;

/// Verwaltet Wasser-Erinnerungen auf allen Plattformen.
///
/// Ein Toggle steuert alles – je nach Plattform unterschiedlich:
///   Android/iOS:    flutter_local_notifications (System-Notifications)
///   Web:            Browser Notification API
///   Desktop/Sonstige: In-App-Banner (onInAppReminder-Callback)
///
/// Erinnerungszeiten: 12:00, 16:00, 20:00 Uhr.
class WaterReminderService {
  WaterReminderService._();

  static const _enabledKey = 'water_reminder_enabled';
  static const _channelId = 'water_reminder';
  static const _channelName = 'Wasser-Erinnerungen';
  static const _channelDesc =
      'Erinnerungen zum regelmäßigen Trinken von Wasser';

  static const _ids = [201, 202, 203];
  static const _reminderHours = [12, 16, 20];

  /// iOS: one notification per slot and day.
  static int _iosId(int slot, int day) => 1000 + slot * 100 + day;

  static final _plugin = FlutterLocalNotificationsPlugin();
  static final _storage = const FlutterSecureStorage();

  static bool _initialized = false;
  static Timer? _timer;

  /// Runs schedule changes one after another; the last one wins.
  static Future<void> _queue = Future.value();

  /// Callback für In-App-Banner (Desktop, solange App offen).
  /// Wird von DietryHome registriert.
  static void Function(String title, String body)? onInAppReminder;

  /// Liefert (aktuellerIntake, waterGoal) für den heutigen Tag.
  /// Wird von DietryHome gesetzt, damit der Service prüfen kann ob eine
  /// Benachrichtigung sinnvoll ist, ohne direkt auf den DataStore zuzugreifen.
  static (int intake, int goal) Function()? getWaterStatus;

  /// True wenn heute ein Cheat-Day oder abgeschlossen ist. Dann werden keine
  /// Trink-Erinnerungen ausgelöst. Von DietryHome gesetzt.
  static bool Function()? getIsQuietDay;

  // Fenster für die Hochrechnung: erstes bis letztes Reminder-Fenster
  static const _windowStartHour = 12;
  static const _windowEndHour = 20;

  // ── Plattform-Erkennung ───────────────────────────────────────────────────

  static bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static bool get _isIOS =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  /// Geplante System-Notifications; sonst Timer bei offener App.
  static bool get _usesSystemNotifications => _isAndroid || _isIOS;

  // ── Initialisierung ────────────────────────────────────────────────────────

  static Future<void> initialize() async {

    if (_usesSystemNotifications) {
      await ensureLocalTimezone();
      const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
      // Permission is asked for when the user turns reminders on.
      const iosInit = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );
      const initSettings =
          InitializationSettings(android: androidInit, iOS: iosInit);
      await _plugin.initialize(
        settings: initSettings,
        onDidReceiveNotificationResponse: (NotificationResponse response) {},
      );
    }

    _initialized = true;

    if (await isEnabled()) {
      _scheduleNextTimer();
      if (_usesSystemNotifications) await _scheduleSystemNotifications();
    }
  }

  // ── Öffentliche API ────────────────────────────────────────────────────────

  static Future<bool> isEnabled() async {
    return await _storage.read(key: _enabledKey) == 'true';
  }

  /// Aktiviert oder deaktiviert Erinnerungen.
  /// Gibt true zurück wenn erfolgreich aktiviert (Berechtigung erteilt).
  static Future<bool> setEnabled(bool enabled) async {

    if (enabled) {
      final granted = await _requestPermission();
      if (!granted) return false;
    }

    await _storage.write(key: _enabledKey, value: enabled.toString());

    if (enabled) {
      _scheduleNextTimer();
      if (_usesSystemNotifications) await _scheduleSystemNotifications();
    } else {
      _stopTimer();
      if (_usesSystemNotifications) await _cancelSystemNotifications();
    }
    return enabled;
  }

  /// Re-evaluates today's system notifications based on current intake
  /// and pushes them to tomorrow if today's slots are no longer useful
  /// (goal already reached, or projected ≥ 50 % of goal).
  ///
  /// Web/Desktop check intake per-fire via [_shouldNotify], so this is a no-op
  /// there.
  static Future<void> refreshSchedule() async {
    if (!_initialized || !_usesSystemNotifications) return;
    if (!await isEnabled()) return;
    await _scheduleSystemNotifications();
  }

  // ── Berechtigungen ────────────────────────────────────────────────────────

  static Future<bool> _requestPermission() async {
    if (kIsWeb) {
      return await html.requestBrowserNotificationPermission();
    }
    if (_isAndroid) {
      final impl = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      return await impl?.requestNotificationsPermission() ?? false;
    }
    if (_isIOS) {
      final impl = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      return await impl?.requestPermissions(alert: true, sound: true) ?? false;
    }
    // Desktop: kein Permission-Dialog nötig
    return true;
  }

  // ── Timer (läuft solange App/Tab offen) ───────────────────────────────────

  /// Berechnet den nächsten Erinnerungszeitpunkt aus [_reminderHours].
  static DateTime _nextReminderTime() {
    final now = DateTime.now();
    for (final hour in _reminderHours) {
      final candidate = DateTime(now.year, now.month, now.day, hour);
      if (candidate.isAfter(now)) return candidate;
    }
    // Alle heutigen Zeiten sind vorbei → erster Slot morgen
    return DateTime(now.year, now.month, now.day + 1, _reminderHours.first);
  }

  /// Startet einen einmaligen Timer bis zum nächsten Erinnerungszeitpunkt.
  /// Nach dem Auslösen wird automatisch der übernächste geplant.
  static void _scheduleNextTimer() {
    _timer?.cancel();
    final delay = _nextReminderTime().difference(DateTime.now());
    _timer = Timer(delay, () async {
      await _fireReminder();
      _scheduleNextTimer(); // nächsten Slot planen
    });
  }

  static void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  // ── Benachrichtigungs-Logik ───────────────────────────────────────────────

  /// Prüft ob eine Benachrichtigung sinnvoll ist.
  ///
  /// Gibt false zurück wenn:
  /// - Tagesziel bereits erreicht
  /// - Hochgerechneter Tagesendwert ≥ 50 % des Ziels
  ///
  /// Das Verhalten vor 12 Uhr unterscheidet sich:
  /// - [atFireTime] true (eigentliches Auslösen): "noch zu früh" → false
  /// - [atFireTime] false (Vor-Planung): Slot liegt noch in der Zukunft → true
  static bool _isReminderUseful({required bool atFireTime}) {
    if (getIsQuietDay?.call() ?? false) return false; // Cheat-Day/abgeschlossen → keine Erinnerung

    final status = getWaterStatus?.call();
    if (status == null) return true; // kein Datenzugang → lieber zu viel

    final (intake, goal) = status;
    if (goal <= 0) return false;
    if (intake >= goal) return false; // Ziel erreicht

    final now = DateTime.now();
    final windowStart =
        DateTime(now.year, now.month, now.day, _windowStartHour);
    final windowEnd = DateTime(now.year, now.month, now.day, _windowEndHour);
    final totalMinutes = windowEnd.difference(windowStart).inMinutes; // 480
    final elapsedMinutes = now.difference(windowStart).inMinutes;

    if (elapsedMinutes <= 0) return !atFireTime;

    final elapsed = elapsedMinutes.clamp(0, totalMinutes) / totalMinutes;
    final projected = intake / elapsed;

    // Nur benachrichtigen wenn Hochrechnung < 50 % des Ziels
    return projected < goal / 2;
  }

  static bool _shouldNotify() => _isReminderUseful(atFireTime: true);

  static Future<void> _fireReminder() async {
    if (!_shouldNotify()) return;

    final title = ReminderStrings.waterTitle;
    final body = ReminderStrings.waterBody;

    if (kIsWeb) {
      // Web: Browser-Notification
      html.showBrowserNotification(title, body);
    } else if (!_usesSystemNotifications) {
      // Desktop/Sonstige: In-App-Banner
      onInAppReminder?.call(title, body);
    }
    // Android/iOS: System-Notifications sind bereits via zonedSchedule geplant
  }

  // ── System-Notifications ──────────────────────────────────────────

  static Future<void> _enqueue(Future<void> Function() job) =>
      _queue = _queue.catchError((_) {}).then((_) => job());

  static Future<void> _scheduleSystemNotifications() =>
      _enqueue(_scheduleNow);

  static Future<void> _cancelSystemNotifications() => _enqueue(_cancelNow);

  static Future<void> _scheduleNow() async {
    if (!_initialized || !_usesSystemNotifications) return;
    await _cancelNow();

    final location = tz.local;
    final now = tz.TZDateTime.now(location);
    // Wenn die heutigen Erinnerungen nicht mehr nützlich sind (Ziel erreicht
    // oder Hochrechnung ≥ 50 %), schieben wir sämtliche Slots auf morgen.
    // Die tägliche Recurrence (matchDateTimeComponents.time) übernimmt dann.
    final skipToday = !_isReminderUseful(atFireTime: false);

    if (_isIOS) {
      for (int i = 0; i < _reminderHours.length; i++) {
        final dates =
            iosReminderDates(now, _reminderHours[i], skipToday: skipToday);
        for (int day = 0; day < dates.length; day++) {
          await _zonedSchedule(_iosId(i, day), dates[day]);
        }
      }
      return;
    }

    for (int i = 0; i < _ids.length; i++) {
      var scheduled = tz.TZDateTime(
          location, now.year, now.month, now.day, _reminderHours[i]);
      final isPast = scheduled.isBefore(now.add(const Duration(minutes: 1)));
      if (isPast || skipToday) {
        scheduled = scheduled.add(const Duration(days: 1));
      }

      await _zonedSchedule(_ids[i], scheduled, repeat: DateTimeComponents.time);
    }
  }

  static Future<void> _zonedSchedule(int id, tz.TZDateTime date,
      {DateTimeComponents? repeat}) {
    return _plugin.zonedSchedule(
      id: id,
      title: ReminderStrings.waterTitle,
      body: ReminderStrings.waterBody,
      scheduledDate: date,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription: _channelDesc,
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: repeat,
    );
  }

  static Future<void> _cancelNow() async {
    for (final id in _ids) {
      await _plugin.cancel(id: id);
    }
    if (!_isIOS) return;
    for (int i = 0; i < _reminderHours.length; i++) {
      for (int day = 0; day < iosReminderDays; day++) {
        await _plugin.cancel(id: _iosId(i, day));
      }
    }
  }
}
