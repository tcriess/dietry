// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Dietry';

  @override
  String get overviewTitle => 'Übersicht';

  @override
  String get addFoodTitle => 'Eintragen';

  @override
  String get nutrientCalories => 'Kalorien';

  @override
  String get nutrientProtein => 'Eiweiß';

  @override
  String get nutrientFat => 'Fett';

  @override
  String get nutrientCarbs => 'Kohlenhydrate';

  @override
  String get nutrientFiber => 'Ballaststoffe';

  @override
  String get nutrientSugar => 'Zucker';

  @override
  String get nutrientSalt => 'Salz';

  @override
  String get nutrientSaturatedFat => 'Gesättigte Fettsäuren';

  @override
  String get ofWhichCarbs => 'davon Zucker';

  @override
  String get ofWhichFat => 'davon gesättigt';

  @override
  String get satFatExceedsFat => 'Darf das Gesamtfett nicht übersteigen';

  @override
  String get goal => 'Ziel';

  @override
  String get consumed => 'Verbraucht';

  @override
  String get remaining => 'Verbleibend';

  @override
  String get goalReached => 'Ziel erreicht';

  @override
  String get today => 'Heute';

  @override
  String get yesterday => 'Gestern';

  @override
  String get tomorrow => 'Morgen';

  @override
  String get moveOrCopy => 'Verschieben oder kopieren';

  @override
  String get copy => 'Kopieren';

  @override
  String get move => 'Verschieben';

  @override
  String get pickDate => 'Datum wählen…';

  @override
  String get daySectionLabel => 'Tag';

  @override
  String get mealSectionLabel => 'Mahlzeit';

  @override
  String get entryCopied => 'Eintrag kopiert';

  @override
  String get entryMoved => 'Eintrag verschoben';

  @override
  String get activityCopied => 'Aktivität kopiert';

  @override
  String get activityMoved => 'Aktivität verschoben';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get saving => 'Speichere...';

  @override
  String get delete => 'Löschen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get add => 'Hinzufügen';

  @override
  String get requiredField => 'Erforderlich';

  @override
  String errorPrefix(String error) {
    return 'Fehler: $error';
  }

  @override
  String get previousDay => 'Vorheriger Tag';

  @override
  String get nextDay => 'Nächster Tag';

  @override
  String get loading => 'Lade Daten...';

  @override
  String get navOverview => 'Übersicht';

  @override
  String get navEntries => 'Einträge';

  @override
  String get navActivities => 'Aktivitäten';

  @override
  String get navReports => 'Berichte';

  @override
  String get mealBreakfast => 'Frühstück';

  @override
  String get mealLunch => 'Mittagessen';

  @override
  String get mealDinner => 'Abendessen';

  @override
  String get mealSnack => 'Snack';

  @override
  String get genderMale => 'Männlich';

  @override
  String get genderFemale => 'Weiblich';

  @override
  String get activityLevelSedentary => 'Wenig Bewegung (Bürojob)';

  @override
  String get activityLevelLight => 'Leicht aktiv (1-3x/Woche Sport)';

  @override
  String get activityLevelModerate => 'Moderat aktiv (3-5x/Woche Sport)';

  @override
  String get activityLevelActive => 'Sehr aktiv (6-7x/Woche Sport)';

  @override
  String get activityLevelVeryActive => 'Extrem aktiv (2x täglich Training)';

  @override
  String get activityDailySedentary => 'Überwiegend sitzend (z. B. Büro)';

  @override
  String get activityDailyLight => 'Teils stehend oder gehend';

  @override
  String get activityDailyModerate =>
      'Viel auf den Beinen (z. B. Pflege, Gastronomie)';

  @override
  String get activityDailyActive => 'Körperliche Arbeit (z. B. Handwerk)';

  @override
  String get activityDailyVeryActive =>
      'Schwere körperliche Arbeit (z. B. Bau)';

  @override
  String get weightGoalLose => 'Abnehmen (0.5 kg/Woche)';

  @override
  String get weightGoalMaintain => 'Gewicht halten';

  @override
  String get weightGoalGain => 'Zunehmen (Muskelaufbau)';

  @override
  String get caloriesBurned => 'Verbrannt';

  @override
  String get netCalories => 'Netto';

  @override
  String get date => 'Datum';

  @override
  String get noGoalTitle => 'Kein Ernährungsziel';

  @override
  String get noGoalMessage =>
      'Erstelle dein erstes Ernährungsziel, um deine Fortschritte zu tracken.';

  @override
  String get createGoal => 'Ernährungsziel erstellen';

  @override
  String get entriesTitle => 'Einträge';

  @override
  String get entriesEmpty => 'Noch keine Einträge';

  @override
  String get entriesEmptyHint => 'Füge deine erste Mahlzeit hinzu!';

  @override
  String get deleteEntryTitle => 'Eintrag löschen?';

  @override
  String deleteEntryConfirm(String name) {
    return 'Möchtest du \"$name\" wirklich löschen?';
  }

  @override
  String get entryDeleted => 'Eintrag gelöscht';

  @override
  String get mealTemplateReplaceTitle => 'Einträge ersetzen?';

  @override
  String mealTemplateReplaceBody(int count, String name) {
    return '$count Einträge werden zu einer Portion \"$name\". Die Nährwerte des Tages ändern sich dadurch nicht.';
  }

  @override
  String get mealTemplateReplaceConfirm => 'Ersetzen';

  @override
  String get mealTemplateReplaceKeep => 'Behalten';

  @override
  String get mealTemplateReplaced => 'Einträge durch die Vorlage ersetzt';

  @override
  String get mealTemplateFromEntries => 'Als Vorlage speichern';

  @override
  String get mealTemplateFromEntriesTooltip =>
      'Einträge auswählen und als Mahlzeiten-Vorlage speichern';

  @override
  String mealTemplateSelectionCount(int count) {
    return '$count ausgewählt';
  }

  @override
  String get mealTemplateSelectionEmpty => 'Nichts ausgewählt';

  @override
  String repeatYesterdaysMeal(String meal) {
    return '$meal von gestern wiederholen';
  }

  @override
  String repeatTodaysMeal(String meal) {
    return '$meal von heute wiederholen';
  }

  @override
  String get repeatSelectTitle => 'Einträge zum Wiederholen auswählen';

  @override
  String repeatSelectedCount(int count) {
    return '$count wiederholen';
  }

  @override
  String get selectAll => 'Alle auswählen';

  @override
  String get deselectAll => 'Alle abwählen';

  @override
  String get myFoods => 'Meine Lebensmittel';

  @override
  String get addEntry => 'Eintragen';

  @override
  String get mealTemplates => 'Mahlzeiten-Vorlagen';

  @override
  String get activitiesTitle => 'Aktivitäten';

  @override
  String get activitiesEmpty => 'Keine Aktivitäten';

  @override
  String get activitiesEmptyHint => 'Füge deine erste Aktivität hinzu!';

  @override
  String get deleteActivityTitle => 'Aktivität löschen?';

  @override
  String deleteActivityConfirm(String name) {
    return 'Möchtest du \"$name\" wirklich löschen?';
  }

  @override
  String get activityDeleted => 'Aktivität gelöscht';

  @override
  String get addActivity => 'Aktivität hinzufügen';

  @override
  String get myActivities => 'Meine Aktivitäten';

  @override
  String get activityQuickAdd => 'Aktivität schnell hinzufügen';

  @override
  String importHealthConnect(String healthApp) {
    return 'Aus $healthApp importieren';
  }

  @override
  String get healthConnectImporting => 'Importiere Aktivitäten...';

  @override
  String get healthConnectNoResults => 'Keine neuen Aktivitäten gefunden';

  @override
  String healthConnectSuccess(int count) {
    return '$count Aktivitäten importiert';
  }

  @override
  String healthConnectError(String error) {
    return 'Import fehlgeschlagen: $error';
  }

  @override
  String healthConnectUnavailable(String healthApp) {
    return '$healthApp ist auf diesem Gerät nicht verfügbar';
  }

  @override
  String healthConnectSuccessBody(int count) {
    return '$count Messwerte importiert';
  }

  @override
  String get healthConnectImportingBody => 'Importiere Messwerte...';

  @override
  String get healthConnectNoResultsBody => 'Keine neuen Messwerte gefunden';

  @override
  String get dataSourcesTitle => 'Datenquellen';

  @override
  String healthConnectToggleTitle(String healthApp) {
    return '$healthApp Import';
  }

  @override
  String get healthConnectToggleSubtitle =>
      'Holt beim Aktualisieren Aktivitäten und Körperdaten.';

  @override
  String get addFoodScreenTitle => 'Lebensmittel eintragen';

  @override
  String get searchHint => 'z.B. Apfel, Reis, Hähnchen...';

  @override
  String get onlineSearch => 'Online-Suche';

  @override
  String get myDatabase => 'Meine Datenbank';

  @override
  String get amount => 'Menge';

  @override
  String get unit => 'Einheit';

  @override
  String get cookedCalibrateTitle => 'Kochfaktor messen';

  @override
  String get cookedCalibrateIntro =>
      'Wie viel wird aus diesem Lebensmittel beim Kochen? Einmal messen — danach wird dein eigener Faktor verwendet.';

  @override
  String get cookedCalibrateRaw => 'Roh/trocken gewogen (g)';

  @override
  String get cookedCalibrateCooked => 'Gekocht gewogen (g)';

  @override
  String cookedCalibrateResult(String factor, String fallback) {
    return 'Faktor $factor (Standard: $fallback)';
  }

  @override
  String get cookedCalibrateOpen => 'Kochfaktor messen…';

  @override
  String get cookedCalibrateSaved => 'Kochfaktor gespeichert';

  @override
  String get cookedCalibrateFailed =>
      'Kochfaktor konnte nicht gespeichert werden';

  @override
  String get cookedCalibrateReset => 'Auf Standard zurücksetzen';

  @override
  String get cookedFactorOwn => 'dein Faktor';

  @override
  String get cookedNudgeText =>
      'Die Nährwerte gelten für die rohe/trockene Ware.';

  @override
  String get cookedNudgeAction => 'Gekocht gewogen?';

  @override
  String get unitGramsRaw => 'g (roh/trocken)';

  @override
  String get unitGramsCooked => 'g (gekocht)';

  @override
  String cookedHintRaw(String grams) {
    return '≈ $grams g roh';
  }

  @override
  String get mealType => 'Mahlzeit';

  @override
  String get manualEntry => 'Manuell';

  @override
  String get useFood => 'Verwenden';

  @override
  String get saveToDatabase => 'Zur Datenbank hinzufügen';

  @override
  String get entrySaved => 'Eintrag gespeichert!';

  @override
  String get foodDatabaseEmpty => 'Noch keine eigenen Lebensmittel';

  @override
  String get searchEnterHint => 'Enter drücken zum Suchen';

  @override
  String get caloriesLabel => 'Kalorien';

  @override
  String get proteinLabel => 'Protein';

  @override
  String get fatLabel => 'Fett';

  @override
  String get carbsLabel => 'Kohlenhydrate';

  @override
  String get foodDatabaseTitle => 'Meine Lebensmittel';

  @override
  String foodAdded(String name) {
    return '\"$name\" hinzugefügt';
  }

  @override
  String foodUpdated(String name) {
    return '\"$name\" aktualisiert';
  }

  @override
  String get foodDeleted => 'Gelöscht';

  @override
  String get deleteFoodTitle => 'Lebensmittel löschen?';

  @override
  String deleteFoodConfirm(String name) {
    return '\"$name\" wird unwiderruflich gelöscht. Bestehende Einträge bleiben erhalten.';
  }

  @override
  String get foodName => 'Name';

  @override
  String get foodCaloriesPer100 => 'Kalorien (kcal/100g)';

  @override
  String get foodProteinPer100 => 'Protein (g/100g)';

  @override
  String get foodFatPer100 => 'Fett (g/100g)';

  @override
  String get foodCarbsPer100 => 'Kohlenhydrate (g/100g)';

  @override
  String get foodCategory => 'Kategorie (optional)';

  @override
  String get foodBrand => 'Marke (optional)';

  @override
  String get foodPortionsTitle => 'Portionsgrößen';

  @override
  String get foodPortionsEmpty =>
      'Keine Portionen definiert – Eingabe immer in g/ml';

  @override
  String get portionAddNew => '+ Neue Portionsgröße …';

  @override
  String get portionAddTitle => 'Neue Portionsgröße';

  @override
  String get portionNameLabel => 'Bezeichnung';

  @override
  String get portionNameHint => 'z. B. 1 Riegel';

  @override
  String get portionAmountLabel => 'Menge pro Portion';

  @override
  String get portionNameRequired => 'Bitte eine Bezeichnung eingeben';

  @override
  String get portionAmountInvalid => 'Bitte eine Menge größer als 0 eingeben';

  @override
  String get portionNameDuplicate =>
      'Dieses Lebensmittel hat bereits eine Portion mit dieser Bezeichnung';

  @override
  String get portionNameReserved =>
      '„g“, „ml“ und „g (gekocht)“ sind feste Einheiten – bitte eine andere Bezeichnung wählen';

  @override
  String portionSaved(Object name) {
    return 'Portionsgröße „$name“ gespeichert';
  }

  @override
  String get portionSaveFailed =>
      'Portionsgröße konnte nicht gespeichert werden';

  @override
  String portionCopiedToOwn(Object name) {
    return '„$name“ wurde in deine eigenen Lebensmittel kopiert';
  }

  @override
  String get portionRebaseLabel => 'Nährwerte gelten für diese Menge';

  @override
  String portionRebaseHint(Object current, Object rebased) {
    return 'Aus $current kcal werden $rebased kcal pro 100 g';
  }

  @override
  String get portionRebased => 'Nährwerte auf 100 g umgerechnet';

  @override
  String nutritionPer100Summary(
      Object calories, Object carbs, Object fat, Object protein, Object unit) {
    return '$calories kcal · P $protein · F $fat · KH $carbs pro 100 $unit';
  }

  @override
  String get foodValuesImpossible =>
      'Die Online-Nährwerte sind unmöglich (mehr als 100 g Makros oder über 950 kcal pro 100 g) — bitte mit der Packung vergleichen.';

  @override
  String get foodValuesEnergyMismatch =>
      'Kalorien und Makros aus der Online-Datenbank passen nicht zusammen — bitte mit der Packung vergleichen.';

  @override
  String get foodPublic => 'Für alle Nutzer sichtbar';

  @override
  String get foodPublicOn => 'Jeder kann dieses Lebensmittel finden';

  @override
  String get foodPublicOff => 'Nur du siehst diesen Eintrag';

  @override
  String get foodIsLiquid => 'Flüssigkeit';

  @override
  String get foodIsLiquidHint => 'Menge zählt zur täglichen Wasseraufnahme';

  @override
  String get newFood => 'Neues Lebensmittel';

  @override
  String get nutritionPer100 => 'Nährwerte pro 100g';

  @override
  String get statusPublic => 'Öffentlich';

  @override
  String get statusPending => 'Ausstehend';

  @override
  String get editEntryTitle => 'Eintrag bearbeiten';

  @override
  String get entryUpdated => 'Änderungen gespeichert!';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileDataTitle => 'Profildaten';

  @override
  String get profileDataEmpty => 'Profil noch nicht eingerichtet';

  @override
  String get setupProfile => 'Profil einrichten';

  @override
  String get editProfile => 'Profil bearbeiten';

  @override
  String get goalCardTitle => 'Ernährungsziel';

  @override
  String get goalEmpty => 'Kein Ernährungsziel vorhanden';

  @override
  String get createGoalButton => 'Ziel erstellen';

  @override
  String get adjustGoal => 'Ziel anpassen';

  @override
  String get measurementTitle => 'Aktuelle Messung';

  @override
  String get measurementEmpty => 'Keine Messung vorhanden';

  @override
  String get addWeight => 'Gewicht eingeben';

  @override
  String get weight => 'Gewicht';

  @override
  String get height => 'Größe';

  @override
  String get birthdate => 'Geburtsdatum';

  @override
  String ageYears(int age) {
    return '$age Jahre';
  }

  @override
  String get gender => 'Geschlecht';

  @override
  String get activityLevelLabel => 'Aktivitätslevel';

  @override
  String get weightGoalLabel => 'Gewichtsziel';

  @override
  String get bodyFat => 'Körperfett';

  @override
  String get muscleMass => 'Muskelmasse';

  @override
  String get waist => 'Taillenumfang';

  @override
  String get weightProgress => 'Gewichtsverlauf';

  @override
  String get rangeMonth1 => '1 Monat';

  @override
  String get rangeMonths3 => '3 Monate';

  @override
  String get rangeMonths6 => '6 Monate';

  @override
  String get rangeYear1 => '1 Jahr';

  @override
  String get rangeAll => 'Alles';

  @override
  String get deleteMeasurementTitle => 'Messung löschen?';

  @override
  String deleteMeasurementConfirm(String date) {
    return 'Messung vom $date löschen?';
  }

  @override
  String get measurementDeleted => 'Messung gelöscht';

  @override
  String get profileInfoText =>
      'Deine Daten werden für personalisierte Empfehlungen verwendet.';

  @override
  String measurementsSection(int count) {
    return 'Messungen ($count)';
  }

  @override
  String get latestBadge => 'Aktuell';

  @override
  String get profileSetupTitle => 'Profil einrichten';

  @override
  String get profileEditTitle => 'Profil bearbeiten';

  @override
  String get birthdateRequired => 'Bitte Geburtsdatum wählen';

  @override
  String get heightLabel => 'Größe *';

  @override
  String get heightInvalid => 'Ungültige Größe (100-250cm)';

  @override
  String get genderLabel => 'Geschlecht';

  @override
  String get activityLevelFieldLabel => 'Aktivitätslevel';

  @override
  String get weightGoalFieldLabel => 'Gewichtsziel';

  @override
  String get profileSaved => 'Profil gespeichert!';

  @override
  String get addMeasurementTitle => 'Messung eingeben';

  @override
  String get editMeasurementTitle => 'Messung bearbeiten';

  @override
  String get measurementDate => 'Messdatum';

  @override
  String get weightRequired => 'Bitte Gewicht eingeben';

  @override
  String get weightInvalid => 'Ungültiges Gewicht (30-300kg)';

  @override
  String get bodyFatOptional => 'Körperfett (optional)';

  @override
  String get bodyFatInvalid => 'Ungültig (0-50%)';

  @override
  String get muscleOptional => 'Muskelmasse (optional)';

  @override
  String get waistOptional => 'Taillenumfang (optional)';

  @override
  String get notesOptional => 'Notizen (optional)';

  @override
  String get notesHint => 'z.B. morgens nüchtern, nach Sport...';

  @override
  String get measurementSaved => 'Messung gespeichert!';

  @override
  String get advancedOptional => 'Erweitert (optional)';

  @override
  String get goalRecTitle => 'Ernährungsziel berechnen';

  @override
  String get recalculateGoal => 'Ziel neu berechnen';

  @override
  String get bodyDataTitle => 'Deine Körperdaten';

  @override
  String get weightLabel => 'Gewicht';

  @override
  String get weightInvalidRec => 'Bitte gültiges Gewicht (30-300 kg)';

  @override
  String get heightRecLabel => 'Größe';

  @override
  String get heightRecInvalid => 'Bitte gültige Größe (100-250 cm)';

  @override
  String get birthdateLabel => 'Geburtsdatum';

  @override
  String get birthdateSelect => 'Datum auswählen';

  @override
  String birthdateDisplay(String date, int age) {
    return '$date  ($age Jahre)';
  }

  @override
  String get birthdateSelectSnackbar => 'Bitte Geburtsdatum auswählen';

  @override
  String get genderRecLabel => 'Geschlecht';

  @override
  String get activitySectionTitle => 'Deine Aktivität';

  @override
  String get activityRecLabel => 'Aktivitätslevel';

  @override
  String get goalSectionTitle => 'Dein Ziel';

  @override
  String get weightGoalRecLabel => 'Gewichtsziel';

  @override
  String get calculateButton => 'Empfehlung berechnen';

  @override
  String get recalculateButton => 'Neu berechnen';

  @override
  String get calculating => 'Berechne...';

  @override
  String get trackingMethodRecLabel => 'Tracking-Methode';

  @override
  String get recommendationTitle => 'Deine Empfehlung';

  @override
  String trackingMethodLabel(String method) {
    return 'Tracking-Methode: $method';
  }

  @override
  String get bmrLabel => 'Grundumsatz (BMR):';

  @override
  String get tdeeLabel => 'Gesamtumsatz (TDEE):';

  @override
  String get targetCalories => 'Zielkalorien:';

  @override
  String get macronutrients => 'Makronährstoffe';

  @override
  String get saveAsGoal => 'Als Ziel speichern';

  @override
  String get saveBodyData => 'Körperdaten für Tracking speichern';

  @override
  String get goalSaved => 'Goal und Körperdaten gespeichert!';

  @override
  String get goalSavedOnly => 'Goal gespeichert!';

  @override
  String get goalSavedDialogTitle => 'Ziel gespeichert!';

  @override
  String get goalSavedDialogContent =>
      'Dein Ernährungsziel wurde erfolgreich gespeichert.';

  @override
  String goalTargetLine(int calories) {
    return 'Ziel: $calories kcal/Tag';
  }

  @override
  String get toOverview => 'Zur Übersicht';

  @override
  String get personalizedRecTitle => 'Personalisierte Empfehlung';

  @override
  String get personalizedRecDesc =>
      'Basierend auf deinen Körperdaten berechnen wir deinen individuellen Kalorienbedarf und Makronährstoff-Empfehlungen.';

  @override
  String get goalExplainLose =>
      'Mit einem Defizit von ca. 500 kcal/Tag kannst du etwa 0.5 kg pro Woche abnehmen.';

  @override
  String get goalExplainMaintain =>
      'Diese Kalorienmenge sollte dein aktuelles Gewicht halten.';

  @override
  String get goalExplainGain =>
      'Mit einem Überschuss von ca. 300 kcal/Tag kannst du gesund Muskelmasse aufbauen.';

  @override
  String get trackingChooseTitle => 'Tracking-Methode wählen';

  @override
  String get trackingHowToTrack => 'Wie möchtest du tracken?';

  @override
  String get trackingDescription =>
      'Wähle die Methode, die am besten zu deinem Lifestyle passt. Du kannst sie jederzeit ändern.';

  @override
  String get trackingRecommendedForYou => 'Deine Empfehlung';

  @override
  String get trackingWhatToTrack => 'Was solltest du tracken?';

  @override
  String get trackingUseMethod => 'Diese Methode verwenden';

  @override
  String get trackingMethodBmrOnlyName =>
      'Grundumsatz + jede Bewegung eintragen';

  @override
  String get trackingMethodBmrOnlyShort =>
      'Ziel = Grundumsatz, jede Bewegung eintragen';

  @override
  String get trackingMethodBmrOnlyDetail =>
      'Dein Kalorienziel ist nur dein Grundumsatz – was dein Körper in völliger Ruhe verbraucht. Alles darüber musst du als Aktivität eintragen, auch Gehen und Hausarbeit. Stehen, Sitzen oder Verdauen lassen sich kaum eintragen, daher liegt das Ziel meist etwas unter deinem tatsächlichen Bedarf.';

  @override
  String get trackingMethodBmrOnlyRecommended =>
      'Geeignet, wenn:\n• ein Fitness-Tracker deinen ganzen Tagesverbrauch erfasst\n• du bewusst vorsichtig planen willst';

  @override
  String get trackingMethodBmrOnlyActivityHint =>
      'Wird bei dieser Methode nicht verwendet – deine Bewegung kommt aus den eingetragenen Aktivitäten.';

  @override
  String trackingMethodBmrOnlyTrackingGuideline(String healthApp) {
    return '✅ Eintragen: jede Bewegung\n• Spaziergänge und Wege zu Fuß\n• Sport\n• Haus- und Gartenarbeit\n\nAm einfachsten mit einem Fitness-Tracker über $healthApp.';
  }

  @override
  String get trackingMethodTdeeCompleteName => 'Alles inklusive';

  @override
  String get trackingMethodTdeeCompleteShort =>
      'Alltag und Sport sind eingerechnet';

  @override
  String get trackingMethodTdeeCompleteDetail =>
      'Dein Kalorienziel ist dein geschätzter Gesamtverbrauch: Grundumsatz × Aktivitätslevel. Wähle das Level nach einer typischen Woche, inklusive Sport. Normales Training trägst du nicht ein, sonst zählt es doppelt – nur Ausnahmen wie eine Ganztagswanderung.';

  @override
  String get trackingMethodTdeeCompleteRecommended =>
      'Geeignet, wenn:\n• deine Wochen ähnlich ablaufen\n• du möglichst wenig eintragen willst';

  @override
  String get trackingMethodTdeeCompleteActivityHint =>
      'Deine gesamte Bewegung in einer typischen Woche, Sport eingeschlossen.';

  @override
  String get trackingMethodTdeeCompleteTrackingGuideline =>
      '✅ Eintragen: nur Ausnahmen\n• Ganztägige Wanderung oder Radtour\n• Wettkampf, Marathon\n\n❌ Nicht eintragen: normales Training und Alltagsbewegung – beides steckt schon im Ziel.';

  @override
  String get trackingMethodTdeeHybridName =>
      'Alltag inklusive + Sport eintragen';

  @override
  String get trackingMethodTdeeHybridShort =>
      'Alltag ist eingerechnet, Sport trägst du ein';

  @override
  String get trackingMethodTdeeHybridDetail =>
      'Dein Kalorienziel ist dein Verbrauch im Alltag ohne Sport: Grundumsatz × Aktivitätslevel. Wähle das Level nur nach Job und Alltag. Jedes Training trägst du als Aktivität ein; es erhöht dein Budget an diesem Tag.';

  @override
  String get trackingMethodTdeeHybridRecommended =>
      'Geeignet, wenn:\n• du unregelmäßig Sport machst\n• du Training sowieso aufzeichnest (z. B. Smartwatch)';

  @override
  String get trackingMethodTdeeHybridActivityHint =>
      'Nur Job und Alltag – Sport nicht mitzählen, den trägst du separat ein.';

  @override
  String get trackingMethodTdeeHybridTrackingGuideline =>
      '✅ Eintragen: jedes Training\n• Krafttraining, Laufen, Radfahren, Schwimmen\n• Sportkurse\n\n❌ Nicht eintragen: Alltagsbewegung wie Arbeitsweg, Einkaufen, Hausarbeit – die steckt im Aktivitätslevel.';

  @override
  String get appSubtitle => 'Dein persönliches Ernährungstagebuch';

  @override
  String get featureTrackTitle => 'Kalorien & Makros tracken';

  @override
  String get featureTrackSubtitle =>
      'Mahlzeiten einfach erfassen und auswerten';

  @override
  String get featureDatabaseTitle => 'Große Lebensmitteldatenbank';

  @override
  String get featureDatabaseSubtitle =>
      'Open Food Facts, USDA und eigene Einträge';

  @override
  String get featureActivitiesTitle => 'Aktivitäten erfassen';

  @override
  String get featureActivitiesSubtitle => 'Sport & Bewegung in der Tagesbilanz';

  @override
  String get featureGoalsTitle => 'Individuelle Ziele';

  @override
  String get featureGoalsSubtitle =>
      'Empfehlungen basierend auf deinen Körperdaten';

  @override
  String get loginWithGoogle => 'Mit Google anmelden';

  @override
  String get loginWithApple => 'Mit Apple anmelden';

  @override
  String get orContinueWith => 'Oder fortfahren mit';

  @override
  String get loginWithEmail => 'Mit E-Mail anmelden';

  @override
  String get signUpWithEmail => 'Registrieren';

  @override
  String get emailLabel => 'E-Mail';

  @override
  String get passwordLabel => 'Passwort';

  @override
  String get nameOptionalLabel => 'Name (optional)';

  @override
  String get passwordTooShort => 'Passwort zu kurz (mind. 8 Zeichen)';

  @override
  String get alreadyHaveAccount => 'Bereits registriert? Anmelden';

  @override
  String get noAccount => 'Noch kein Konto? Registrieren';

  @override
  String get signUpSuccess => 'Registrierung erfolgreich!';

  @override
  String get privacyNote =>
      'Mit der Anmeldung stimmst du unseren Datenschutzrichtlinien zu. Deine Daten werden sicher gespeichert und nicht weitergegeben.';

  @override
  String get impressumLink => 'Impressum & Datenschutz';

  @override
  String loginFailed(String error) {
    return 'Login fehlgeschlagen: $error';
  }

  @override
  String get continueAsGuest => 'Als Gast fortfahren';

  @override
  String get guestModeNote =>
      'Deine Daten werden nur auf diesem Gerät gespeichert. Kein Konto erforderlich!';

  @override
  String get guestModeError => 'Fehler beim Aktivieren des Gastmodus';

  @override
  String get guestModeSignIn => 'Anmelden zum Synchronisieren';

  @override
  String get infoTitle => 'Info & Impressum';

  @override
  String get infoImpressumSection => 'Impressum';

  @override
  String get infoPrivacySection => 'Datenschutz';

  @override
  String get infoExternalServices => 'Externe Dienste & Datenquellen';

  @override
  String get infoOpenSource => 'Open-Source-Bibliotheken';

  @override
  String get infoDisclaimerSection => 'Haftungsausschluss';

  @override
  String infoVersion(String version) {
    return 'Version $version';
  }

  @override
  String get infoDisclaimerText =>
      'Die Ernährungsempfehlungen und Kalorienberechnungen in dieser App basieren auf wissenschaftlichen Formeln und dienen nur als Orientierung. Sie ersetzen keine professionelle ernährungs- oder medizinische Beratung.';

  @override
  String get infoTmgNotice => 'Angaben gemäß § 5 TMG';

  @override
  String get infoContact => 'Kontakt';

  @override
  String get infoEmail => 'E-Mail: info@dietry.de';

  @override
  String get infoResponsible =>
      'Verantwortlich für den Inhalt nach § 55 Abs. 2 RStV: Thorsten Rieß (Anschrift wie oben)';

  @override
  String get infoDataStoredTitle => 'Welche Daten werden gespeichert?';

  @override
  String get infoDataGoogleAccount =>
      'Konto-Daten (E-Mail, Name) für die Authentifizierung';

  @override
  String get infoDataBody =>
      'Körperdaten (Gewicht, Größe, Geburtsdatum, Geschlecht)';

  @override
  String get infoDataMeals => 'Mahlzeiteneinträge und Lebensmitteldatenbank';

  @override
  String get infoDataActivities => 'Aktivitäten und Ernährungsziele';

  @override
  String get infoDataStorageText =>
      'Alle Daten werden in einer gesicherten Datenbank (Neon PostgreSQL) gespeichert. Es werden keine Daten an Dritte weitergegeben. Die Authentifizierung erfolgt über Neon Auth (Google OAuth 2.0 oder E-Mail/Passwort).';

  @override
  String get infoDataDeletion =>
      'Daten können jederzeit durch Löschen des Kontos entfernt werden.';

  @override
  String get infoOpenSourceText =>
      'Diese App wurde mit Flutter entwickelt und nutzt folgende Pakete:';

  @override
  String get infoOffDescription =>
      'Weltweite Lebensmitteldatenbank für Nährwertinformationen. Daten stehen unter der Open Database License (ODbL).';

  @override
  String get infoUsdaDescription =>
      'Lebensmittelnährstoffdatenbank des US-amerikanischen Landwirtschaftsministeriums.';

  @override
  String get infoBlsName => 'Bundeslebensmittelschlüssel 4.0 (BLS)';

  @override
  String get infoBlsDescription =>
      'Nationale deutsche Lebensmittelkompositionsdatenbank, herausgegeben vom Max Rubner-Institut (MRI) und dem Bundesministerium für Ernährung und Landwirtschaft.';

  @override
  String get infoBlsLicense => '© Max Rubner-Institut / BMEL';

  @override
  String get infoNeonName => 'Neon (Datenbank & Authentifizierung)';

  @override
  String get infoNeonDescription =>
      'Serverlose PostgreSQL-Datenbank und OAuth 2.0-Authentifizierungsdienst.';

  @override
  String get infoNeonLicense => 'Proprietärer Dienst';

  @override
  String get infoGoogleDescription =>
      'Optionale Authentifizierung über Google-Konto. Es werden nur E-Mail-Adresse und Name übertragen.';

  @override
  String get infoNrvName => 'EU-Nährstoffbezugswerte (NRV)';

  @override
  String get infoNrvDescription =>
      'Tagesempfehlungen für Mikronährstoffe basieren auf den Nährstoffbezugswerten (NRV) gemäß Verordnung (EU) Nr. 1169/2011 des Europäischen Parlaments und des Rates.';

  @override
  String get infoNrvLicense => 'Verordnung (EU) Nr. 1169/2011';

  @override
  String get cannotNavigateToFuture =>
      'Du kannst nicht in die Zukunft blättern';

  @override
  String noGoalForDate(String date) {
    return 'Kein Ernährungsziel für $date vorhanden';
  }

  @override
  String get infoCopyright => '© 2025 Thorsten Rieß · dietry.de';

  @override
  String get offlineMode =>
      'Offline – Änderungen werden synchronisiert sobald die Verbindung steht';

  @override
  String get pendingSyncCount => 'Änderungen warten auf Synchronisierung';

  @override
  String get syncNow => 'Jetzt sync';

  @override
  String get sessionExpired => 'Sitzung abgelaufen – bitte neu anmelden';

  @override
  String get signInAgain => 'Anmelden';

  @override
  String get refreshTooltip => 'Aktualisieren';

  @override
  String get appBarTitle => 'Dietry';

  @override
  String get profileTooltip => 'Profil';

  @override
  String get infoTooltip => 'Info & Impressum';

  @override
  String get userManual => 'Handbuch';

  @override
  String get languageTooltip => 'Sprache wechseln';

  @override
  String get themeTooltip => 'Design wechseln';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeSystem => 'System';

  @override
  String get logoutTooltip => 'Logout';

  @override
  String get accountSectionTitle => 'Konto & Daten';

  @override
  String get exportDataButton => 'Daten exportieren';

  @override
  String get exportDataDescription =>
      'Alle deine Einträge als CSV-Dateien herunterladen';

  @override
  String get deleteAccountButton => 'Konto löschen';

  @override
  String get deleteAccountDescription =>
      'Alle deine Daten unwiderruflich löschen und abmelden';

  @override
  String get deleteAccountConfirmTitle => 'Konto wirklich löschen?';

  @override
  String get deleteAccountConfirmText =>
      'Alle deine Ernährungseinträge, Aktivitäten, Körpermaße und Ziele werden dauerhaft gelöscht. Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get deleteAccountConfirmButton => 'Unwiderruflich löschen';

  @override
  String get deleteAccountCredentialsHint =>
      'Hinweis: Aufgrund aktueller Einschränkungen des Authentifizierungsanbieters (Neon Auth) können deine Zugangsdaten nicht automatisch zusammen mit deinen Daten gelöscht werden. Bitte wende dich an den Support, falls du auch diese entfernen möchtest.';

  @override
  String get deleteAccountSuccess => 'Alle Daten wurden gelöscht.';

  @override
  String get exportDataSuccess => 'Export erfolgreich';

  @override
  String exportDataError(String error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String deleteAccountError(String error) {
    return 'Löschen fehlgeschlagen: $error';
  }

  @override
  String get emailVerificationTitle => 'Bitte bestätige deine E-Mail-Adresse!';

  @override
  String emailVerificationBody(String email) {
    return 'Wir haben einen Bestätigungslink an $email gesendet. Klicke darauf, um dein Konto zu aktivieren, und melde dich dann an.';
  }

  @override
  String get emailVerificationBack => 'Zurück zur Anmeldung';

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String get resetPasswordTitle => 'Passwort zurücksetzen';

  @override
  String get sendResetLink => 'Reset-Link senden';

  @override
  String get resetLinkSent => 'Link gesendet!';

  @override
  String resetLinkSentBody(String email) {
    return 'Wir haben einen Link zum Zurücksetzen des Passworts an $email gesendet.';
  }

  @override
  String get waterTitle => 'Wasseraufnahme';

  @override
  String waterGoalLabel(int amount) {
    return 'Ziel: $amount ml';
  }

  @override
  String get waterAdd => 'Wasser hinzufügen';

  @override
  String get waterRemove => 'Wasser entfernen';

  @override
  String get devBannerText =>
      '⚠️ Vorab-Version · Entwicklungsdatenbank · Daten werden nicht dauerhaft gespeichert';

  @override
  String get guestModeBannerText =>
      '👤 Gastmodus · Daten werden lokal gespeichert · Melde dich an, um zu synchronisieren';

  @override
  String get waterGoalFieldLabel => 'Wasserziel';

  @override
  String get waterGoalFieldHint =>
      'Empfehlung: ca. 25 ml pro kg Körpergewicht (nur Getränke)';

  @override
  String waterGoalRecommended(int amount) {
    return 'Empfehlung: $amount ml (nur Getränke)';
  }

  @override
  String get useRecommendation => 'Empfehlung übernehmen';

  @override
  String get waterReminderTitle => 'Trink-Erinnerungen';

  @override
  String get waterReminderSubtitle =>
      'Alle 4 Stunden an Wasser trinken erinnern';

  @override
  String get foodLogReminderTitle => 'Essens-Erinnerung';

  @override
  String get foodLogReminderSubtitle =>
      'Nachmittags erinnern, falls noch nichts eingetragen wurde';

  @override
  String get waterFromFood => 'aus Mahlzeiten';

  @override
  String get waterManual => 'manuell';

  @override
  String get cheatDayTitle => 'Cheat Day';

  @override
  String get cheatDayBanner =>
      'Cheat Day! Gönn dir — wird in Berichten nicht gezählt.';

  @override
  String get markAsCheatDay => 'Cheat Day';

  @override
  String get cheatDayMarked => 'Cheat Day markiert ✓';

  @override
  String get cheatDayRemoved => 'Cheat Day entfernt';

  @override
  String get closeDay => 'Tag abschließen';

  @override
  String get dayClosedBanner => 'Tag abgeschlossen. Zum Ändern wieder öffnen.';

  @override
  String get reopenDay => 'Öffnen';

  @override
  String get dayClosedSnack => 'Tag abgeschlossen 🔒';

  @override
  String get dayReopenedSnack => 'Tag wieder geöffnet';

  @override
  String get autoCloseDaysTitle => 'Tage automatisch abschließen';

  @override
  String get autoCloseDaysSubtitle =>
      'Schließt einen Tag ab, sobald der Folgetag vorbei ist';

  @override
  String get moveTargetDayClosed => 'Dieser Tag ist abgeschlossen.';

  @override
  String cheatDayMonthlyNudge(int count) {
    return 'Du hattest diesen Monat $count Cheat Days. Alles gut, kein Stress!';
  }

  @override
  String get holidaysTitle => 'Urlaub';

  @override
  String get holidaysProfileSubtitle => 'Mehrere Cheat Days am Stück planen';

  @override
  String get holidaysEmpty => 'Noch kein Urlaub geplant';

  @override
  String get holidaysEmptyHint =>
      'Lege einen Zeitraum fest — jeder Tag darin zählt als Cheat Day, auch in der Zukunft.';

  @override
  String get holidayAdd => 'Urlaub hinzufügen';

  @override
  String get holidayUnnamed => 'Urlaub';

  @override
  String get holidayNameLabel => 'Name (optional)';

  @override
  String get holidayNameHint => 'z. B. Sommerurlaub';

  @override
  String holidayDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String holidayCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Cheat Days angelegt',
      one: '1 Cheat Day angelegt',
    );
    return '$_temp0';
  }

  @override
  String get holidayDeleted => 'Urlaub entfernt';

  @override
  String get holidayDeleteTitle => 'Urlaub entfernen?';

  @override
  String get holidayDeleteMessage =>
      'Die Cheat-Day-Markierung wird für alle Tage dieses Urlaubs aufgehoben.';

  @override
  String get holidayRename => 'Umbenennen';

  @override
  String get holidaySectionCurrent => 'Läuft gerade';

  @override
  String get holidaySectionUpcoming => 'Geplant';

  @override
  String get holidaySectionPast => 'Vorbei';

  @override
  String get holidayHasGaps => 'einzelne Tage entfernt';

  @override
  String holidayBanner(String name) {
    return '$name — Cheat Day, wird in Berichten nicht gezählt.';
  }

  @override
  String get holidayLoadError => 'Urlaub konnte nicht geladen werden';

  @override
  String get holidaySaveError => 'Urlaub konnte nicht gespeichert werden';

  @override
  String get holidayFromCalendar => 'Aus Kalender';

  @override
  String get holidayCalendarTitle => 'Kalendereintrag auswählen';

  @override
  String get holidayCalendarHint =>
      'Es werden nur ganztägige Einträge angezeigt. Die Daten lassen sich vor dem Speichern noch anpassen.';

  @override
  String get holidayCalendarEmpty =>
      'Keine ganztägigen Einträge in deinen Kalendern gefunden.';

  @override
  String get holidayCalendarDenied =>
      'Ohne Kalenderzugriff können die Einträge nicht gelesen werden. Du kannst ihn in den Systemeinstellungen erteilen.';

  @override
  String streakDays(int count) {
    return '$count-Tage-Streak';
  }

  @override
  String get streakStart => 'Starte heute deinen Streak!';

  @override
  String streakBestLabel(int count) {
    return 'Rekord: $count';
  }

  @override
  String get streakMilestoneTitle => 'Meilenstein erreicht!';

  @override
  String streakMilestoneBody(int count) {
    return 'Du hast einen $count-Tage-Streak geschafft. Weiter so!';
  }

  @override
  String get serverConfigButton => 'Serverkonfiguration';

  @override
  String get serverConfigTitle => 'Serverkonfiguration';

  @override
  String get serverConfigDescription =>
      'Für selbst gehostete Installationen können Sie die App auf Ihre eigenen Neon-PostgREST- und Auth-Endpunkte verweisen. Unverändert lassen, um den Standard-Server zu verwenden.';

  @override
  String get serverConfigDataApiUrl => 'PostgREST API-URL';

  @override
  String get serverConfigAuthBaseUrl => 'Auth-Basis-URL';

  @override
  String get serverConfigCustomActive =>
      'Eigener Server aktiv – es werden Ihre eigenen Endpunkte verwendet.';

  @override
  String get serverConfigReset => 'Auf Standardwerte zurücksetzen';

  @override
  String get feedbackTitle => 'Feedback senden';

  @override
  String get feedbackTooltip => 'Feedback senden';

  @override
  String get feedbackEarlyAccessNote =>
      'Du nutzt eine Early-Access-Version. Dein Feedback hilft uns, die App zu verbessern!';

  @override
  String get feedbackTypeLabel => 'Typ';

  @override
  String get feedbackTypeBug => 'Fehler';

  @override
  String get feedbackTypeFeature => 'Feature-Wunsch';

  @override
  String get feedbackTypeGeneral => 'Allgemein';

  @override
  String get feedbackRatingLabel => 'Bewertung (optional)';

  @override
  String get feedbackMessageLabel => 'Nachricht';

  @override
  String get feedbackMessageHint =>
      'Beschreibe den Fehler, deine Idee oder deine Erfahrung…';

  @override
  String get feedbackMessageTooShort => 'Bitte mindestens 10 Zeichen eingeben.';

  @override
  String get feedbackSubmit => 'Absenden';

  @override
  String get feedbackThankYou => 'Vielen Dank für dein Feedback!';

  @override
  String get reportsTitle => 'Berichte';

  @override
  String get reportsRangeWeek => 'Woche';

  @override
  String get reportsRangeMonth => 'Monat';

  @override
  String get reportsRangeYear => 'Jahr';

  @override
  String get reportsRangeAllTime => 'Gesamt';

  @override
  String get reportsSummary => 'Übersicht';

  @override
  String get reportsCalorieTrend => 'Kalorientrend';

  @override
  String get reportsMacroAverage => 'Ø Makronährstoffe';

  @override
  String get reportsWaterIntake => 'Wasseraufnahme';

  @override
  String get reportsBodyWeight => 'Körpergewicht';

  @override
  String get reportsMostEatenFoods => 'Top-Lebensmittel';

  @override
  String get reportsSortCalories => 'kcal';

  @override
  String get reportsSortCount => 'Häufigkeit';

  @override
  String get reportsSortWeight => 'Gewicht';

  @override
  String get reportsNoData => 'Keine Daten für diesen Zeitraum.';

  @override
  String get reportsAvgCalories => 'Ø tägl. Kalorien';

  @override
  String get reportsDaysTracked => 'Tage erfasst';

  @override
  String get reportsDaysOnTarget => 'Tage im Ziel';

  @override
  String get reportsAvgWater => 'Ø tägl. Wasser';

  @override
  String get reportsGoalLine => 'Ziel';

  @override
  String get reportsTargetWithBurn => 'Ziel + Verbrannt';

  @override
  String get reportsBodyFat => 'Körperfett %';

  @override
  String get reportsCaloriesBurned => 'Verbrannt';

  @override
  String get reportsConsumed => 'Aufgenommen';

  @override
  String get reportsBalance => 'Bilanz';

  @override
  String get reportsUpsellBasic => 'Verfügbar in der Cloud Edition';

  @override
  String get reportsUpsellPro => 'Verfügbar für Pro-Nutzer';

  @override
  String get reportsGear => 'Ausrüstung';

  @override
  String get reportsGearUnused => 'In diesem Zeitraum nicht genutzt';

  @override
  String reportsGearLifetime(Object km) {
    return '$km km gesamt';
  }

  @override
  String reportsGearWear(Object total, Object used) {
    return '$used von $total km gesamt';
  }

  @override
  String reportsGearWearOver(Object km, Object total) {
    return 'Verschleißbudget aufgebraucht — $km km gesamt (Budget $total km)';
  }

  @override
  String get reportsLoading => 'Berichte werden geladen…';

  @override
  String get reportsExportTooltip => 'Als CSV exportieren';

  @override
  String get calendarExportTooltip => 'Als Kalender exportieren (.ics)';

  @override
  String get calendarExportName => 'Dietry — Ernährung';

  @override
  String get calendarExportEmpty => 'In diesem Zeitraum wurde nichts erfasst.';

  @override
  String get reportsExportSuccess => 'Export erfolgreich';

  @override
  String reportsExportError(String error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String get macroOnlyMode => 'Nur Makros tracken (kein Kalorienziel)';

  @override
  String get proteinOnlyMode => 'Nur Eiweiß tracken';

  @override
  String caloriesTooMuch(String amount) {
    return '$amount zu viel';
  }

  @override
  String get shareProgressTitle => 'Teile deine Fortschritte';

  @override
  String get shareTabStreak => '🔥 Streak';

  @override
  String get shareTabDaily => '📊 Tägliche Ziele';

  @override
  String get shareButton => 'In sozialen Medien teilen';

  @override
  String get sharing => 'Wird geteilt...';

  @override
  String get shareHashtags => '#Dietry #ErnährungTracking #GesundesLeben';

  @override
  String shareStreakCaption(int days) {
    return '🔥 Ich bin bei $days Tagen Streak mit Dietry!';
  }

  @override
  String get streakDayText => 'Tag';

  @override
  String get shareStreakCaptionEnd => ' Tage Streak!';

  @override
  String get shareDailyCaption => '✅ Heute meine Ernährungsziele erreicht!';

  @override
  String get shareSuccessful => '✅ Erfolgreich geteilt!';

  @override
  String get shareFailed =>
      '❌ Teilen fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get logFood => 'Eintragen';

  @override
  String get nutritionInfo => 'Nährwertinfo';

  @override
  String get per100g => 'pro 100g';

  @override
  String get tags => 'Tags';

  @override
  String get addTag => 'Tag hinzufügen';

  @override
  String get tagHint => 'z.B. vegetarisch, vegan, roh...';

  @override
  String get filterByTag => 'Nach Tag filtern';

  @override
  String get manageTags => 'Tags verwalten';

  @override
  String get noTagsCreated => 'Du hast noch keine Tags erstellt.';

  @override
  String tagUsageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Auf $count Lebensmitteln',
      one: 'Auf 1 Lebensmittel',
      zero: 'Auf keinem Lebensmittel',
    );
    return '$_temp0';
  }

  @override
  String get deleteTagTitle => 'Tag löschen?';

  @override
  String deleteTagConfirm(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '\"$name\" wird endgültig gelöscht und von $count Lebensmitteln entfernt.',
      one: '\"$name\" wird endgültig gelöscht und von 1 Lebensmittel entfernt.',
      zero: '\"$name\" wird endgültig gelöscht.',
    );
    return '$_temp0 Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get tagDeleted => 'Tag gelöscht';

  @override
  String get tagDeleteFailed => 'Tag konnte nicht gelöscht werden';

  @override
  String get deleteGuestDataTitle => 'Gast-Daten löschen';

  @override
  String get deleteGuestDataConfirm =>
      'Alle deine Gast-Daten (Einträge, Ziele, Profil) werden gelöscht und können nicht wiederhergestellt werden. Fortfahren?';

  @override
  String get deleteGuestDataSuccess => '✅ Alle Gast-Daten gelöscht';

  @override
  String get migrationDialogTitle => 'Gast-Daten übernehmen?';

  @override
  String get migrationDialogContent =>
      'Du hattest bereits Einträge im Gast-Modus. Diese können auf deinen Account übertragen werden.';

  @override
  String get migrationTransfer => 'Übernehmen';

  @override
  String get migrationDiscard => 'Verwerfen';

  @override
  String migrationSuccess(int count) {
    return '✅ $count Einträge übertragen';
  }

  @override
  String get migrationError =>
      '⚠️ Fehler bei der Migration (Einträge können manuell übernommen werden)';

  @override
  String get upgradeProTitle => 'Dietry Pro';

  @override
  String get upgradeProReportsDescription =>
      'Erweiterte Analysen freischalten: Aktivitätsbilanz, Zieleinhaltung, Mahlzeiten-Timing und mehr.';

  @override
  String get upgradeProProfileDescription =>
      'Erhalte Zugang zu erweiterten Analysen, detaillierten Reports und allen Pro-Funktionen.';

  @override
  String get sortBy => 'Sortieren';

  @override
  String get sortAlphabetical => 'Alphabetisch';

  @override
  String get sortNewest => 'Neueste zuerst';

  @override
  String get sortRecentlyUsed => 'Zuletzt verwendet';

  @override
  String get searchMyFoodsHint => 'Meine Lebensmittel durchsuchen…';

  @override
  String noSearchResults(String query) {
    return 'Keine Ergebnisse für \"$query\"';
  }

  @override
  String get barcodeScanTitle => 'Barcode scannen';

  @override
  String get barcodeField => 'Barcode';

  @override
  String get barcodeHint => 'z.B. 4006381333931';

  @override
  String get barcodeScanHint => 'Barcode in den Rahmen halten';

  @override
  String get barcodeScanConfirm => 'Suchen';

  @override
  String get barcodeNotFound => 'Produkt nicht gefunden';

  @override
  String get barcodeNotFoundHint => 'Kein Produkt zu diesem Barcode gefunden.';

  @override
  String get barcodeCreateFood => 'Lebensmittel anlegen';

  @override
  String get barcodeCreatePrompt =>
      'Möchtest du ein neues Lebensmittel mit diesem Barcode anlegen? Die Nährwerte kannst du selbst eingeben oder vom Etikett scannen.';

  @override
  String get barcodeFoundOff => 'Bei Open Food Facts gefunden';

  @override
  String get barcodeImportOff => 'Nährwerte von Open Food Facts importieren?';

  @override
  String get barcodeImport => 'Importieren';

  @override
  String get searchFoodHint => 'Lebensmittel suchen…';

  @override
  String get clearSearch => 'Suche löschen';

  @override
  String get templates => 'Vorlagen';

  @override
  String get tabRecent => 'Zuletzt';

  @override
  String get tabFavorites => 'Favoriten';

  @override
  String get tabShortcuts => 'Kurzbefehle';

  @override
  String get noRecentEntries => 'Noch keine Einträge vorhanden.';

  @override
  String get recentTapHint =>
      'Tippen = sofort eintragen · Gedrückt halten = Menge anpassen';

  @override
  String get noFavorites =>
      'Noch keine Favoriten.\nMarkiere Lebensmittel in der Lebensmittel-Datenbank mit dem Stern-Symbol.';

  @override
  String get noShortcuts =>
      'Noch keine Kurzbefehle.\nTippe auf einen Eintrag unter „Zuletzt“ oder „Favoriten“ und wähle „Als Kurzbefehl speichern“.';

  @override
  String shortcutSaved(String label) {
    return 'Kurzbefehl „$label“ gespeichert';
  }

  @override
  String get shortcut => 'Kurzbefehl';

  @override
  String get macroProteinShort => 'P';

  @override
  String get macroFatShort => 'F';

  @override
  String get macroCarbsShort => 'K';

  @override
  String get portion => 'Portion';

  @override
  String get portions => 'Portionen';

  @override
  String get scanNutritionLabel => 'Nährwertetikett scannen';

  @override
  String get suggestionsHint => 'Häufig auch:';

  @override
  String get shortOnProtein => 'Zu wenig Eiweiß:';

  @override
  String get shortOnCarbs => 'Zu wenig Kohlenhydrate:';

  @override
  String get shortOnFat => 'Zu wenig Fett:';

  @override
  String get searchActivityHint => 'Aktivitäten suchen…';

  @override
  String get noRecentActivities => 'Noch keine Aktivitäten vorhanden.';

  @override
  String get noFavoriteActivities =>
      'Noch keine Lieblings-Aktivitäten.\nMarkiere Aktivitäten in der Datenbank mit dem Stern-Symbol.';

  @override
  String get noActivityShortcuts =>
      'Noch keine Kurzbefehle.\nTippe auf einen Eintrag unter „Zuletzt“ oder „Favoriten“ und wähle „Als Kurzbefehl speichern“.';

  @override
  String activityAdded(String name) {
    return '„$name\" hinzugefügt';
  }

  @override
  String get durationMinutes => 'Dauer (Min)';

  @override
  String get noKcalEstimate => 'Gewicht setzen für kcal-Schätzung';

  @override
  String get tutorialSkip => 'Überspringen';

  @override
  String get tutorialNext => 'Weiter';

  @override
  String get tutorialDone => 'Verstanden';

  @override
  String get tutorialOverviewTitle => 'Deine Tagesübersicht';

  @override
  String get tutorialOverviewBody =>
      'Sieh Kalorien, Makros und Wasser auf einen Blick und wechsle zwischen den Tagen.';

  @override
  String get tutorialFoodTitle => 'Mahlzeiten erfassen';

  @override
  String get tutorialFoodBody =>
      'Trag hier alles ein, was du isst – Lebensmittel suchen, Etiketten scannen oder frühere Mahlzeiten wiederholen.';

  @override
  String get tutorialActivitiesTitle => 'Aktivitäten erfassen';

  @override
  String get tutorialActivitiesBody =>
      'Erfasse Sport und Bewegung, um sie in deine Tagesbilanz einzurechnen.';

  @override
  String get tutorialReportsTitle => 'Deinen Fortschritt sehen';

  @override
  String get tutorialReportsBody =>
      'Diagramme und Trends zeigen, wie sich deine Ernährung über die Zeit entwickelt.';

  @override
  String get tutorialAddTitle => 'Eintrag hinzufügen';

  @override
  String get tutorialAddBody =>
      'Tippe jederzeit auf das +, um schnell eine Mahlzeit zu erfassen.';

  @override
  String get replayTutorialTitle => 'Tutorial erneut anzeigen';

  @override
  String get replayTutorialSubtitle => 'Die kurze App-Tour wiederholen';

  @override
  String get estimateLabel => 'Wie sicher?';

  @override
  String get estimateNone => 'Genau';

  @override
  String get estimateLow => 'Ziemlich sicher';

  @override
  String get estimateMedium => 'Ungefähr';

  @override
  String get estimateHigh => 'Geschätzt';

  @override
  String get describeMealTitle => 'Mahlzeit beschreiben';

  @override
  String get describeMealIntro =>
      'Beschreibe, was du gegessen hast – wir schlagen passende Einträge vor. Sie werden als Schätzung erfasst.';

  @override
  String get describeMealHint =>
      'z. B. Reis mit Paprika und Erbsen, zwei Teller';

  @override
  String get describeMealSuggest => 'Vorschläge erstellen';

  @override
  String get describeMealNoMatch => 'Kein Treffer';

  @override
  String get describeMealEmpty => 'Nichts erkannt – nenne die Lebensmittel.';

  @override
  String get describeMealAddAll => 'Zum Tagebuch hinzufügen';

  @override
  String get describeMealCreateFood => 'Neu anlegen';

  @override
  String get describeMealVoice => 'Sprechen';

  @override
  String get voiceUnavailable =>
      'Spracheingabe ist auf diesem Gerät nicht verfügbar.';

  @override
  String get aiMealTitle => 'KI-Mahlzeitenerkennung';

  @override
  String get aiMealDescription =>
      'Wandelt deine Beschreibung mit einem privaten Modell direkt auf dem Gerät in Einträge um (Beta).';

  @override
  String get aiMealEnable => 'Aktivieren (~230 MB)';

  @override
  String get aiMealDownloading => 'Wird geladen …';

  @override
  String get aiMealReady => 'Bereit';

  @override
  String get aiMealRemove => 'Entfernen';

  @override
  String get aiModelDownloadFailed =>
      'Download fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String estimateProbUnderGoal(int pct) {
    return '≈ $pct% unter deinem Ziel';
  }

  @override
  String get gearTitle => 'Ausrüstung';

  @override
  String get gearAdd => 'Ausrüstung hinzufügen';

  @override
  String get gearEdit => 'Ausrüstung bearbeiten';

  @override
  String get gearEmpty =>
      'Noch keine Ausrüstung. Lege ein Paar Laufschuhe oder ein Rad an, um Kilometer und Zeit dafür zu sammeln.';

  @override
  String get gearNameLabel => 'Name';

  @override
  String get gearNameHint => 'z. B. Nike Pegasus 41';

  @override
  String get gearCategory => 'Kategorie';

  @override
  String get gearCategoryShoes => 'Schuhe';

  @override
  String get gearCategoryBike => 'Fahrrad';

  @override
  String get gearCategoryOther => 'Sonstiges';

  @override
  String get gearDefaultActivity => 'Automatisch zuordnen bei';

  @override
  String get gearDefaultActivityHelp =>
      'Importierte Workouts dieses Typs bekommen diese Ausrüstung automatisch.';

  @override
  String get gearInitialDistance => 'Vorhandene Distanz (optional)';

  @override
  String get gearInitialDistanceHelp =>
      'Kilometer, die schon vor dem Tracking darauf waren.';

  @override
  String get gearRetireAt => 'Austauschen bei (optional)';

  @override
  String get gearRetireAtHelp => 'Laufschuhe halten typischerweise 600–800 km.';

  @override
  String get gearRetired => 'Ausgemustert';

  @override
  String get gearRetire => 'Ausmustern';

  @override
  String get gearUnretire => 'Wieder aktivieren';

  @override
  String get gearNone => 'Keine';

  @override
  String get gearFieldLabel => 'Ausrüstung (optional)';

  @override
  String gearStats(String km, String hours, int count) {
    return '$km km · $hours h · $count Aktivitäten';
  }

  @override
  String gearWearBudget(String used, String total) {
    return '$used von $total km';
  }

  @override
  String get gearDeleteTitle => 'Ausrüstung löschen?';

  @override
  String get gearDeleteMessage =>
      'Die damit erfassten Aktivitäten bleiben erhalten, verlieren aber die Zuordnung.';

  @override
  String get gearOfflineHint =>
      'Ausrüstung kann offline nicht geändert werden.';

  @override
  String get describeMealApproximate => 'ungefähr';

  @override
  String get describeMealSubstituteHint =>
      'Dieses Lebensmittel wurde nicht gefunden. Das Modell hat einen ähnlichen Ersatz vorgeschlagen — bitte prüfen.';

  @override
  String get gearAssignPrompt => 'Welche Ausrüstung?';

  @override
  String get activityLabel => 'Aktivität';

  @override
  String get activityVisibilityLegend =>
      '🌍 öffentlich  🕐 ausstehend  👤 privat';

  @override
  String get startTime => 'Startzeit';

  @override
  String get duration => 'Dauer';

  @override
  String get minutes => 'Minuten';

  @override
  String get durationHelp => 'Wie lange war die Aktivität?';

  @override
  String get caloriesOptional => 'Kalorien (optional)';

  @override
  String autoEstimatedWeight(String weight) {
    return 'Wird automatisch geschätzt ($weight kg)';
  }

  @override
  String get estimatedBurnedCalories => 'Geschätzte verbrannte Kalorien';

  @override
  String get distanceOptional => 'Distanz (optional)';

  @override
  String get distanceCovered => 'Zurückgelegte Distanz';

  @override
  String get activityNotesHint => 'z.B. Ort, Intensität, Besonderheiten...';

  @override
  String totalForAmount(String amount) {
    return 'Gesamt für $amount:';
  }

  @override
  String get manageDatabase => 'Datenbank verwalten';

  @override
  String get searchFood => 'Lebensmittel suchen';

  @override
  String get noResults => 'Keine Ergebnisse';

  @override
  String get searchWaking => 'Datenbank wird geweckt …';

  @override
  String get searchUnreachable => 'Die Datenbank ist gerade nicht erreichbar.';

  @override
  String get searchRetry => 'Erneut versuchen';

  @override
  String get options => 'Optionen';

  @override
  String resultsCount(int count) {
    return '$count Ergebnisse';
  }

  @override
  String get addToDbTip => 'Tipp: Zur Datenbank hinzufügen';

  @override
  String get addToDbTipBody =>
      'Nach dem Ausfüllen kannst du dieses Lebensmittel für die Zukunft speichern!';

  @override
  String get enterName => 'Bitte Name eingeben';

  @override
  String get enterAmount => 'Bitte Menge eingeben';

  @override
  String get invalidAmount => 'Ungültige Menge';

  @override
  String get enterNutritionPer100 =>
      'Alle Nährwerte pro 100g bzw. 100ml angeben';

  @override
  String get nutritionalValues => 'Nährwerte';

  @override
  String get optionalSection => 'Optional';

  @override
  String get saveFoodForFuture =>
      'Speichere dieses Lebensmittel für zukünftige Verwendung';

  @override
  String get activityTotal => 'Gesamt';

  @override
  String measuredOn(String date) {
    return 'Gemessen am: $date';
  }

  @override
  String get quickEstimate => 'Schätzen';

  @override
  String get quickEstimateTitle => 'Schnelle Schätzung';

  @override
  String get quickEstimateHint =>
      'Nur ein Log-Eintrag — deine Lebensmittel-Datenbank bleibt unberührt.';

  @override
  String get quickEstimateBasisTotal => 'Gesamt';

  @override
  String get quickEstimateBasisPer100 => 'Pro 100';

  @override
  String get quickEstimateWeightOptional => 'Gewicht (optional)';

  @override
  String get quickEstimateNeedsValue => 'Mindestens einen Nährwert angeben';

  @override
  String quickEstimateLogQuery(String query) {
    return '\"$query\" schätzen';
  }

  @override
  String get entryToFoodUpdate => 'Auch im Lebensmittel korrigieren';

  @override
  String entryToFoodUpdateSubtitle(String name) {
    return '\"$name\" übernimmt diese Werte pro 100.';
  }

  @override
  String get entryToFoodCopy => 'Korrigierte Kopie speichern';

  @override
  String entryToFoodCopySubtitle(String name) {
    return '\"$name\" gehört dir nicht. Dieser Eintrag zeigt danach auf deine Kopie.';
  }

  @override
  String get entryToFoodCreate => 'Zu meinen Lebensmitteln hinzufügen';

  @override
  String get entryToFoodCreateSubtitle =>
      'Legt ein Lebensmittel aus diesen Werten pro 100 an und verknüpft diesen Eintrag damit.';

  @override
  String get entryToFoodUpdated => 'Lebensmittel aktualisiert';

  @override
  String entryToFoodCreated(String name) {
    return '\"$name\" zu deinen Lebensmitteln hinzugefügt';
  }

  @override
  String get entryToFoodMicrosNote =>
      'Mikronährstoffe werden nicht übertragen.';

  @override
  String get exerciseCreditTitle => 'Sport-Anrechnung';

  @override
  String get exerciseCreditSubtitle =>
      'Wie viel von verbrannten Kalorien auf dein Tagesbudget angerechnet wird.';

  @override
  String get exerciseCreditExplainer =>
      'Verbrannte Kalorien sind eine Schätzung – und ein Teil davon steckt schon in deinem Ziel, wenn dieses aus einem Aktivitätslevel berechnet wurde. Dazu spart der Körper einen Teil des Mehrverbrauchs an anderer Stelle wieder ein. Ein Faktor unter 100 % rechnet das ein.';

  @override
  String get exerciseCreditFieldLabel => 'Anteil der verbrannten Kalorien (%)';

  @override
  String get exerciseCreditFieldHelper =>
      '0 = Training zählt gar nicht, 100 = jede Kalorie zählt.';

  @override
  String get exerciseCreditInvalid =>
      'Bitte einen Wert zwischen 0 und 200 eingeben';

  @override
  String get exerciseCreditFull => 'Alles (100 %)';

  @override
  String exerciseCreditUseDefault(String value) {
    return 'Standard verwenden ($value)';
  }

  @override
  String exerciseCreditFollowDay(String value) {
    return 'Dem Tag folgen ($value)';
  }

  @override
  String get exerciseCreditDayTitle => 'Anrechnung an diesem Tag';

  @override
  String exerciseCreditDayFromProfile(String value) {
    return '$value · dein Standard';
  }

  @override
  String exerciseCreditDayOwn(String value) {
    return '$value · nur an diesem Tag';
  }

  @override
  String get exerciseCreditActivityTitle => 'Anrechnung dieser Aktivität';

  @override
  String exerciseCreditActivityOwn(String value) {
    return '$value · nur diese Aktivität';
  }

  @override
  String get exerciseCreditSaveFailed =>
      'Die Sport-Anrechnung konnte nicht gespeichert werden';

  @override
  String caloriesCreditedOf(String credited, String burned) {
    return '$credited von $burned kcal';
  }

  @override
  String exerciseCreditOfBurned(String burned) {
    return 'von $burned kcal';
  }

  @override
  String get editDone => 'Fertig';

  @override
  String get editDiscardedInvalid =>
      'Ungültige Eingabe — der bisherige Wert bleibt';

  @override
  String get foodImageNone => 'Kein Bild';

  @override
  String get foodImagePick => 'Bild wählen';

  @override
  String get foodImageUploaded => 'Bild hochgeladen';

  @override
  String get foodImageDeleted => 'Bild gelöscht';

  @override
  String get foodImageUploadFailed => 'Bild konnte nicht hochgeladen werden';

  @override
  String get foodImageDeleteFailed => 'Bild konnte nicht gelöscht werden';

  @override
  String get foodImageReadFailed => 'Die Bilddatei konnte nicht gelesen werden';

  @override
  String get foodImagePickFailed => 'Das Bild konnte nicht geladen werden';

  @override
  String get foodImagePickUnavailableLinux =>
      'Bilderauswahl unter Linux nicht verfügbar. Bitte stelle sicher, dass ein Standard-Dateimanager installiert ist.';
}
