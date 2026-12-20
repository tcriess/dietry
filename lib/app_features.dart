import 'dart:io' as io show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'app_config.dart';
import 'services/jwt_helper.dart';

// Lokaler Test-Override: --dart-define=PREMIUM_ROLE=pro
// Nur wirksam wenn EDITION=cloud. Nie in Produktion setzen.
const _kPremiumRoleOverride = String.fromEnvironment('PREMIUM_ROLE');

/// Zentrales Feature-Gate-Register.
///
/// Kombiniert zwei Ebenen:
///   1. Build-Zeit: [AppConfig.isCloudEdition] — Community vs. Cloud
///   2. Laufzeit:   `user_roles`-Tabelle — free / pro / admin innerhalb Cloud
///
/// Community-Builds: alle Premium-Gates geben immer `false` zurück.
/// Cloud-Builds: Gates abhängig vom JWT-Claim nach dem Login.
///
/// Verwendung:
/// ```dart
/// if (AppFeatures.mealTemplates) { ... }
/// ```
class AppFeatures {
  AppFeatures._();

  static String _role = 'community';

  /// Initialisiert AppFeatures mit dem PREMIUM_ROLE-Override (vor dem Login).
  /// Wird einmal beim App-Start aufgerufen, wenn PREMIUM_ROLE gesetzt ist.
  /// Nur für Entwicklung/Tests (wird vom PREMIUM_ROLE dart-define überschrieben).
  static void initializeFromEnvironment() {
    if (_kPremiumRoleOverride.isNotEmpty && AppConfig.isCloudEdition) {
      _role = _kPremiumRoleOverride;
    }
  }

  /// Setzt die Rolle aus dem JWT-Payload nach erfolgreichem Login.
  /// Wird von [_onAuthChanged] in main.dart aufgerufen.
  static void setFromJwt(String jwt) {
    final payload = JwtHelper.decodeToken(jwt);
    final jwtRole = payload?['role'] as String? ?? 'free';
    // PREMIUM_ROLE dart-define überschreibt JWT-Rolle (nur für lokale Tests)
    _role = (_kPremiumRoleOverride.isNotEmpty && AppConfig.isCloudEdition)
        ? _kPremiumRoleOverride
        : jwtRole;
  }

  /// Setzt die Rolle direkt (z.B. nach DB-Lookup für Cloud Pro).
  static void setRole(String role) => _role = role;

  /// Setzt die Rolle zurück (beim Logout).
  static void reset() => _role = 'community';

  /// Aktuelle Rolle des eingeloggten Nutzers.
  static String get role => _role;

  // ── Editions-Check ────────────────────────────────────────────────────────

  static bool get _isCloud => AppConfig.isCloudEdition;

  /// True if platform supports native file sharing (mobile only).
  static bool get _platformSupportsSocialSharing {
    // File sharing to social media apps only works on Android and iOS
    if (kIsWeb) return false;
    return io.Platform.isAndroid || io.Platform.isIOS;
  }

  // ── Rollen-Checks ─────────────────────────────────────────────────────────

  /// True für bezahlte Cloud-Nutzer (Pro-Tier).
  /// Admins erhalten automatisch Pro-Zugang.
  static bool get isPaid => _isCloud && (_role == 'pro' || _role == 'admin');

  /// Whether to advertise Pro. Never on iOS: it has no purchases.
  static bool get showProOffers =>
      AppConfig.proOffers && !isPaid && (kIsWeb || !io.Platform.isIOS);

  /// True für Admin-Nutzer (Cloud, Web only).
  static bool get isAdmin => _isCloud && kIsWeb && _role == 'admin';

  // ── Feature-Gates ─────────────────────────────────────────────────────────
  // Jedes neue Premium-Feature bekommt hier einen Getter.
  // Community-Edition: immer false (kein isCloud-Check nötig, da _isCloud=false).

  /// Mahlzeiten-Vorlagen: für alle Cloud-Nutzer verfügbar.
  static bool get mealTemplates => _isCloud;

  /// Mikronährstoffe & Vitamine pro Food-Entry: nur für Pro-Nutzer (Cloud).
  static bool get microNutrients => isPaid;

  /// Streak-Tracking mit persistenten Rekorden, Meilensteinen und Badges.
  /// Kostenlos für alle Cloud-Nutzer (kein Premium-Abo erforderlich).
  static bool get streaks => _isCloud;

  /// Berichte-Export als CSV.
  /// Kostenlos für alle Cloud-Nutzer (kein Premium-Abo erforderlich).
  static bool get reportsExport => _isCloud;

  /// Share progress cards on social media (Streak, Daily Goals).
  /// Kostenlos für alle Cloud-Nutzer (kein Premium-Abo erforderlich).
  /// Only available on Android and iOS (mobile platforms with native sharing).
  static bool get shareProgress => _isCloud && _platformSupportsSocialSharing;

  /// Erweiterte Analysen: Wochen-/Monatsberichte, Trend-Charts.
  static bool get advancedAnalytics => isPaid;

  /// OCR-Erkennung von Nährwerttabellen per Kamera (Pro, Android/iOS).
  /// ML Kit Text Recognition läuft vollständig on-device.
  static bool get nutritionLabelScan {
    if (!isPaid) return false;
    if (kIsWeb) return false;
    return io.Platform.isAndroid || io.Platform.isIOS;
  }

  /// On-device AI parsing for the "describe your meal" flow (Pro, Android/iOS).
  /// Uses a runtime-downloaded, opt-in GGUF model; the offline heuristic parser
  /// stays the free tier and the fallback everywhere else. Being true only gates
  /// *availability* — the model must also be downloaded & enabled at runtime.
  static bool get aiMealParsing {
    if (!isPaid) return false;
    if (kIsWeb) return false;
    return io.Platform.isAndroid || io.Platform.isIOS;
  }
}
