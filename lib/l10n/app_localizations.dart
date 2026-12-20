import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es')
  ];

  /// No description provided for @appTitle.
  ///
  /// In de, this message translates to:
  /// **'Dietry'**
  String get appTitle;

  /// No description provided for @overviewTitle.
  ///
  /// In de, this message translates to:
  /// **'Übersicht'**
  String get overviewTitle;

  /// No description provided for @addFoodTitle.
  ///
  /// In de, this message translates to:
  /// **'Eintragen'**
  String get addFoodTitle;

  /// No description provided for @nutrientCalories.
  ///
  /// In de, this message translates to:
  /// **'Kalorien'**
  String get nutrientCalories;

  /// No description provided for @nutrientProtein.
  ///
  /// In de, this message translates to:
  /// **'Eiweiß'**
  String get nutrientProtein;

  /// No description provided for @nutrientFat.
  ///
  /// In de, this message translates to:
  /// **'Fett'**
  String get nutrientFat;

  /// No description provided for @nutrientCarbs.
  ///
  /// In de, this message translates to:
  /// **'Kohlenhydrate'**
  String get nutrientCarbs;

  /// No description provided for @nutrientFiber.
  ///
  /// In de, this message translates to:
  /// **'Ballaststoffe'**
  String get nutrientFiber;

  /// No description provided for @nutrientSugar.
  ///
  /// In de, this message translates to:
  /// **'Zucker'**
  String get nutrientSugar;

  /// No description provided for @nutrientSalt.
  ///
  /// In de, this message translates to:
  /// **'Salz'**
  String get nutrientSalt;

  /// No description provided for @nutrientSaturatedFat.
  ///
  /// In de, this message translates to:
  /// **'Gesättigte Fettsäuren'**
  String get nutrientSaturatedFat;

  /// No description provided for @ofWhichCarbs.
  ///
  /// In de, this message translates to:
  /// **'davon Zucker'**
  String get ofWhichCarbs;

  /// No description provided for @ofWhichFat.
  ///
  /// In de, this message translates to:
  /// **'davon gesättigt'**
  String get ofWhichFat;

  /// No description provided for @satFatExceedsFat.
  ///
  /// In de, this message translates to:
  /// **'Darf das Gesamtfett nicht übersteigen'**
  String get satFatExceedsFat;

  /// No description provided for @goal.
  ///
  /// In de, this message translates to:
  /// **'Ziel'**
  String get goal;

  /// No description provided for @consumed.
  ///
  /// In de, this message translates to:
  /// **'Verbraucht'**
  String get consumed;

  /// No description provided for @remaining.
  ///
  /// In de, this message translates to:
  /// **'Verbleibend'**
  String get remaining;

  /// No description provided for @goalReached.
  ///
  /// In de, this message translates to:
  /// **'Ziel erreicht'**
  String get goalReached;

  /// No description provided for @today.
  ///
  /// In de, this message translates to:
  /// **'Heute'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In de, this message translates to:
  /// **'Gestern'**
  String get yesterday;

  /// No description provided for @tomorrow.
  ///
  /// In de, this message translates to:
  /// **'Morgen'**
  String get tomorrow;

  /// No description provided for @moveOrCopy.
  ///
  /// In de, this message translates to:
  /// **'Verschieben oder kopieren'**
  String get moveOrCopy;

  /// No description provided for @copy.
  ///
  /// In de, this message translates to:
  /// **'Kopieren'**
  String get copy;

  /// No description provided for @move.
  ///
  /// In de, this message translates to:
  /// **'Verschieben'**
  String get move;

  /// No description provided for @pickDate.
  ///
  /// In de, this message translates to:
  /// **'Datum wählen…'**
  String get pickDate;

  /// No description provided for @daySectionLabel.
  ///
  /// In de, this message translates to:
  /// **'Tag'**
  String get daySectionLabel;

  /// No description provided for @mealSectionLabel.
  ///
  /// In de, this message translates to:
  /// **'Mahlzeit'**
  String get mealSectionLabel;

  /// No description provided for @entryCopied.
  ///
  /// In de, this message translates to:
  /// **'Eintrag kopiert'**
  String get entryCopied;

  /// No description provided for @entryMoved.
  ///
  /// In de, this message translates to:
  /// **'Eintrag verschoben'**
  String get entryMoved;

  /// No description provided for @activityCopied.
  ///
  /// In de, this message translates to:
  /// **'Aktivität kopiert'**
  String get activityCopied;

  /// No description provided for @activityMoved.
  ///
  /// In de, this message translates to:
  /// **'Aktivität verschoben'**
  String get activityMoved;

  /// No description provided for @cancel.
  ///
  /// In de, this message translates to:
  /// **'Abbrechen'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In de, this message translates to:
  /// **'Speichern'**
  String get save;

  /// No description provided for @saving.
  ///
  /// In de, this message translates to:
  /// **'Speichere...'**
  String get saving;

  /// No description provided for @delete.
  ///
  /// In de, this message translates to:
  /// **'Löschen'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In de, this message translates to:
  /// **'Bearbeiten'**
  String get edit;

  /// No description provided for @add.
  ///
  /// In de, this message translates to:
  /// **'Hinzufügen'**
  String get add;

  /// No description provided for @requiredField.
  ///
  /// In de, this message translates to:
  /// **'Erforderlich'**
  String get requiredField;

  /// No description provided for @errorPrefix.
  ///
  /// In de, this message translates to:
  /// **'Fehler: {error}'**
  String errorPrefix(String error);

  /// No description provided for @previousDay.
  ///
  /// In de, this message translates to:
  /// **'Vorheriger Tag'**
  String get previousDay;

  /// No description provided for @nextDay.
  ///
  /// In de, this message translates to:
  /// **'Nächster Tag'**
  String get nextDay;

  /// No description provided for @loading.
  ///
  /// In de, this message translates to:
  /// **'Lade Daten...'**
  String get loading;

  /// No description provided for @navOverview.
  ///
  /// In de, this message translates to:
  /// **'Übersicht'**
  String get navOverview;

  /// No description provided for @navEntries.
  ///
  /// In de, this message translates to:
  /// **'Einträge'**
  String get navEntries;

  /// No description provided for @navActivities.
  ///
  /// In de, this message translates to:
  /// **'Aktivitäten'**
  String get navActivities;

  /// No description provided for @navReports.
  ///
  /// In de, this message translates to:
  /// **'Berichte'**
  String get navReports;

  /// No description provided for @mealBreakfast.
  ///
  /// In de, this message translates to:
  /// **'Frühstück'**
  String get mealBreakfast;

  /// No description provided for @mealLunch.
  ///
  /// In de, this message translates to:
  /// **'Mittagessen'**
  String get mealLunch;

  /// No description provided for @mealDinner.
  ///
  /// In de, this message translates to:
  /// **'Abendessen'**
  String get mealDinner;

  /// No description provided for @mealSnack.
  ///
  /// In de, this message translates to:
  /// **'Snack'**
  String get mealSnack;

  /// No description provided for @genderMale.
  ///
  /// In de, this message translates to:
  /// **'Männlich'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In de, this message translates to:
  /// **'Weiblich'**
  String get genderFemale;

  /// No description provided for @activityLevelSedentary.
  ///
  /// In de, this message translates to:
  /// **'Wenig Bewegung (Bürojob)'**
  String get activityLevelSedentary;

  /// No description provided for @activityLevelLight.
  ///
  /// In de, this message translates to:
  /// **'Leicht aktiv (1-3x/Woche Sport)'**
  String get activityLevelLight;

  /// No description provided for @activityLevelModerate.
  ///
  /// In de, this message translates to:
  /// **'Moderat aktiv (3-5x/Woche Sport)'**
  String get activityLevelModerate;

  /// No description provided for @activityLevelActive.
  ///
  /// In de, this message translates to:
  /// **'Sehr aktiv (6-7x/Woche Sport)'**
  String get activityLevelActive;

  /// No description provided for @activityLevelVeryActive.
  ///
  /// In de, this message translates to:
  /// **'Extrem aktiv (2x täglich Training)'**
  String get activityLevelVeryActive;

  /// No description provided for @activityDailySedentary.
  ///
  /// In de, this message translates to:
  /// **'Überwiegend sitzend (z. B. Büro)'**
  String get activityDailySedentary;

  /// No description provided for @activityDailyLight.
  ///
  /// In de, this message translates to:
  /// **'Teils stehend oder gehend'**
  String get activityDailyLight;

  /// No description provided for @activityDailyModerate.
  ///
  /// In de, this message translates to:
  /// **'Viel auf den Beinen (z. B. Pflege, Gastronomie)'**
  String get activityDailyModerate;

  /// No description provided for @activityDailyActive.
  ///
  /// In de, this message translates to:
  /// **'Körperliche Arbeit (z. B. Handwerk)'**
  String get activityDailyActive;

  /// No description provided for @activityDailyVeryActive.
  ///
  /// In de, this message translates to:
  /// **'Schwere körperliche Arbeit (z. B. Bau)'**
  String get activityDailyVeryActive;

  /// No description provided for @weightGoalLose.
  ///
  /// In de, this message translates to:
  /// **'Abnehmen (0.5 kg/Woche)'**
  String get weightGoalLose;

  /// No description provided for @weightGoalMaintain.
  ///
  /// In de, this message translates to:
  /// **'Gewicht halten'**
  String get weightGoalMaintain;

  /// No description provided for @weightGoalGain.
  ///
  /// In de, this message translates to:
  /// **'Zunehmen (Muskelaufbau)'**
  String get weightGoalGain;

  /// No description provided for @caloriesBurned.
  ///
  /// In de, this message translates to:
  /// **'Verbrannt'**
  String get caloriesBurned;

  /// No description provided for @netCalories.
  ///
  /// In de, this message translates to:
  /// **'Netto'**
  String get netCalories;

  /// No description provided for @date.
  ///
  /// In de, this message translates to:
  /// **'Datum'**
  String get date;

  /// No description provided for @noGoalTitle.
  ///
  /// In de, this message translates to:
  /// **'Kein Ernährungsziel'**
  String get noGoalTitle;

  /// No description provided for @noGoalMessage.
  ///
  /// In de, this message translates to:
  /// **'Erstelle dein erstes Ernährungsziel, um deine Fortschritte zu tracken.'**
  String get noGoalMessage;

  /// No description provided for @createGoal.
  ///
  /// In de, this message translates to:
  /// **'Ernährungsziel erstellen'**
  String get createGoal;

  /// No description provided for @entriesTitle.
  ///
  /// In de, this message translates to:
  /// **'Einträge'**
  String get entriesTitle;

  /// No description provided for @entriesEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Einträge'**
  String get entriesEmpty;

  /// No description provided for @entriesEmptyHint.
  ///
  /// In de, this message translates to:
  /// **'Füge deine erste Mahlzeit hinzu!'**
  String get entriesEmptyHint;

  /// No description provided for @deleteEntryTitle.
  ///
  /// In de, this message translates to:
  /// **'Eintrag löschen?'**
  String get deleteEntryTitle;

  /// No description provided for @deleteEntryConfirm.
  ///
  /// In de, this message translates to:
  /// **'Möchtest du \"{name}\" wirklich löschen?'**
  String deleteEntryConfirm(String name);

  /// No description provided for @entryDeleted.
  ///
  /// In de, this message translates to:
  /// **'Eintrag gelöscht'**
  String get entryDeleted;

  /// No description provided for @mealTemplateReplaceTitle.
  ///
  /// In de, this message translates to:
  /// **'Einträge ersetzen?'**
  String get mealTemplateReplaceTitle;

  /// No description provided for @mealTemplateReplaceBody.
  ///
  /// In de, this message translates to:
  /// **'{count} Einträge werden zu einer Portion \"{name}\". Die Nährwerte des Tages ändern sich dadurch nicht.'**
  String mealTemplateReplaceBody(int count, String name);

  /// No description provided for @mealTemplateReplaceConfirm.
  ///
  /// In de, this message translates to:
  /// **'Ersetzen'**
  String get mealTemplateReplaceConfirm;

  /// No description provided for @mealTemplateReplaceKeep.
  ///
  /// In de, this message translates to:
  /// **'Behalten'**
  String get mealTemplateReplaceKeep;

  /// No description provided for @mealTemplateReplaced.
  ///
  /// In de, this message translates to:
  /// **'Einträge durch die Vorlage ersetzt'**
  String get mealTemplateReplaced;

  /// No description provided for @mealTemplateFromEntries.
  ///
  /// In de, this message translates to:
  /// **'Als Vorlage speichern'**
  String get mealTemplateFromEntries;

  /// No description provided for @mealTemplateFromEntriesTooltip.
  ///
  /// In de, this message translates to:
  /// **'Einträge auswählen und als Mahlzeiten-Vorlage speichern'**
  String get mealTemplateFromEntriesTooltip;

  /// No description provided for @mealTemplateSelectionCount.
  ///
  /// In de, this message translates to:
  /// **'{count} ausgewählt'**
  String mealTemplateSelectionCount(int count);

  /// No description provided for @mealTemplateSelectionEmpty.
  ///
  /// In de, this message translates to:
  /// **'Nichts ausgewählt'**
  String get mealTemplateSelectionEmpty;

  /// No description provided for @repeatYesterdaysMeal.
  ///
  /// In de, this message translates to:
  /// **'{meal} von gestern wiederholen'**
  String repeatYesterdaysMeal(String meal);

  /// No description provided for @repeatTodaysMeal.
  ///
  /// In de, this message translates to:
  /// **'{meal} von heute wiederholen'**
  String repeatTodaysMeal(String meal);

  /// No description provided for @repeatSelectTitle.
  ///
  /// In de, this message translates to:
  /// **'Einträge zum Wiederholen auswählen'**
  String get repeatSelectTitle;

  /// No description provided for @repeatSelectedCount.
  ///
  /// In de, this message translates to:
  /// **'{count} wiederholen'**
  String repeatSelectedCount(int count);

  /// No description provided for @selectAll.
  ///
  /// In de, this message translates to:
  /// **'Alle auswählen'**
  String get selectAll;

  /// No description provided for @deselectAll.
  ///
  /// In de, this message translates to:
  /// **'Alle abwählen'**
  String get deselectAll;

  /// No description provided for @myFoods.
  ///
  /// In de, this message translates to:
  /// **'Meine Lebensmittel'**
  String get myFoods;

  /// No description provided for @addEntry.
  ///
  /// In de, this message translates to:
  /// **'Eintragen'**
  String get addEntry;

  /// No description provided for @mealTemplates.
  ///
  /// In de, this message translates to:
  /// **'Mahlzeiten-Vorlagen'**
  String get mealTemplates;

  /// No description provided for @activitiesTitle.
  ///
  /// In de, this message translates to:
  /// **'Aktivitäten'**
  String get activitiesTitle;

  /// No description provided for @activitiesEmpty.
  ///
  /// In de, this message translates to:
  /// **'Keine Aktivitäten'**
  String get activitiesEmpty;

  /// No description provided for @activitiesEmptyHint.
  ///
  /// In de, this message translates to:
  /// **'Füge deine erste Aktivität hinzu!'**
  String get activitiesEmptyHint;

  /// No description provided for @deleteActivityTitle.
  ///
  /// In de, this message translates to:
  /// **'Aktivität löschen?'**
  String get deleteActivityTitle;

  /// No description provided for @deleteActivityConfirm.
  ///
  /// In de, this message translates to:
  /// **'Möchtest du \"{name}\" wirklich löschen?'**
  String deleteActivityConfirm(String name);

  /// No description provided for @activityDeleted.
  ///
  /// In de, this message translates to:
  /// **'Aktivität gelöscht'**
  String get activityDeleted;

  /// No description provided for @addActivity.
  ///
  /// In de, this message translates to:
  /// **'Aktivität hinzufügen'**
  String get addActivity;

  /// No description provided for @myActivities.
  ///
  /// In de, this message translates to:
  /// **'Meine Aktivitäten'**
  String get myActivities;

  /// No description provided for @activityQuickAdd.
  ///
  /// In de, this message translates to:
  /// **'Aktivität schnell hinzufügen'**
  String get activityQuickAdd;

  /// No description provided for @importHealthConnect.
  ///
  /// In de, this message translates to:
  /// **'Aus {healthApp} importieren'**
  String importHealthConnect(String healthApp);

  /// No description provided for @healthConnectImporting.
  ///
  /// In de, this message translates to:
  /// **'Importiere Aktivitäten...'**
  String get healthConnectImporting;

  /// No description provided for @healthConnectNoResults.
  ///
  /// In de, this message translates to:
  /// **'Keine neuen Aktivitäten gefunden'**
  String get healthConnectNoResults;

  /// No description provided for @healthConnectSuccess.
  ///
  /// In de, this message translates to:
  /// **'{count} Aktivitäten importiert'**
  String healthConnectSuccess(int count);

  /// No description provided for @healthConnectError.
  ///
  /// In de, this message translates to:
  /// **'Import fehlgeschlagen: {error}'**
  String healthConnectError(String error);

  /// No description provided for @healthConnectUnavailable.
  ///
  /// In de, this message translates to:
  /// **'{healthApp} ist auf diesem Gerät nicht verfügbar'**
  String healthConnectUnavailable(String healthApp);

  /// No description provided for @healthConnectSuccessBody.
  ///
  /// In de, this message translates to:
  /// **'{count} Messwerte importiert'**
  String healthConnectSuccessBody(int count);

  /// No description provided for @healthConnectImportingBody.
  ///
  /// In de, this message translates to:
  /// **'Importiere Messwerte...'**
  String get healthConnectImportingBody;

  /// No description provided for @healthConnectNoResultsBody.
  ///
  /// In de, this message translates to:
  /// **'Keine neuen Messwerte gefunden'**
  String get healthConnectNoResultsBody;

  /// No description provided for @dataSourcesTitle.
  ///
  /// In de, this message translates to:
  /// **'Datenquellen'**
  String get dataSourcesTitle;

  /// No description provided for @healthConnectToggleTitle.
  ///
  /// In de, this message translates to:
  /// **'{healthApp} Import'**
  String healthConnectToggleTitle(String healthApp);

  /// No description provided for @healthConnectToggleSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Holt beim Aktualisieren Aktivitäten und Körperdaten.'**
  String get healthConnectToggleSubtitle;

  /// No description provided for @addFoodScreenTitle.
  ///
  /// In de, this message translates to:
  /// **'Lebensmittel eintragen'**
  String get addFoodScreenTitle;

  /// No description provided for @searchHint.
  ///
  /// In de, this message translates to:
  /// **'z.B. Apfel, Reis, Hähnchen...'**
  String get searchHint;

  /// No description provided for @onlineSearch.
  ///
  /// In de, this message translates to:
  /// **'Online-Suche'**
  String get onlineSearch;

  /// No description provided for @myDatabase.
  ///
  /// In de, this message translates to:
  /// **'Meine Datenbank'**
  String get myDatabase;

  /// No description provided for @amount.
  ///
  /// In de, this message translates to:
  /// **'Menge'**
  String get amount;

  /// No description provided for @unit.
  ///
  /// In de, this message translates to:
  /// **'Einheit'**
  String get unit;

  /// No description provided for @cookedCalibrateTitle.
  ///
  /// In de, this message translates to:
  /// **'Kochfaktor messen'**
  String get cookedCalibrateTitle;

  /// No description provided for @cookedCalibrateIntro.
  ///
  /// In de, this message translates to:
  /// **'Wie viel wird aus diesem Lebensmittel beim Kochen? Einmal messen — danach wird dein eigener Faktor verwendet.'**
  String get cookedCalibrateIntro;

  /// No description provided for @cookedCalibrateRaw.
  ///
  /// In de, this message translates to:
  /// **'Roh/trocken gewogen (g)'**
  String get cookedCalibrateRaw;

  /// No description provided for @cookedCalibrateCooked.
  ///
  /// In de, this message translates to:
  /// **'Gekocht gewogen (g)'**
  String get cookedCalibrateCooked;

  /// No description provided for @cookedCalibrateResult.
  ///
  /// In de, this message translates to:
  /// **'Faktor {factor} (Standard: {fallback})'**
  String cookedCalibrateResult(String factor, String fallback);

  /// No description provided for @cookedCalibrateOpen.
  ///
  /// In de, this message translates to:
  /// **'Kochfaktor messen…'**
  String get cookedCalibrateOpen;

  /// No description provided for @cookedCalibrateSaved.
  ///
  /// In de, this message translates to:
  /// **'Kochfaktor gespeichert'**
  String get cookedCalibrateSaved;

  /// No description provided for @cookedCalibrateFailed.
  ///
  /// In de, this message translates to:
  /// **'Kochfaktor konnte nicht gespeichert werden'**
  String get cookedCalibrateFailed;

  /// No description provided for @cookedCalibrateReset.
  ///
  /// In de, this message translates to:
  /// **'Auf Standard zurücksetzen'**
  String get cookedCalibrateReset;

  /// No description provided for @cookedFactorOwn.
  ///
  /// In de, this message translates to:
  /// **'dein Faktor'**
  String get cookedFactorOwn;

  /// No description provided for @cookedNudgeText.
  ///
  /// In de, this message translates to:
  /// **'Die Nährwerte gelten für die rohe/trockene Ware.'**
  String get cookedNudgeText;

  /// No description provided for @cookedNudgeAction.
  ///
  /// In de, this message translates to:
  /// **'Gekocht gewogen?'**
  String get cookedNudgeAction;

  /// No description provided for @unitGramsRaw.
  ///
  /// In de, this message translates to:
  /// **'g (roh/trocken)'**
  String get unitGramsRaw;

  /// No description provided for @unitGramsCooked.
  ///
  /// In de, this message translates to:
  /// **'g (gekocht)'**
  String get unitGramsCooked;

  /// No description provided for @cookedHintRaw.
  ///
  /// In de, this message translates to:
  /// **'≈ {grams} g roh'**
  String cookedHintRaw(String grams);

  /// No description provided for @mealType.
  ///
  /// In de, this message translates to:
  /// **'Mahlzeit'**
  String get mealType;

  /// No description provided for @manualEntry.
  ///
  /// In de, this message translates to:
  /// **'Manuell'**
  String get manualEntry;

  /// No description provided for @useFood.
  ///
  /// In de, this message translates to:
  /// **'Verwenden'**
  String get useFood;

  /// No description provided for @saveToDatabase.
  ///
  /// In de, this message translates to:
  /// **'Zur Datenbank hinzufügen'**
  String get saveToDatabase;

  /// No description provided for @entrySaved.
  ///
  /// In de, this message translates to:
  /// **'Eintrag gespeichert!'**
  String get entrySaved;

  /// No description provided for @foodDatabaseEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine eigenen Lebensmittel'**
  String get foodDatabaseEmpty;

  /// No description provided for @searchEnterHint.
  ///
  /// In de, this message translates to:
  /// **'Enter drücken zum Suchen'**
  String get searchEnterHint;

  /// No description provided for @caloriesLabel.
  ///
  /// In de, this message translates to:
  /// **'Kalorien'**
  String get caloriesLabel;

  /// No description provided for @proteinLabel.
  ///
  /// In de, this message translates to:
  /// **'Protein'**
  String get proteinLabel;

  /// No description provided for @fatLabel.
  ///
  /// In de, this message translates to:
  /// **'Fett'**
  String get fatLabel;

  /// No description provided for @carbsLabel.
  ///
  /// In de, this message translates to:
  /// **'Kohlenhydrate'**
  String get carbsLabel;

  /// No description provided for @foodDatabaseTitle.
  ///
  /// In de, this message translates to:
  /// **'Meine Lebensmittel'**
  String get foodDatabaseTitle;

  /// No description provided for @foodAdded.
  ///
  /// In de, this message translates to:
  /// **'\"{name}\" hinzugefügt'**
  String foodAdded(String name);

  /// No description provided for @foodUpdated.
  ///
  /// In de, this message translates to:
  /// **'\"{name}\" aktualisiert'**
  String foodUpdated(String name);

  /// No description provided for @foodDeleted.
  ///
  /// In de, this message translates to:
  /// **'Gelöscht'**
  String get foodDeleted;

  /// No description provided for @deleteFoodTitle.
  ///
  /// In de, this message translates to:
  /// **'Lebensmittel löschen?'**
  String get deleteFoodTitle;

  /// No description provided for @deleteFoodConfirm.
  ///
  /// In de, this message translates to:
  /// **'\"{name}\" wird unwiderruflich gelöscht. Bestehende Einträge bleiben erhalten.'**
  String deleteFoodConfirm(String name);

  /// No description provided for @foodName.
  ///
  /// In de, this message translates to:
  /// **'Name'**
  String get foodName;

  /// No description provided for @foodCaloriesPer100.
  ///
  /// In de, this message translates to:
  /// **'Kalorien (kcal/100g)'**
  String get foodCaloriesPer100;

  /// No description provided for @foodProteinPer100.
  ///
  /// In de, this message translates to:
  /// **'Protein (g/100g)'**
  String get foodProteinPer100;

  /// No description provided for @foodFatPer100.
  ///
  /// In de, this message translates to:
  /// **'Fett (g/100g)'**
  String get foodFatPer100;

  /// No description provided for @foodCarbsPer100.
  ///
  /// In de, this message translates to:
  /// **'Kohlenhydrate (g/100g)'**
  String get foodCarbsPer100;

  /// No description provided for @foodCategory.
  ///
  /// In de, this message translates to:
  /// **'Kategorie (optional)'**
  String get foodCategory;

  /// No description provided for @foodBrand.
  ///
  /// In de, this message translates to:
  /// **'Marke (optional)'**
  String get foodBrand;

  /// No description provided for @foodPortionsTitle.
  ///
  /// In de, this message translates to:
  /// **'Portionsgrößen'**
  String get foodPortionsTitle;

  /// No description provided for @foodPortionsEmpty.
  ///
  /// In de, this message translates to:
  /// **'Keine Portionen definiert – Eingabe immer in g/ml'**
  String get foodPortionsEmpty;

  /// No description provided for @portionAddNew.
  ///
  /// In de, this message translates to:
  /// **'+ Neue Portionsgröße …'**
  String get portionAddNew;

  /// No description provided for @portionAddTitle.
  ///
  /// In de, this message translates to:
  /// **'Neue Portionsgröße'**
  String get portionAddTitle;

  /// No description provided for @portionNameLabel.
  ///
  /// In de, this message translates to:
  /// **'Bezeichnung'**
  String get portionNameLabel;

  /// No description provided for @portionNameHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. 1 Riegel'**
  String get portionNameHint;

  /// No description provided for @portionAmountLabel.
  ///
  /// In de, this message translates to:
  /// **'Menge pro Portion'**
  String get portionAmountLabel;

  /// No description provided for @portionNameRequired.
  ///
  /// In de, this message translates to:
  /// **'Bitte eine Bezeichnung eingeben'**
  String get portionNameRequired;

  /// No description provided for @portionAmountInvalid.
  ///
  /// In de, this message translates to:
  /// **'Bitte eine Menge größer als 0 eingeben'**
  String get portionAmountInvalid;

  /// No description provided for @portionNameDuplicate.
  ///
  /// In de, this message translates to:
  /// **'Dieses Lebensmittel hat bereits eine Portion mit dieser Bezeichnung'**
  String get portionNameDuplicate;

  /// No description provided for @portionNameReserved.
  ///
  /// In de, this message translates to:
  /// **'„g“, „ml“ und „g (gekocht)“ sind feste Einheiten – bitte eine andere Bezeichnung wählen'**
  String get portionNameReserved;

  /// No description provided for @portionSaved.
  ///
  /// In de, this message translates to:
  /// **'Portionsgröße „{name}“ gespeichert'**
  String portionSaved(Object name);

  /// No description provided for @portionSaveFailed.
  ///
  /// In de, this message translates to:
  /// **'Portionsgröße konnte nicht gespeichert werden'**
  String get portionSaveFailed;

  /// No description provided for @portionCopiedToOwn.
  ///
  /// In de, this message translates to:
  /// **'„{name}“ wurde in deine eigenen Lebensmittel kopiert'**
  String portionCopiedToOwn(Object name);

  /// No description provided for @portionRebaseLabel.
  ///
  /// In de, this message translates to:
  /// **'Nährwerte gelten für diese Menge'**
  String get portionRebaseLabel;

  /// No description provided for @portionRebaseHint.
  ///
  /// In de, this message translates to:
  /// **'Aus {current} kcal werden {rebased} kcal pro 100 g'**
  String portionRebaseHint(Object current, Object rebased);

  /// No description provided for @portionRebased.
  ///
  /// In de, this message translates to:
  /// **'Nährwerte auf 100 g umgerechnet'**
  String get portionRebased;

  /// No description provided for @nutritionPer100Summary.
  ///
  /// In de, this message translates to:
  /// **'{calories} kcal · P {protein} · F {fat} · KH {carbs} pro 100 {unit}'**
  String nutritionPer100Summary(
      Object calories, Object carbs, Object fat, Object protein, Object unit);

  /// No description provided for @foodValuesImpossible.
  ///
  /// In de, this message translates to:
  /// **'Die Online-Nährwerte sind unmöglich (mehr als 100 g Makros oder über 950 kcal pro 100 g) — bitte mit der Packung vergleichen.'**
  String get foodValuesImpossible;

  /// No description provided for @foodValuesEnergyMismatch.
  ///
  /// In de, this message translates to:
  /// **'Kalorien und Makros aus der Online-Datenbank passen nicht zusammen — bitte mit der Packung vergleichen.'**
  String get foodValuesEnergyMismatch;

  /// No description provided for @foodPublic.
  ///
  /// In de, this message translates to:
  /// **'Für alle Nutzer sichtbar'**
  String get foodPublic;

  /// No description provided for @foodPublicOn.
  ///
  /// In de, this message translates to:
  /// **'Jeder kann dieses Lebensmittel finden'**
  String get foodPublicOn;

  /// No description provided for @foodPublicOff.
  ///
  /// In de, this message translates to:
  /// **'Nur du siehst diesen Eintrag'**
  String get foodPublicOff;

  /// No description provided for @foodIsLiquid.
  ///
  /// In de, this message translates to:
  /// **'Flüssigkeit'**
  String get foodIsLiquid;

  /// No description provided for @foodIsLiquidHint.
  ///
  /// In de, this message translates to:
  /// **'Menge zählt zur täglichen Wasseraufnahme'**
  String get foodIsLiquidHint;

  /// No description provided for @newFood.
  ///
  /// In de, this message translates to:
  /// **'Neues Lebensmittel'**
  String get newFood;

  /// No description provided for @nutritionPer100.
  ///
  /// In de, this message translates to:
  /// **'Nährwerte pro 100g'**
  String get nutritionPer100;

  /// No description provided for @statusPublic.
  ///
  /// In de, this message translates to:
  /// **'Öffentlich'**
  String get statusPublic;

  /// No description provided for @statusPending.
  ///
  /// In de, this message translates to:
  /// **'Ausstehend'**
  String get statusPending;

  /// No description provided for @editEntryTitle.
  ///
  /// In de, this message translates to:
  /// **'Eintrag bearbeiten'**
  String get editEntryTitle;

  /// No description provided for @entryUpdated.
  ///
  /// In de, this message translates to:
  /// **'Änderungen gespeichert!'**
  String get entryUpdated;

  /// No description provided for @profileTitle.
  ///
  /// In de, this message translates to:
  /// **'Profil'**
  String get profileTitle;

  /// No description provided for @profileDataTitle.
  ///
  /// In de, this message translates to:
  /// **'Profildaten'**
  String get profileDataTitle;

  /// No description provided for @profileDataEmpty.
  ///
  /// In de, this message translates to:
  /// **'Profil noch nicht eingerichtet'**
  String get profileDataEmpty;

  /// No description provided for @setupProfile.
  ///
  /// In de, this message translates to:
  /// **'Profil einrichten'**
  String get setupProfile;

  /// No description provided for @editProfile.
  ///
  /// In de, this message translates to:
  /// **'Profil bearbeiten'**
  String get editProfile;

  /// No description provided for @goalCardTitle.
  ///
  /// In de, this message translates to:
  /// **'Ernährungsziel'**
  String get goalCardTitle;

  /// No description provided for @goalEmpty.
  ///
  /// In de, this message translates to:
  /// **'Kein Ernährungsziel vorhanden'**
  String get goalEmpty;

  /// No description provided for @createGoalButton.
  ///
  /// In de, this message translates to:
  /// **'Ziel erstellen'**
  String get createGoalButton;

  /// No description provided for @adjustGoal.
  ///
  /// In de, this message translates to:
  /// **'Ziel anpassen'**
  String get adjustGoal;

  /// No description provided for @measurementTitle.
  ///
  /// In de, this message translates to:
  /// **'Aktuelle Messung'**
  String get measurementTitle;

  /// No description provided for @measurementEmpty.
  ///
  /// In de, this message translates to:
  /// **'Keine Messung vorhanden'**
  String get measurementEmpty;

  /// No description provided for @addWeight.
  ///
  /// In de, this message translates to:
  /// **'Gewicht eingeben'**
  String get addWeight;

  /// No description provided for @weight.
  ///
  /// In de, this message translates to:
  /// **'Gewicht'**
  String get weight;

  /// No description provided for @height.
  ///
  /// In de, this message translates to:
  /// **'Größe'**
  String get height;

  /// No description provided for @birthdate.
  ///
  /// In de, this message translates to:
  /// **'Geburtsdatum'**
  String get birthdate;

  /// No description provided for @ageYears.
  ///
  /// In de, this message translates to:
  /// **'{age} Jahre'**
  String ageYears(int age);

  /// No description provided for @gender.
  ///
  /// In de, this message translates to:
  /// **'Geschlecht'**
  String get gender;

  /// No description provided for @activityLevelLabel.
  ///
  /// In de, this message translates to:
  /// **'Aktivitätslevel'**
  String get activityLevelLabel;

  /// No description provided for @weightGoalLabel.
  ///
  /// In de, this message translates to:
  /// **'Gewichtsziel'**
  String get weightGoalLabel;

  /// No description provided for @bodyFat.
  ///
  /// In de, this message translates to:
  /// **'Körperfett'**
  String get bodyFat;

  /// No description provided for @muscleMass.
  ///
  /// In de, this message translates to:
  /// **'Muskelmasse'**
  String get muscleMass;

  /// No description provided for @waist.
  ///
  /// In de, this message translates to:
  /// **'Taillenumfang'**
  String get waist;

  /// No description provided for @weightProgress.
  ///
  /// In de, this message translates to:
  /// **'Gewichtsverlauf'**
  String get weightProgress;

  /// No description provided for @rangeMonth1.
  ///
  /// In de, this message translates to:
  /// **'1 Monat'**
  String get rangeMonth1;

  /// No description provided for @rangeMonths3.
  ///
  /// In de, this message translates to:
  /// **'3 Monate'**
  String get rangeMonths3;

  /// No description provided for @rangeMonths6.
  ///
  /// In de, this message translates to:
  /// **'6 Monate'**
  String get rangeMonths6;

  /// No description provided for @rangeYear1.
  ///
  /// In de, this message translates to:
  /// **'1 Jahr'**
  String get rangeYear1;

  /// No description provided for @rangeAll.
  ///
  /// In de, this message translates to:
  /// **'Alles'**
  String get rangeAll;

  /// No description provided for @deleteMeasurementTitle.
  ///
  /// In de, this message translates to:
  /// **'Messung löschen?'**
  String get deleteMeasurementTitle;

  /// No description provided for @deleteMeasurementConfirm.
  ///
  /// In de, this message translates to:
  /// **'Messung vom {date} löschen?'**
  String deleteMeasurementConfirm(String date);

  /// No description provided for @measurementDeleted.
  ///
  /// In de, this message translates to:
  /// **'Messung gelöscht'**
  String get measurementDeleted;

  /// No description provided for @profileInfoText.
  ///
  /// In de, this message translates to:
  /// **'Deine Daten werden für personalisierte Empfehlungen verwendet.'**
  String get profileInfoText;

  /// No description provided for @measurementsSection.
  ///
  /// In de, this message translates to:
  /// **'Messungen ({count})'**
  String measurementsSection(int count);

  /// No description provided for @latestBadge.
  ///
  /// In de, this message translates to:
  /// **'Aktuell'**
  String get latestBadge;

  /// No description provided for @profileSetupTitle.
  ///
  /// In de, this message translates to:
  /// **'Profil einrichten'**
  String get profileSetupTitle;

  /// No description provided for @profileEditTitle.
  ///
  /// In de, this message translates to:
  /// **'Profil bearbeiten'**
  String get profileEditTitle;

  /// No description provided for @birthdateRequired.
  ///
  /// In de, this message translates to:
  /// **'Bitte Geburtsdatum wählen'**
  String get birthdateRequired;

  /// No description provided for @heightLabel.
  ///
  /// In de, this message translates to:
  /// **'Größe *'**
  String get heightLabel;

  /// No description provided for @heightInvalid.
  ///
  /// In de, this message translates to:
  /// **'Ungültige Größe (100-250cm)'**
  String get heightInvalid;

  /// No description provided for @genderLabel.
  ///
  /// In de, this message translates to:
  /// **'Geschlecht'**
  String get genderLabel;

  /// No description provided for @activityLevelFieldLabel.
  ///
  /// In de, this message translates to:
  /// **'Aktivitätslevel'**
  String get activityLevelFieldLabel;

  /// No description provided for @weightGoalFieldLabel.
  ///
  /// In de, this message translates to:
  /// **'Gewichtsziel'**
  String get weightGoalFieldLabel;

  /// No description provided for @profileSaved.
  ///
  /// In de, this message translates to:
  /// **'Profil gespeichert!'**
  String get profileSaved;

  /// No description provided for @addMeasurementTitle.
  ///
  /// In de, this message translates to:
  /// **'Messung eingeben'**
  String get addMeasurementTitle;

  /// No description provided for @editMeasurementTitle.
  ///
  /// In de, this message translates to:
  /// **'Messung bearbeiten'**
  String get editMeasurementTitle;

  /// No description provided for @measurementDate.
  ///
  /// In de, this message translates to:
  /// **'Messdatum'**
  String get measurementDate;

  /// No description provided for @weightRequired.
  ///
  /// In de, this message translates to:
  /// **'Bitte Gewicht eingeben'**
  String get weightRequired;

  /// No description provided for @weightInvalid.
  ///
  /// In de, this message translates to:
  /// **'Ungültiges Gewicht (30-300kg)'**
  String get weightInvalid;

  /// No description provided for @bodyFatOptional.
  ///
  /// In de, this message translates to:
  /// **'Körperfett (optional)'**
  String get bodyFatOptional;

  /// No description provided for @bodyFatInvalid.
  ///
  /// In de, this message translates to:
  /// **'Ungültig (0-50%)'**
  String get bodyFatInvalid;

  /// No description provided for @muscleOptional.
  ///
  /// In de, this message translates to:
  /// **'Muskelmasse (optional)'**
  String get muscleOptional;

  /// No description provided for @waistOptional.
  ///
  /// In de, this message translates to:
  /// **'Taillenumfang (optional)'**
  String get waistOptional;

  /// No description provided for @notesOptional.
  ///
  /// In de, this message translates to:
  /// **'Notizen (optional)'**
  String get notesOptional;

  /// No description provided for @notesHint.
  ///
  /// In de, this message translates to:
  /// **'z.B. morgens nüchtern, nach Sport...'**
  String get notesHint;

  /// No description provided for @measurementSaved.
  ///
  /// In de, this message translates to:
  /// **'Messung gespeichert!'**
  String get measurementSaved;

  /// No description provided for @advancedOptional.
  ///
  /// In de, this message translates to:
  /// **'Erweitert (optional)'**
  String get advancedOptional;

  /// No description provided for @goalRecTitle.
  ///
  /// In de, this message translates to:
  /// **'Ernährungsziel berechnen'**
  String get goalRecTitle;

  /// No description provided for @recalculateGoal.
  ///
  /// In de, this message translates to:
  /// **'Ziel neu berechnen'**
  String get recalculateGoal;

  /// No description provided for @bodyDataTitle.
  ///
  /// In de, this message translates to:
  /// **'Deine Körperdaten'**
  String get bodyDataTitle;

  /// No description provided for @weightLabel.
  ///
  /// In de, this message translates to:
  /// **'Gewicht'**
  String get weightLabel;

  /// No description provided for @weightInvalidRec.
  ///
  /// In de, this message translates to:
  /// **'Bitte gültiges Gewicht (30-300 kg)'**
  String get weightInvalidRec;

  /// No description provided for @heightRecLabel.
  ///
  /// In de, this message translates to:
  /// **'Größe'**
  String get heightRecLabel;

  /// No description provided for @heightRecInvalid.
  ///
  /// In de, this message translates to:
  /// **'Bitte gültige Größe (100-250 cm)'**
  String get heightRecInvalid;

  /// No description provided for @birthdateLabel.
  ///
  /// In de, this message translates to:
  /// **'Geburtsdatum'**
  String get birthdateLabel;

  /// No description provided for @birthdateSelect.
  ///
  /// In de, this message translates to:
  /// **'Datum auswählen'**
  String get birthdateSelect;

  /// No description provided for @birthdateDisplay.
  ///
  /// In de, this message translates to:
  /// **'{date}  ({age} Jahre)'**
  String birthdateDisplay(String date, int age);

  /// No description provided for @birthdateSelectSnackbar.
  ///
  /// In de, this message translates to:
  /// **'Bitte Geburtsdatum auswählen'**
  String get birthdateSelectSnackbar;

  /// No description provided for @genderRecLabel.
  ///
  /// In de, this message translates to:
  /// **'Geschlecht'**
  String get genderRecLabel;

  /// No description provided for @activitySectionTitle.
  ///
  /// In de, this message translates to:
  /// **'Deine Aktivität'**
  String get activitySectionTitle;

  /// No description provided for @activityRecLabel.
  ///
  /// In de, this message translates to:
  /// **'Aktivitätslevel'**
  String get activityRecLabel;

  /// No description provided for @goalSectionTitle.
  ///
  /// In de, this message translates to:
  /// **'Dein Ziel'**
  String get goalSectionTitle;

  /// No description provided for @weightGoalRecLabel.
  ///
  /// In de, this message translates to:
  /// **'Gewichtsziel'**
  String get weightGoalRecLabel;

  /// No description provided for @calculateButton.
  ///
  /// In de, this message translates to:
  /// **'Empfehlung berechnen'**
  String get calculateButton;

  /// No description provided for @recalculateButton.
  ///
  /// In de, this message translates to:
  /// **'Neu berechnen'**
  String get recalculateButton;

  /// No description provided for @calculating.
  ///
  /// In de, this message translates to:
  /// **'Berechne...'**
  String get calculating;

  /// No description provided for @trackingMethodRecLabel.
  ///
  /// In de, this message translates to:
  /// **'Tracking-Methode'**
  String get trackingMethodRecLabel;

  /// No description provided for @recommendationTitle.
  ///
  /// In de, this message translates to:
  /// **'Deine Empfehlung'**
  String get recommendationTitle;

  /// No description provided for @trackingMethodLabel.
  ///
  /// In de, this message translates to:
  /// **'Tracking-Methode: {method}'**
  String trackingMethodLabel(String method);

  /// No description provided for @bmrLabel.
  ///
  /// In de, this message translates to:
  /// **'Grundumsatz (BMR):'**
  String get bmrLabel;

  /// No description provided for @tdeeLabel.
  ///
  /// In de, this message translates to:
  /// **'Gesamtumsatz (TDEE):'**
  String get tdeeLabel;

  /// No description provided for @targetCalories.
  ///
  /// In de, this message translates to:
  /// **'Zielkalorien:'**
  String get targetCalories;

  /// No description provided for @macronutrients.
  ///
  /// In de, this message translates to:
  /// **'Makronährstoffe'**
  String get macronutrients;

  /// No description provided for @saveAsGoal.
  ///
  /// In de, this message translates to:
  /// **'Als Ziel speichern'**
  String get saveAsGoal;

  /// No description provided for @saveBodyData.
  ///
  /// In de, this message translates to:
  /// **'Körperdaten für Tracking speichern'**
  String get saveBodyData;

  /// No description provided for @goalSaved.
  ///
  /// In de, this message translates to:
  /// **'Goal und Körperdaten gespeichert!'**
  String get goalSaved;

  /// No description provided for @goalSavedOnly.
  ///
  /// In de, this message translates to:
  /// **'Goal gespeichert!'**
  String get goalSavedOnly;

  /// No description provided for @goalSavedDialogTitle.
  ///
  /// In de, this message translates to:
  /// **'Ziel gespeichert!'**
  String get goalSavedDialogTitle;

  /// No description provided for @goalSavedDialogContent.
  ///
  /// In de, this message translates to:
  /// **'Dein Ernährungsziel wurde erfolgreich gespeichert.'**
  String get goalSavedDialogContent;

  /// No description provided for @goalTargetLine.
  ///
  /// In de, this message translates to:
  /// **'Ziel: {calories} kcal/Tag'**
  String goalTargetLine(int calories);

  /// No description provided for @toOverview.
  ///
  /// In de, this message translates to:
  /// **'Zur Übersicht'**
  String get toOverview;

  /// No description provided for @personalizedRecTitle.
  ///
  /// In de, this message translates to:
  /// **'Personalisierte Empfehlung'**
  String get personalizedRecTitle;

  /// No description provided for @personalizedRecDesc.
  ///
  /// In de, this message translates to:
  /// **'Basierend auf deinen Körperdaten berechnen wir deinen individuellen Kalorienbedarf und Makronährstoff-Empfehlungen.'**
  String get personalizedRecDesc;

  /// No description provided for @goalExplainLose.
  ///
  /// In de, this message translates to:
  /// **'Mit einem Defizit von ca. 500 kcal/Tag kannst du etwa 0.5 kg pro Woche abnehmen.'**
  String get goalExplainLose;

  /// No description provided for @goalExplainMaintain.
  ///
  /// In de, this message translates to:
  /// **'Diese Kalorienmenge sollte dein aktuelles Gewicht halten.'**
  String get goalExplainMaintain;

  /// No description provided for @goalExplainGain.
  ///
  /// In de, this message translates to:
  /// **'Mit einem Überschuss von ca. 300 kcal/Tag kannst du gesund Muskelmasse aufbauen.'**
  String get goalExplainGain;

  /// No description provided for @trackingChooseTitle.
  ///
  /// In de, this message translates to:
  /// **'Tracking-Methode wählen'**
  String get trackingChooseTitle;

  /// No description provided for @trackingHowToTrack.
  ///
  /// In de, this message translates to:
  /// **'Wie möchtest du tracken?'**
  String get trackingHowToTrack;

  /// No description provided for @trackingDescription.
  ///
  /// In de, this message translates to:
  /// **'Wähle die Methode, die am besten zu deinem Lifestyle passt. Du kannst sie jederzeit ändern.'**
  String get trackingDescription;

  /// No description provided for @trackingRecommendedForYou.
  ///
  /// In de, this message translates to:
  /// **'Deine Empfehlung'**
  String get trackingRecommendedForYou;

  /// No description provided for @trackingWhatToTrack.
  ///
  /// In de, this message translates to:
  /// **'Was solltest du tracken?'**
  String get trackingWhatToTrack;

  /// No description provided for @trackingUseMethod.
  ///
  /// In de, this message translates to:
  /// **'Diese Methode verwenden'**
  String get trackingUseMethod;

  /// No description provided for @trackingMethodBmrOnlyName.
  ///
  /// In de, this message translates to:
  /// **'Grundumsatz + jede Bewegung eintragen'**
  String get trackingMethodBmrOnlyName;

  /// No description provided for @trackingMethodBmrOnlyShort.
  ///
  /// In de, this message translates to:
  /// **'Ziel = Grundumsatz, jede Bewegung eintragen'**
  String get trackingMethodBmrOnlyShort;

  /// No description provided for @trackingMethodBmrOnlyDetail.
  ///
  /// In de, this message translates to:
  /// **'Dein Kalorienziel ist nur dein Grundumsatz – was dein Körper in völliger Ruhe verbraucht. Alles darüber musst du als Aktivität eintragen, auch Gehen und Hausarbeit. Stehen, Sitzen oder Verdauen lassen sich kaum eintragen, daher liegt das Ziel meist etwas unter deinem tatsächlichen Bedarf.'**
  String get trackingMethodBmrOnlyDetail;

  /// No description provided for @trackingMethodBmrOnlyRecommended.
  ///
  /// In de, this message translates to:
  /// **'Geeignet, wenn:\n• ein Fitness-Tracker deinen ganzen Tagesverbrauch erfasst\n• du bewusst vorsichtig planen willst'**
  String get trackingMethodBmrOnlyRecommended;

  /// No description provided for @trackingMethodBmrOnlyActivityHint.
  ///
  /// In de, this message translates to:
  /// **'Wird bei dieser Methode nicht verwendet – deine Bewegung kommt aus den eingetragenen Aktivitäten.'**
  String get trackingMethodBmrOnlyActivityHint;

  /// No description provided for @trackingMethodBmrOnlyTrackingGuideline.
  ///
  /// In de, this message translates to:
  /// **'✅ Eintragen: jede Bewegung\n• Spaziergänge und Wege zu Fuß\n• Sport\n• Haus- und Gartenarbeit\n\nAm einfachsten mit einem Fitness-Tracker über {healthApp}.'**
  String trackingMethodBmrOnlyTrackingGuideline(String healthApp);

  /// No description provided for @trackingMethodTdeeCompleteName.
  ///
  /// In de, this message translates to:
  /// **'Alles inklusive'**
  String get trackingMethodTdeeCompleteName;

  /// No description provided for @trackingMethodTdeeCompleteShort.
  ///
  /// In de, this message translates to:
  /// **'Alltag und Sport sind eingerechnet'**
  String get trackingMethodTdeeCompleteShort;

  /// No description provided for @trackingMethodTdeeCompleteDetail.
  ///
  /// In de, this message translates to:
  /// **'Dein Kalorienziel ist dein geschätzter Gesamtverbrauch: Grundumsatz × Aktivitätslevel. Wähle das Level nach einer typischen Woche, inklusive Sport. Normales Training trägst du nicht ein, sonst zählt es doppelt – nur Ausnahmen wie eine Ganztagswanderung.'**
  String get trackingMethodTdeeCompleteDetail;

  /// No description provided for @trackingMethodTdeeCompleteRecommended.
  ///
  /// In de, this message translates to:
  /// **'Geeignet, wenn:\n• deine Wochen ähnlich ablaufen\n• du möglichst wenig eintragen willst'**
  String get trackingMethodTdeeCompleteRecommended;

  /// No description provided for @trackingMethodTdeeCompleteActivityHint.
  ///
  /// In de, this message translates to:
  /// **'Deine gesamte Bewegung in einer typischen Woche, Sport eingeschlossen.'**
  String get trackingMethodTdeeCompleteActivityHint;

  /// No description provided for @trackingMethodTdeeCompleteTrackingGuideline.
  ///
  /// In de, this message translates to:
  /// **'✅ Eintragen: nur Ausnahmen\n• Ganztägige Wanderung oder Radtour\n• Wettkampf, Marathon\n\n❌ Nicht eintragen: normales Training und Alltagsbewegung – beides steckt schon im Ziel.'**
  String get trackingMethodTdeeCompleteTrackingGuideline;

  /// No description provided for @trackingMethodTdeeHybridName.
  ///
  /// In de, this message translates to:
  /// **'Alltag inklusive + Sport eintragen'**
  String get trackingMethodTdeeHybridName;

  /// No description provided for @trackingMethodTdeeHybridShort.
  ///
  /// In de, this message translates to:
  /// **'Alltag ist eingerechnet, Sport trägst du ein'**
  String get trackingMethodTdeeHybridShort;

  /// No description provided for @trackingMethodTdeeHybridDetail.
  ///
  /// In de, this message translates to:
  /// **'Dein Kalorienziel ist dein Verbrauch im Alltag ohne Sport: Grundumsatz × Aktivitätslevel. Wähle das Level nur nach Job und Alltag. Jedes Training trägst du als Aktivität ein; es erhöht dein Budget an diesem Tag.'**
  String get trackingMethodTdeeHybridDetail;

  /// No description provided for @trackingMethodTdeeHybridRecommended.
  ///
  /// In de, this message translates to:
  /// **'Geeignet, wenn:\n• du unregelmäßig Sport machst\n• du Training sowieso aufzeichnest (z. B. Smartwatch)'**
  String get trackingMethodTdeeHybridRecommended;

  /// No description provided for @trackingMethodTdeeHybridActivityHint.
  ///
  /// In de, this message translates to:
  /// **'Nur Job und Alltag – Sport nicht mitzählen, den trägst du separat ein.'**
  String get trackingMethodTdeeHybridActivityHint;

  /// No description provided for @trackingMethodTdeeHybridTrackingGuideline.
  ///
  /// In de, this message translates to:
  /// **'✅ Eintragen: jedes Training\n• Krafttraining, Laufen, Radfahren, Schwimmen\n• Sportkurse\n\n❌ Nicht eintragen: Alltagsbewegung wie Arbeitsweg, Einkaufen, Hausarbeit – die steckt im Aktivitätslevel.'**
  String get trackingMethodTdeeHybridTrackingGuideline;

  /// No description provided for @appSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Dein persönliches Ernährungstagebuch'**
  String get appSubtitle;

  /// No description provided for @featureTrackTitle.
  ///
  /// In de, this message translates to:
  /// **'Kalorien & Makros tracken'**
  String get featureTrackTitle;

  /// No description provided for @featureTrackSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Mahlzeiten einfach erfassen und auswerten'**
  String get featureTrackSubtitle;

  /// No description provided for @featureDatabaseTitle.
  ///
  /// In de, this message translates to:
  /// **'Große Lebensmitteldatenbank'**
  String get featureDatabaseTitle;

  /// No description provided for @featureDatabaseSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Open Food Facts, USDA und eigene Einträge'**
  String get featureDatabaseSubtitle;

  /// No description provided for @featureActivitiesTitle.
  ///
  /// In de, this message translates to:
  /// **'Aktivitäten erfassen'**
  String get featureActivitiesTitle;

  /// No description provided for @featureActivitiesSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Sport & Bewegung in der Tagesbilanz'**
  String get featureActivitiesSubtitle;

  /// No description provided for @featureGoalsTitle.
  ///
  /// In de, this message translates to:
  /// **'Individuelle Ziele'**
  String get featureGoalsTitle;

  /// No description provided for @featureGoalsSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Empfehlungen basierend auf deinen Körperdaten'**
  String get featureGoalsSubtitle;

  /// No description provided for @loginWithGoogle.
  ///
  /// In de, this message translates to:
  /// **'Mit Google anmelden'**
  String get loginWithGoogle;

  /// No description provided for @loginWithApple.
  ///
  /// In de, this message translates to:
  /// **'Mit Apple anmelden'**
  String get loginWithApple;

  /// No description provided for @orContinueWith.
  ///
  /// In de, this message translates to:
  /// **'Oder fortfahren mit'**
  String get orContinueWith;

  /// No description provided for @loginWithEmail.
  ///
  /// In de, this message translates to:
  /// **'Mit E-Mail anmelden'**
  String get loginWithEmail;

  /// No description provided for @signUpWithEmail.
  ///
  /// In de, this message translates to:
  /// **'Registrieren'**
  String get signUpWithEmail;

  /// No description provided for @emailLabel.
  ///
  /// In de, this message translates to:
  /// **'E-Mail'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In de, this message translates to:
  /// **'Passwort'**
  String get passwordLabel;

  /// No description provided for @nameOptionalLabel.
  ///
  /// In de, this message translates to:
  /// **'Name (optional)'**
  String get nameOptionalLabel;

  /// No description provided for @passwordTooShort.
  ///
  /// In de, this message translates to:
  /// **'Passwort zu kurz (mind. 8 Zeichen)'**
  String get passwordTooShort;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In de, this message translates to:
  /// **'Bereits registriert? Anmelden'**
  String get alreadyHaveAccount;

  /// No description provided for @noAccount.
  ///
  /// In de, this message translates to:
  /// **'Noch kein Konto? Registrieren'**
  String get noAccount;

  /// No description provided for @signUpSuccess.
  ///
  /// In de, this message translates to:
  /// **'Registrierung erfolgreich!'**
  String get signUpSuccess;

  /// No description provided for @privacyNote.
  ///
  /// In de, this message translates to:
  /// **'Mit der Anmeldung stimmst du unseren Datenschutzrichtlinien zu. Deine Daten werden sicher gespeichert und nicht weitergegeben.'**
  String get privacyNote;

  /// No description provided for @impressumLink.
  ///
  /// In de, this message translates to:
  /// **'Impressum & Datenschutz'**
  String get impressumLink;

  /// No description provided for @loginFailed.
  ///
  /// In de, this message translates to:
  /// **'Login fehlgeschlagen: {error}'**
  String loginFailed(String error);

  /// No description provided for @continueAsGuest.
  ///
  /// In de, this message translates to:
  /// **'Als Gast fortfahren'**
  String get continueAsGuest;

  /// No description provided for @guestModeNote.
  ///
  /// In de, this message translates to:
  /// **'Deine Daten werden nur auf diesem Gerät gespeichert. Kein Konto erforderlich!'**
  String get guestModeNote;

  /// No description provided for @guestModeError.
  ///
  /// In de, this message translates to:
  /// **'Fehler beim Aktivieren des Gastmodus'**
  String get guestModeError;

  /// No description provided for @guestModeSignIn.
  ///
  /// In de, this message translates to:
  /// **'Anmelden zum Synchronisieren'**
  String get guestModeSignIn;

  /// No description provided for @infoTitle.
  ///
  /// In de, this message translates to:
  /// **'Info & Impressum'**
  String get infoTitle;

  /// No description provided for @infoImpressumSection.
  ///
  /// In de, this message translates to:
  /// **'Impressum'**
  String get infoImpressumSection;

  /// No description provided for @infoPrivacySection.
  ///
  /// In de, this message translates to:
  /// **'Datenschutz'**
  String get infoPrivacySection;

  /// No description provided for @infoExternalServices.
  ///
  /// In de, this message translates to:
  /// **'Externe Dienste & Datenquellen'**
  String get infoExternalServices;

  /// No description provided for @infoOpenSource.
  ///
  /// In de, this message translates to:
  /// **'Open-Source-Bibliotheken'**
  String get infoOpenSource;

  /// No description provided for @infoDisclaimerSection.
  ///
  /// In de, this message translates to:
  /// **'Haftungsausschluss'**
  String get infoDisclaimerSection;

  /// No description provided for @infoVersion.
  ///
  /// In de, this message translates to:
  /// **'Version {version}'**
  String infoVersion(String version);

  /// No description provided for @infoDisclaimerText.
  ///
  /// In de, this message translates to:
  /// **'Die Ernährungsempfehlungen und Kalorienberechnungen in dieser App basieren auf wissenschaftlichen Formeln und dienen nur als Orientierung. Sie ersetzen keine professionelle ernährungs- oder medizinische Beratung.'**
  String get infoDisclaimerText;

  /// No description provided for @infoTmgNotice.
  ///
  /// In de, this message translates to:
  /// **'Angaben gemäß § 5 TMG'**
  String get infoTmgNotice;

  /// No description provided for @infoContact.
  ///
  /// In de, this message translates to:
  /// **'Kontakt'**
  String get infoContact;

  /// No description provided for @infoEmail.
  ///
  /// In de, this message translates to:
  /// **'E-Mail: info@dietry.de'**
  String get infoEmail;

  /// No description provided for @infoResponsible.
  ///
  /// In de, this message translates to:
  /// **'Verantwortlich für den Inhalt nach § 55 Abs. 2 RStV: Thorsten Rieß (Anschrift wie oben)'**
  String get infoResponsible;

  /// No description provided for @infoDataStoredTitle.
  ///
  /// In de, this message translates to:
  /// **'Welche Daten werden gespeichert?'**
  String get infoDataStoredTitle;

  /// No description provided for @infoDataGoogleAccount.
  ///
  /// In de, this message translates to:
  /// **'Konto-Daten (E-Mail, Name) für die Authentifizierung'**
  String get infoDataGoogleAccount;

  /// No description provided for @infoDataBody.
  ///
  /// In de, this message translates to:
  /// **'Körperdaten (Gewicht, Größe, Geburtsdatum, Geschlecht)'**
  String get infoDataBody;

  /// No description provided for @infoDataMeals.
  ///
  /// In de, this message translates to:
  /// **'Mahlzeiteneinträge und Lebensmitteldatenbank'**
  String get infoDataMeals;

  /// No description provided for @infoDataActivities.
  ///
  /// In de, this message translates to:
  /// **'Aktivitäten und Ernährungsziele'**
  String get infoDataActivities;

  /// No description provided for @infoDataStorageText.
  ///
  /// In de, this message translates to:
  /// **'Alle Daten werden in einer gesicherten Datenbank (Neon PostgreSQL) gespeichert. Es werden keine Daten an Dritte weitergegeben. Die Authentifizierung erfolgt über Neon Auth (Google OAuth 2.0 oder E-Mail/Passwort).'**
  String get infoDataStorageText;

  /// No description provided for @infoDataDeletion.
  ///
  /// In de, this message translates to:
  /// **'Daten können jederzeit durch Löschen des Kontos entfernt werden.'**
  String get infoDataDeletion;

  /// No description provided for @infoOpenSourceText.
  ///
  /// In de, this message translates to:
  /// **'Diese App wurde mit Flutter entwickelt und nutzt folgende Pakete:'**
  String get infoOpenSourceText;

  /// No description provided for @infoOffDescription.
  ///
  /// In de, this message translates to:
  /// **'Weltweite Lebensmitteldatenbank für Nährwertinformationen. Daten stehen unter der Open Database License (ODbL).'**
  String get infoOffDescription;

  /// No description provided for @infoUsdaDescription.
  ///
  /// In de, this message translates to:
  /// **'Lebensmittelnährstoffdatenbank des US-amerikanischen Landwirtschaftsministeriums.'**
  String get infoUsdaDescription;

  /// No description provided for @infoBlsName.
  ///
  /// In de, this message translates to:
  /// **'Bundeslebensmittelschlüssel 4.0 (BLS)'**
  String get infoBlsName;

  /// No description provided for @infoBlsDescription.
  ///
  /// In de, this message translates to:
  /// **'Nationale deutsche Lebensmittelkompositionsdatenbank, herausgegeben vom Max Rubner-Institut (MRI) und dem Bundesministerium für Ernährung und Landwirtschaft.'**
  String get infoBlsDescription;

  /// No description provided for @infoBlsLicense.
  ///
  /// In de, this message translates to:
  /// **'© Max Rubner-Institut / BMEL'**
  String get infoBlsLicense;

  /// No description provided for @infoNeonName.
  ///
  /// In de, this message translates to:
  /// **'Neon (Datenbank & Authentifizierung)'**
  String get infoNeonName;

  /// No description provided for @infoNeonDescription.
  ///
  /// In de, this message translates to:
  /// **'Serverlose PostgreSQL-Datenbank und OAuth 2.0-Authentifizierungsdienst.'**
  String get infoNeonDescription;

  /// No description provided for @infoNeonLicense.
  ///
  /// In de, this message translates to:
  /// **'Proprietärer Dienst'**
  String get infoNeonLicense;

  /// No description provided for @infoGoogleDescription.
  ///
  /// In de, this message translates to:
  /// **'Optionale Authentifizierung über Google-Konto. Es werden nur E-Mail-Adresse und Name übertragen.'**
  String get infoGoogleDescription;

  /// No description provided for @infoNrvName.
  ///
  /// In de, this message translates to:
  /// **'EU-Nährstoffbezugswerte (NRV)'**
  String get infoNrvName;

  /// No description provided for @infoNrvDescription.
  ///
  /// In de, this message translates to:
  /// **'Tagesempfehlungen für Mikronährstoffe basieren auf den Nährstoffbezugswerten (NRV) gemäß Verordnung (EU) Nr. 1169/2011 des Europäischen Parlaments und des Rates.'**
  String get infoNrvDescription;

  /// No description provided for @infoNrvLicense.
  ///
  /// In de, this message translates to:
  /// **'Verordnung (EU) Nr. 1169/2011'**
  String get infoNrvLicense;

  /// No description provided for @cannotNavigateToFuture.
  ///
  /// In de, this message translates to:
  /// **'Du kannst nicht in die Zukunft blättern'**
  String get cannotNavigateToFuture;

  /// No description provided for @noGoalForDate.
  ///
  /// In de, this message translates to:
  /// **'Kein Ernährungsziel für {date} vorhanden'**
  String noGoalForDate(String date);

  /// No description provided for @infoCopyright.
  ///
  /// In de, this message translates to:
  /// **'© 2025 Thorsten Rieß · dietry.de'**
  String get infoCopyright;

  /// No description provided for @offlineMode.
  ///
  /// In de, this message translates to:
  /// **'Offline – Änderungen werden synchronisiert sobald die Verbindung steht'**
  String get offlineMode;

  /// No description provided for @pendingSyncCount.
  ///
  /// In de, this message translates to:
  /// **'Änderungen warten auf Synchronisierung'**
  String get pendingSyncCount;

  /// No description provided for @syncNow.
  ///
  /// In de, this message translates to:
  /// **'Jetzt sync'**
  String get syncNow;

  /// No description provided for @sessionExpired.
  ///
  /// In de, this message translates to:
  /// **'Sitzung abgelaufen – bitte neu anmelden'**
  String get sessionExpired;

  /// No description provided for @signInAgain.
  ///
  /// In de, this message translates to:
  /// **'Anmelden'**
  String get signInAgain;

  /// No description provided for @refreshTooltip.
  ///
  /// In de, this message translates to:
  /// **'Aktualisieren'**
  String get refreshTooltip;

  /// No description provided for @appBarTitle.
  ///
  /// In de, this message translates to:
  /// **'Dietry'**
  String get appBarTitle;

  /// No description provided for @profileTooltip.
  ///
  /// In de, this message translates to:
  /// **'Profil'**
  String get profileTooltip;

  /// No description provided for @infoTooltip.
  ///
  /// In de, this message translates to:
  /// **'Info & Impressum'**
  String get infoTooltip;

  /// No description provided for @userManual.
  ///
  /// In de, this message translates to:
  /// **'Handbuch'**
  String get userManual;

  /// No description provided for @languageTooltip.
  ///
  /// In de, this message translates to:
  /// **'Sprache wechseln'**
  String get languageTooltip;

  /// No description provided for @themeTooltip.
  ///
  /// In de, this message translates to:
  /// **'Design wechseln'**
  String get themeTooltip;

  /// No description provided for @themeLight.
  ///
  /// In de, this message translates to:
  /// **'Hell'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In de, this message translates to:
  /// **'Dunkel'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In de, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @logoutTooltip.
  ///
  /// In de, this message translates to:
  /// **'Logout'**
  String get logoutTooltip;

  /// No description provided for @accountSectionTitle.
  ///
  /// In de, this message translates to:
  /// **'Konto & Daten'**
  String get accountSectionTitle;

  /// No description provided for @exportDataButton.
  ///
  /// In de, this message translates to:
  /// **'Daten exportieren'**
  String get exportDataButton;

  /// No description provided for @exportDataDescription.
  ///
  /// In de, this message translates to:
  /// **'Alle deine Einträge als CSV-Dateien herunterladen'**
  String get exportDataDescription;

  /// No description provided for @deleteAccountButton.
  ///
  /// In de, this message translates to:
  /// **'Konto löschen'**
  String get deleteAccountButton;

  /// No description provided for @deleteAccountDescription.
  ///
  /// In de, this message translates to:
  /// **'Alle deine Daten unwiderruflich löschen und abmelden'**
  String get deleteAccountDescription;

  /// No description provided for @deleteAccountConfirmTitle.
  ///
  /// In de, this message translates to:
  /// **'Konto wirklich löschen?'**
  String get deleteAccountConfirmTitle;

  /// No description provided for @deleteAccountConfirmText.
  ///
  /// In de, this message translates to:
  /// **'Alle deine Ernährungseinträge, Aktivitäten, Körpermaße und Ziele werden dauerhaft gelöscht. Diese Aktion kann nicht rückgängig gemacht werden.'**
  String get deleteAccountConfirmText;

  /// No description provided for @deleteAccountConfirmButton.
  ///
  /// In de, this message translates to:
  /// **'Unwiderruflich löschen'**
  String get deleteAccountConfirmButton;

  /// No description provided for @deleteAccountCredentialsHint.
  ///
  /// In de, this message translates to:
  /// **'Hinweis: Aufgrund aktueller Einschränkungen des Authentifizierungsanbieters (Neon Auth) können deine Zugangsdaten nicht automatisch zusammen mit deinen Daten gelöscht werden. Bitte wende dich an den Support, falls du auch diese entfernen möchtest.'**
  String get deleteAccountCredentialsHint;

  /// No description provided for @deleteAccountSuccess.
  ///
  /// In de, this message translates to:
  /// **'Alle Daten wurden gelöscht.'**
  String get deleteAccountSuccess;

  /// No description provided for @exportDataSuccess.
  ///
  /// In de, this message translates to:
  /// **'Export erfolgreich'**
  String get exportDataSuccess;

  /// No description provided for @exportDataError.
  ///
  /// In de, this message translates to:
  /// **'Export fehlgeschlagen: {error}'**
  String exportDataError(String error);

  /// No description provided for @deleteAccountError.
  ///
  /// In de, this message translates to:
  /// **'Löschen fehlgeschlagen: {error}'**
  String deleteAccountError(String error);

  /// No description provided for @emailVerificationTitle.
  ///
  /// In de, this message translates to:
  /// **'Bitte bestätige deine E-Mail-Adresse!'**
  String get emailVerificationTitle;

  /// No description provided for @emailVerificationBody.
  ///
  /// In de, this message translates to:
  /// **'Wir haben einen Bestätigungslink an {email} gesendet. Klicke darauf, um dein Konto zu aktivieren, und melde dich dann an.'**
  String emailVerificationBody(String email);

  /// No description provided for @emailVerificationBack.
  ///
  /// In de, this message translates to:
  /// **'Zurück zur Anmeldung'**
  String get emailVerificationBack;

  /// No description provided for @forgotPassword.
  ///
  /// In de, this message translates to:
  /// **'Passwort vergessen?'**
  String get forgotPassword;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In de, this message translates to:
  /// **'Passwort zurücksetzen'**
  String get resetPasswordTitle;

  /// No description provided for @sendResetLink.
  ///
  /// In de, this message translates to:
  /// **'Reset-Link senden'**
  String get sendResetLink;

  /// No description provided for @resetLinkSent.
  ///
  /// In de, this message translates to:
  /// **'Link gesendet!'**
  String get resetLinkSent;

  /// No description provided for @resetLinkSentBody.
  ///
  /// In de, this message translates to:
  /// **'Wir haben einen Link zum Zurücksetzen des Passworts an {email} gesendet.'**
  String resetLinkSentBody(String email);

  /// No description provided for @waterTitle.
  ///
  /// In de, this message translates to:
  /// **'Wasseraufnahme'**
  String get waterTitle;

  /// No description provided for @waterGoalLabel.
  ///
  /// In de, this message translates to:
  /// **'Ziel: {amount} ml'**
  String waterGoalLabel(int amount);

  /// No description provided for @waterAdd.
  ///
  /// In de, this message translates to:
  /// **'Wasser hinzufügen'**
  String get waterAdd;

  /// No description provided for @waterRemove.
  ///
  /// In de, this message translates to:
  /// **'Wasser entfernen'**
  String get waterRemove;

  /// No description provided for @devBannerText.
  ///
  /// In de, this message translates to:
  /// **'⚠️ Vorab-Version · Entwicklungsdatenbank · Daten werden nicht dauerhaft gespeichert'**
  String get devBannerText;

  /// No description provided for @guestModeBannerText.
  ///
  /// In de, this message translates to:
  /// **'👤 Gastmodus · Daten werden lokal gespeichert · Melde dich an, um zu synchronisieren'**
  String get guestModeBannerText;

  /// No description provided for @waterGoalFieldLabel.
  ///
  /// In de, this message translates to:
  /// **'Wasserziel'**
  String get waterGoalFieldLabel;

  /// No description provided for @waterGoalFieldHint.
  ///
  /// In de, this message translates to:
  /// **'Empfehlung: ca. 25 ml pro kg Körpergewicht (nur Getränke)'**
  String get waterGoalFieldHint;

  /// No description provided for @waterGoalRecommended.
  ///
  /// In de, this message translates to:
  /// **'Empfehlung: {amount} ml (nur Getränke)'**
  String waterGoalRecommended(int amount);

  /// No description provided for @useRecommendation.
  ///
  /// In de, this message translates to:
  /// **'Empfehlung übernehmen'**
  String get useRecommendation;

  /// No description provided for @waterReminderTitle.
  ///
  /// In de, this message translates to:
  /// **'Trink-Erinnerungen'**
  String get waterReminderTitle;

  /// No description provided for @waterReminderSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Alle 4 Stunden an Wasser trinken erinnern'**
  String get waterReminderSubtitle;

  /// No description provided for @foodLogReminderTitle.
  ///
  /// In de, this message translates to:
  /// **'Essens-Erinnerung'**
  String get foodLogReminderTitle;

  /// No description provided for @foodLogReminderSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Nachmittags erinnern, falls noch nichts eingetragen wurde'**
  String get foodLogReminderSubtitle;

  /// No description provided for @waterFromFood.
  ///
  /// In de, this message translates to:
  /// **'aus Mahlzeiten'**
  String get waterFromFood;

  /// No description provided for @waterManual.
  ///
  /// In de, this message translates to:
  /// **'manuell'**
  String get waterManual;

  /// No description provided for @cheatDayTitle.
  ///
  /// In de, this message translates to:
  /// **'Cheat Day'**
  String get cheatDayTitle;

  /// No description provided for @cheatDayBanner.
  ///
  /// In de, this message translates to:
  /// **'Cheat Day! Gönn dir — wird in Berichten nicht gezählt.'**
  String get cheatDayBanner;

  /// No description provided for @markAsCheatDay.
  ///
  /// In de, this message translates to:
  /// **'Cheat Day'**
  String get markAsCheatDay;

  /// No description provided for @cheatDayMarked.
  ///
  /// In de, this message translates to:
  /// **'Cheat Day markiert ✓'**
  String get cheatDayMarked;

  /// No description provided for @cheatDayRemoved.
  ///
  /// In de, this message translates to:
  /// **'Cheat Day entfernt'**
  String get cheatDayRemoved;

  /// No description provided for @closeDay.
  ///
  /// In de, this message translates to:
  /// **'Tag abschließen'**
  String get closeDay;

  /// No description provided for @dayClosedBanner.
  ///
  /// In de, this message translates to:
  /// **'Tag abgeschlossen. Zum Ändern wieder öffnen.'**
  String get dayClosedBanner;

  /// No description provided for @reopenDay.
  ///
  /// In de, this message translates to:
  /// **'Öffnen'**
  String get reopenDay;

  /// No description provided for @dayClosedSnack.
  ///
  /// In de, this message translates to:
  /// **'Tag abgeschlossen 🔒'**
  String get dayClosedSnack;

  /// No description provided for @dayReopenedSnack.
  ///
  /// In de, this message translates to:
  /// **'Tag wieder geöffnet'**
  String get dayReopenedSnack;

  /// No description provided for @autoCloseDaysTitle.
  ///
  /// In de, this message translates to:
  /// **'Tage automatisch abschließen'**
  String get autoCloseDaysTitle;

  /// No description provided for @autoCloseDaysSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Schließt einen Tag ab, sobald der Folgetag vorbei ist'**
  String get autoCloseDaysSubtitle;

  /// No description provided for @moveTargetDayClosed.
  ///
  /// In de, this message translates to:
  /// **'Dieser Tag ist abgeschlossen.'**
  String get moveTargetDayClosed;

  /// No description provided for @cheatDayMonthlyNudge.
  ///
  /// In de, this message translates to:
  /// **'Du hattest diesen Monat {count} Cheat Days. Alles gut, kein Stress!'**
  String cheatDayMonthlyNudge(int count);

  /// No description provided for @holidaysTitle.
  ///
  /// In de, this message translates to:
  /// **'Urlaub'**
  String get holidaysTitle;

  /// No description provided for @holidaysProfileSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Mehrere Cheat Days am Stück planen'**
  String get holidaysProfileSubtitle;

  /// No description provided for @holidaysEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch kein Urlaub geplant'**
  String get holidaysEmpty;

  /// No description provided for @holidaysEmptyHint.
  ///
  /// In de, this message translates to:
  /// **'Lege einen Zeitraum fest — jeder Tag darin zählt als Cheat Day, auch in der Zukunft.'**
  String get holidaysEmptyHint;

  /// No description provided for @holidayAdd.
  ///
  /// In de, this message translates to:
  /// **'Urlaub hinzufügen'**
  String get holidayAdd;

  /// No description provided for @holidayUnnamed.
  ///
  /// In de, this message translates to:
  /// **'Urlaub'**
  String get holidayUnnamed;

  /// No description provided for @holidayNameLabel.
  ///
  /// In de, this message translates to:
  /// **'Name (optional)'**
  String get holidayNameLabel;

  /// No description provided for @holidayNameHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. Sommerurlaub'**
  String get holidayNameHint;

  /// No description provided for @holidayDays.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, one{1 Tag} other{{count} Tage}}'**
  String holidayDays(int count);

  /// No description provided for @holidayCreated.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, one{1 Cheat Day angelegt} other{{count} Cheat Days angelegt}}'**
  String holidayCreated(int count);

  /// No description provided for @holidayDeleted.
  ///
  /// In de, this message translates to:
  /// **'Urlaub entfernt'**
  String get holidayDeleted;

  /// No description provided for @holidayDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Urlaub entfernen?'**
  String get holidayDeleteTitle;

  /// No description provided for @holidayDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Die Cheat-Day-Markierung wird für alle Tage dieses Urlaubs aufgehoben.'**
  String get holidayDeleteMessage;

  /// No description provided for @holidayRename.
  ///
  /// In de, this message translates to:
  /// **'Umbenennen'**
  String get holidayRename;

  /// No description provided for @holidaySectionCurrent.
  ///
  /// In de, this message translates to:
  /// **'Läuft gerade'**
  String get holidaySectionCurrent;

  /// No description provided for @holidaySectionUpcoming.
  ///
  /// In de, this message translates to:
  /// **'Geplant'**
  String get holidaySectionUpcoming;

  /// No description provided for @holidaySectionPast.
  ///
  /// In de, this message translates to:
  /// **'Vorbei'**
  String get holidaySectionPast;

  /// No description provided for @holidayHasGaps.
  ///
  /// In de, this message translates to:
  /// **'einzelne Tage entfernt'**
  String get holidayHasGaps;

  /// No description provided for @holidayBanner.
  ///
  /// In de, this message translates to:
  /// **'{name} — Cheat Day, wird in Berichten nicht gezählt.'**
  String holidayBanner(String name);

  /// No description provided for @holidayLoadError.
  ///
  /// In de, this message translates to:
  /// **'Urlaub konnte nicht geladen werden'**
  String get holidayLoadError;

  /// No description provided for @holidaySaveError.
  ///
  /// In de, this message translates to:
  /// **'Urlaub konnte nicht gespeichert werden'**
  String get holidaySaveError;

  /// No description provided for @holidayFromCalendar.
  ///
  /// In de, this message translates to:
  /// **'Aus Kalender'**
  String get holidayFromCalendar;

  /// No description provided for @holidayCalendarTitle.
  ///
  /// In de, this message translates to:
  /// **'Kalendereintrag auswählen'**
  String get holidayCalendarTitle;

  /// No description provided for @holidayCalendarHint.
  ///
  /// In de, this message translates to:
  /// **'Es werden nur ganztägige Einträge angezeigt. Die Daten lassen sich vor dem Speichern noch anpassen.'**
  String get holidayCalendarHint;

  /// No description provided for @holidayCalendarEmpty.
  ///
  /// In de, this message translates to:
  /// **'Keine ganztägigen Einträge in deinen Kalendern gefunden.'**
  String get holidayCalendarEmpty;

  /// No description provided for @holidayCalendarDenied.
  ///
  /// In de, this message translates to:
  /// **'Ohne Kalenderzugriff können die Einträge nicht gelesen werden. Du kannst ihn in den Systemeinstellungen erteilen.'**
  String get holidayCalendarDenied;

  /// No description provided for @streakDays.
  ///
  /// In de, this message translates to:
  /// **'{count}-Tage-Streak'**
  String streakDays(int count);

  /// No description provided for @streakStart.
  ///
  /// In de, this message translates to:
  /// **'Starte heute deinen Streak!'**
  String get streakStart;

  /// No description provided for @streakBestLabel.
  ///
  /// In de, this message translates to:
  /// **'Rekord: {count}'**
  String streakBestLabel(int count);

  /// No description provided for @streakMilestoneTitle.
  ///
  /// In de, this message translates to:
  /// **'Meilenstein erreicht!'**
  String get streakMilestoneTitle;

  /// No description provided for @streakMilestoneBody.
  ///
  /// In de, this message translates to:
  /// **'Du hast einen {count}-Tage-Streak geschafft. Weiter so!'**
  String streakMilestoneBody(int count);

  /// No description provided for @serverConfigButton.
  ///
  /// In de, this message translates to:
  /// **'Serverkonfiguration'**
  String get serverConfigButton;

  /// No description provided for @serverConfigTitle.
  ///
  /// In de, this message translates to:
  /// **'Serverkonfiguration'**
  String get serverConfigTitle;

  /// No description provided for @serverConfigDescription.
  ///
  /// In de, this message translates to:
  /// **'Für selbst gehostete Installationen können Sie die App auf Ihre eigenen Neon-PostgREST- und Auth-Endpunkte verweisen. Unverändert lassen, um den Standard-Server zu verwenden.'**
  String get serverConfigDescription;

  /// No description provided for @serverConfigDataApiUrl.
  ///
  /// In de, this message translates to:
  /// **'PostgREST API-URL'**
  String get serverConfigDataApiUrl;

  /// No description provided for @serverConfigAuthBaseUrl.
  ///
  /// In de, this message translates to:
  /// **'Auth-Basis-URL'**
  String get serverConfigAuthBaseUrl;

  /// No description provided for @serverConfigCustomActive.
  ///
  /// In de, this message translates to:
  /// **'Eigener Server aktiv – es werden Ihre eigenen Endpunkte verwendet.'**
  String get serverConfigCustomActive;

  /// No description provided for @serverConfigReset.
  ///
  /// In de, this message translates to:
  /// **'Auf Standardwerte zurücksetzen'**
  String get serverConfigReset;

  /// No description provided for @feedbackTitle.
  ///
  /// In de, this message translates to:
  /// **'Feedback senden'**
  String get feedbackTitle;

  /// No description provided for @feedbackTooltip.
  ///
  /// In de, this message translates to:
  /// **'Feedback senden'**
  String get feedbackTooltip;

  /// No description provided for @feedbackEarlyAccessNote.
  ///
  /// In de, this message translates to:
  /// **'Du nutzt eine Early-Access-Version. Dein Feedback hilft uns, die App zu verbessern!'**
  String get feedbackEarlyAccessNote;

  /// No description provided for @feedbackTypeLabel.
  ///
  /// In de, this message translates to:
  /// **'Typ'**
  String get feedbackTypeLabel;

  /// No description provided for @feedbackTypeBug.
  ///
  /// In de, this message translates to:
  /// **'Fehler'**
  String get feedbackTypeBug;

  /// No description provided for @feedbackTypeFeature.
  ///
  /// In de, this message translates to:
  /// **'Feature-Wunsch'**
  String get feedbackTypeFeature;

  /// No description provided for @feedbackTypeGeneral.
  ///
  /// In de, this message translates to:
  /// **'Allgemein'**
  String get feedbackTypeGeneral;

  /// No description provided for @feedbackRatingLabel.
  ///
  /// In de, this message translates to:
  /// **'Bewertung (optional)'**
  String get feedbackRatingLabel;

  /// No description provided for @feedbackMessageLabel.
  ///
  /// In de, this message translates to:
  /// **'Nachricht'**
  String get feedbackMessageLabel;

  /// No description provided for @feedbackMessageHint.
  ///
  /// In de, this message translates to:
  /// **'Beschreibe den Fehler, deine Idee oder deine Erfahrung…'**
  String get feedbackMessageHint;

  /// No description provided for @feedbackMessageTooShort.
  ///
  /// In de, this message translates to:
  /// **'Bitte mindestens 10 Zeichen eingeben.'**
  String get feedbackMessageTooShort;

  /// No description provided for @feedbackSubmit.
  ///
  /// In de, this message translates to:
  /// **'Absenden'**
  String get feedbackSubmit;

  /// No description provided for @feedbackThankYou.
  ///
  /// In de, this message translates to:
  /// **'Vielen Dank für dein Feedback!'**
  String get feedbackThankYou;

  /// No description provided for @reportsTitle.
  ///
  /// In de, this message translates to:
  /// **'Berichte'**
  String get reportsTitle;

  /// No description provided for @reportsRangeWeek.
  ///
  /// In de, this message translates to:
  /// **'Woche'**
  String get reportsRangeWeek;

  /// No description provided for @reportsRangeMonth.
  ///
  /// In de, this message translates to:
  /// **'Monat'**
  String get reportsRangeMonth;

  /// No description provided for @reportsRangeYear.
  ///
  /// In de, this message translates to:
  /// **'Jahr'**
  String get reportsRangeYear;

  /// No description provided for @reportsRangeAllTime.
  ///
  /// In de, this message translates to:
  /// **'Gesamt'**
  String get reportsRangeAllTime;

  /// No description provided for @reportsSummary.
  ///
  /// In de, this message translates to:
  /// **'Übersicht'**
  String get reportsSummary;

  /// No description provided for @reportsCalorieTrend.
  ///
  /// In de, this message translates to:
  /// **'Kalorientrend'**
  String get reportsCalorieTrend;

  /// No description provided for @reportsMacroAverage.
  ///
  /// In de, this message translates to:
  /// **'Ø Makronährstoffe'**
  String get reportsMacroAverage;

  /// No description provided for @reportsWaterIntake.
  ///
  /// In de, this message translates to:
  /// **'Wasseraufnahme'**
  String get reportsWaterIntake;

  /// No description provided for @reportsBodyWeight.
  ///
  /// In de, this message translates to:
  /// **'Körpergewicht'**
  String get reportsBodyWeight;

  /// No description provided for @reportsMostEatenFoods.
  ///
  /// In de, this message translates to:
  /// **'Top-Lebensmittel'**
  String get reportsMostEatenFoods;

  /// No description provided for @reportsSortCalories.
  ///
  /// In de, this message translates to:
  /// **'kcal'**
  String get reportsSortCalories;

  /// No description provided for @reportsSortCount.
  ///
  /// In de, this message translates to:
  /// **'Häufigkeit'**
  String get reportsSortCount;

  /// No description provided for @reportsSortWeight.
  ///
  /// In de, this message translates to:
  /// **'Gewicht'**
  String get reportsSortWeight;

  /// No description provided for @reportsNoData.
  ///
  /// In de, this message translates to:
  /// **'Keine Daten für diesen Zeitraum.'**
  String get reportsNoData;

  /// No description provided for @reportsAvgCalories.
  ///
  /// In de, this message translates to:
  /// **'Ø tägl. Kalorien'**
  String get reportsAvgCalories;

  /// No description provided for @reportsDaysTracked.
  ///
  /// In de, this message translates to:
  /// **'Tage erfasst'**
  String get reportsDaysTracked;

  /// No description provided for @reportsDaysOnTarget.
  ///
  /// In de, this message translates to:
  /// **'Tage im Ziel'**
  String get reportsDaysOnTarget;

  /// No description provided for @reportsAvgWater.
  ///
  /// In de, this message translates to:
  /// **'Ø tägl. Wasser'**
  String get reportsAvgWater;

  /// No description provided for @reportsGoalLine.
  ///
  /// In de, this message translates to:
  /// **'Ziel'**
  String get reportsGoalLine;

  /// No description provided for @reportsTargetWithBurn.
  ///
  /// In de, this message translates to:
  /// **'Ziel + Verbrannt'**
  String get reportsTargetWithBurn;

  /// No description provided for @reportsBodyFat.
  ///
  /// In de, this message translates to:
  /// **'Körperfett %'**
  String get reportsBodyFat;

  /// No description provided for @reportsCaloriesBurned.
  ///
  /// In de, this message translates to:
  /// **'Verbrannt'**
  String get reportsCaloriesBurned;

  /// No description provided for @reportsConsumed.
  ///
  /// In de, this message translates to:
  /// **'Aufgenommen'**
  String get reportsConsumed;

  /// No description provided for @reportsBalance.
  ///
  /// In de, this message translates to:
  /// **'Bilanz'**
  String get reportsBalance;

  /// No description provided for @reportsUpsellBasic.
  ///
  /// In de, this message translates to:
  /// **'Verfügbar in der Cloud Edition'**
  String get reportsUpsellBasic;

  /// No description provided for @reportsUpsellPro.
  ///
  /// In de, this message translates to:
  /// **'Verfügbar für Pro-Nutzer'**
  String get reportsUpsellPro;

  /// No description provided for @reportsGear.
  ///
  /// In de, this message translates to:
  /// **'Ausrüstung'**
  String get reportsGear;

  /// No description provided for @reportsGearUnused.
  ///
  /// In de, this message translates to:
  /// **'In diesem Zeitraum nicht genutzt'**
  String get reportsGearUnused;

  /// No description provided for @reportsGearLifetime.
  ///
  /// In de, this message translates to:
  /// **'{km} km gesamt'**
  String reportsGearLifetime(Object km);

  /// No description provided for @reportsGearWear.
  ///
  /// In de, this message translates to:
  /// **'{used} von {total} km gesamt'**
  String reportsGearWear(Object total, Object used);

  /// No description provided for @reportsGearWearOver.
  ///
  /// In de, this message translates to:
  /// **'Verschleißbudget aufgebraucht — {km} km gesamt (Budget {total} km)'**
  String reportsGearWearOver(Object km, Object total);

  /// No description provided for @reportsLoading.
  ///
  /// In de, this message translates to:
  /// **'Berichte werden geladen…'**
  String get reportsLoading;

  /// No description provided for @reportsExportTooltip.
  ///
  /// In de, this message translates to:
  /// **'Als CSV exportieren'**
  String get reportsExportTooltip;

  /// No description provided for @calendarExportTooltip.
  ///
  /// In de, this message translates to:
  /// **'Als Kalender exportieren (.ics)'**
  String get calendarExportTooltip;

  /// No description provided for @calendarExportName.
  ///
  /// In de, this message translates to:
  /// **'Dietry — Ernährung'**
  String get calendarExportName;

  /// No description provided for @calendarExportEmpty.
  ///
  /// In de, this message translates to:
  /// **'In diesem Zeitraum wurde nichts erfasst.'**
  String get calendarExportEmpty;

  /// No description provided for @reportsExportSuccess.
  ///
  /// In de, this message translates to:
  /// **'Export erfolgreich'**
  String get reportsExportSuccess;

  /// No description provided for @reportsExportError.
  ///
  /// In de, this message translates to:
  /// **'Export fehlgeschlagen: {error}'**
  String reportsExportError(String error);

  /// No description provided for @macroOnlyMode.
  ///
  /// In de, this message translates to:
  /// **'Nur Makros tracken (kein Kalorienziel)'**
  String get macroOnlyMode;

  /// No description provided for @proteinOnlyMode.
  ///
  /// In de, this message translates to:
  /// **'Nur Eiweiß tracken'**
  String get proteinOnlyMode;

  /// No description provided for @caloriesTooMuch.
  ///
  /// In de, this message translates to:
  /// **'{amount} zu viel'**
  String caloriesTooMuch(String amount);

  /// No description provided for @shareProgressTitle.
  ///
  /// In de, this message translates to:
  /// **'Teile deine Fortschritte'**
  String get shareProgressTitle;

  /// No description provided for @shareTabStreak.
  ///
  /// In de, this message translates to:
  /// **'🔥 Streak'**
  String get shareTabStreak;

  /// No description provided for @shareTabDaily.
  ///
  /// In de, this message translates to:
  /// **'📊 Tägliche Ziele'**
  String get shareTabDaily;

  /// No description provided for @shareButton.
  ///
  /// In de, this message translates to:
  /// **'In sozialen Medien teilen'**
  String get shareButton;

  /// No description provided for @sharing.
  ///
  /// In de, this message translates to:
  /// **'Wird geteilt...'**
  String get sharing;

  /// No description provided for @shareHashtags.
  ///
  /// In de, this message translates to:
  /// **'#Dietry #ErnährungTracking #GesundesLeben'**
  String get shareHashtags;

  /// No description provided for @shareStreakCaption.
  ///
  /// In de, this message translates to:
  /// **'🔥 Ich bin bei {days} Tagen Streak mit Dietry!'**
  String shareStreakCaption(int days);

  /// No description provided for @streakDayText.
  ///
  /// In de, this message translates to:
  /// **'Tag'**
  String get streakDayText;

  /// No description provided for @shareStreakCaptionEnd.
  ///
  /// In de, this message translates to:
  /// **' Tage Streak!'**
  String get shareStreakCaptionEnd;

  /// No description provided for @shareDailyCaption.
  ///
  /// In de, this message translates to:
  /// **'✅ Heute meine Ernährungsziele erreicht!'**
  String get shareDailyCaption;

  /// No description provided for @shareSuccessful.
  ///
  /// In de, this message translates to:
  /// **'✅ Erfolgreich geteilt!'**
  String get shareSuccessful;

  /// No description provided for @shareFailed.
  ///
  /// In de, this message translates to:
  /// **'❌ Teilen fehlgeschlagen. Bitte versuche es erneut.'**
  String get shareFailed;

  /// No description provided for @logFood.
  ///
  /// In de, this message translates to:
  /// **'Eintragen'**
  String get logFood;

  /// No description provided for @nutritionInfo.
  ///
  /// In de, this message translates to:
  /// **'Nährwertinfo'**
  String get nutritionInfo;

  /// No description provided for @per100g.
  ///
  /// In de, this message translates to:
  /// **'pro 100g'**
  String get per100g;

  /// No description provided for @tags.
  ///
  /// In de, this message translates to:
  /// **'Tags'**
  String get tags;

  /// No description provided for @addTag.
  ///
  /// In de, this message translates to:
  /// **'Tag hinzufügen'**
  String get addTag;

  /// No description provided for @tagHint.
  ///
  /// In de, this message translates to:
  /// **'z.B. vegetarisch, vegan, roh...'**
  String get tagHint;

  /// No description provided for @filterByTag.
  ///
  /// In de, this message translates to:
  /// **'Nach Tag filtern'**
  String get filterByTag;

  /// No description provided for @manageTags.
  ///
  /// In de, this message translates to:
  /// **'Tags verwalten'**
  String get manageTags;

  /// No description provided for @noTagsCreated.
  ///
  /// In de, this message translates to:
  /// **'Du hast noch keine Tags erstellt.'**
  String get noTagsCreated;

  /// No description provided for @tagUsageCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =0{Auf keinem Lebensmittel} =1{Auf 1 Lebensmittel} other{Auf {count} Lebensmitteln}}'**
  String tagUsageCount(int count);

  /// No description provided for @deleteTagTitle.
  ///
  /// In de, this message translates to:
  /// **'Tag löschen?'**
  String get deleteTagTitle;

  /// No description provided for @deleteTagConfirm.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =0{\"{name}\" wird endgültig gelöscht.} =1{\"{name}\" wird endgültig gelöscht und von 1 Lebensmittel entfernt.} other{\"{name}\" wird endgültig gelöscht und von {count} Lebensmitteln entfernt.}} Dies kann nicht rückgängig gemacht werden.'**
  String deleteTagConfirm(String name, int count);

  /// No description provided for @tagDeleted.
  ///
  /// In de, this message translates to:
  /// **'Tag gelöscht'**
  String get tagDeleted;

  /// No description provided for @tagDeleteFailed.
  ///
  /// In de, this message translates to:
  /// **'Tag konnte nicht gelöscht werden'**
  String get tagDeleteFailed;

  /// No description provided for @deleteGuestDataTitle.
  ///
  /// In de, this message translates to:
  /// **'Gast-Daten löschen'**
  String get deleteGuestDataTitle;

  /// No description provided for @deleteGuestDataConfirm.
  ///
  /// In de, this message translates to:
  /// **'Alle deine Gast-Daten (Einträge, Ziele, Profil) werden gelöscht und können nicht wiederhergestellt werden. Fortfahren?'**
  String get deleteGuestDataConfirm;

  /// No description provided for @deleteGuestDataSuccess.
  ///
  /// In de, this message translates to:
  /// **'✅ Alle Gast-Daten gelöscht'**
  String get deleteGuestDataSuccess;

  /// No description provided for @migrationDialogTitle.
  ///
  /// In de, this message translates to:
  /// **'Gast-Daten übernehmen?'**
  String get migrationDialogTitle;

  /// No description provided for @migrationDialogContent.
  ///
  /// In de, this message translates to:
  /// **'Du hattest bereits Einträge im Gast-Modus. Diese können auf deinen Account übertragen werden.'**
  String get migrationDialogContent;

  /// No description provided for @migrationTransfer.
  ///
  /// In de, this message translates to:
  /// **'Übernehmen'**
  String get migrationTransfer;

  /// No description provided for @migrationDiscard.
  ///
  /// In de, this message translates to:
  /// **'Verwerfen'**
  String get migrationDiscard;

  /// No description provided for @migrationSuccess.
  ///
  /// In de, this message translates to:
  /// **'✅ {count} Einträge übertragen'**
  String migrationSuccess(int count);

  /// No description provided for @migrationError.
  ///
  /// In de, this message translates to:
  /// **'⚠️ Fehler bei der Migration (Einträge können manuell übernommen werden)'**
  String get migrationError;

  /// No description provided for @upgradeProTitle.
  ///
  /// In de, this message translates to:
  /// **'Dietry Pro'**
  String get upgradeProTitle;

  /// No description provided for @upgradeProReportsDescription.
  ///
  /// In de, this message translates to:
  /// **'Erweiterte Analysen freischalten: Aktivitätsbilanz, Zieleinhaltung, Mahlzeiten-Timing und mehr.'**
  String get upgradeProReportsDescription;

  /// No description provided for @upgradeProProfileDescription.
  ///
  /// In de, this message translates to:
  /// **'Erhalte Zugang zu erweiterten Analysen, detaillierten Reports und allen Pro-Funktionen.'**
  String get upgradeProProfileDescription;

  /// No description provided for @sortBy.
  ///
  /// In de, this message translates to:
  /// **'Sortieren'**
  String get sortBy;

  /// No description provided for @sortAlphabetical.
  ///
  /// In de, this message translates to:
  /// **'Alphabetisch'**
  String get sortAlphabetical;

  /// No description provided for @sortNewest.
  ///
  /// In de, this message translates to:
  /// **'Neueste zuerst'**
  String get sortNewest;

  /// No description provided for @sortRecentlyUsed.
  ///
  /// In de, this message translates to:
  /// **'Zuletzt verwendet'**
  String get sortRecentlyUsed;

  /// No description provided for @searchMyFoodsHint.
  ///
  /// In de, this message translates to:
  /// **'Meine Lebensmittel durchsuchen…'**
  String get searchMyFoodsHint;

  /// No description provided for @noSearchResults.
  ///
  /// In de, this message translates to:
  /// **'Keine Ergebnisse für \"{query}\"'**
  String noSearchResults(String query);

  /// No description provided for @barcodeScanTitle.
  ///
  /// In de, this message translates to:
  /// **'Barcode scannen'**
  String get barcodeScanTitle;

  /// No description provided for @barcodeField.
  ///
  /// In de, this message translates to:
  /// **'Barcode'**
  String get barcodeField;

  /// No description provided for @barcodeHint.
  ///
  /// In de, this message translates to:
  /// **'z.B. 4006381333931'**
  String get barcodeHint;

  /// No description provided for @barcodeScanHint.
  ///
  /// In de, this message translates to:
  /// **'Barcode in den Rahmen halten'**
  String get barcodeScanHint;

  /// No description provided for @barcodeScanConfirm.
  ///
  /// In de, this message translates to:
  /// **'Suchen'**
  String get barcodeScanConfirm;

  /// No description provided for @barcodeNotFound.
  ///
  /// In de, this message translates to:
  /// **'Produkt nicht gefunden'**
  String get barcodeNotFound;

  /// No description provided for @barcodeNotFoundHint.
  ///
  /// In de, this message translates to:
  /// **'Kein Produkt zu diesem Barcode gefunden.'**
  String get barcodeNotFoundHint;

  /// No description provided for @barcodeCreateFood.
  ///
  /// In de, this message translates to:
  /// **'Lebensmittel anlegen'**
  String get barcodeCreateFood;

  /// No description provided for @barcodeCreatePrompt.
  ///
  /// In de, this message translates to:
  /// **'Möchtest du ein neues Lebensmittel mit diesem Barcode anlegen? Die Nährwerte kannst du selbst eingeben oder vom Etikett scannen.'**
  String get barcodeCreatePrompt;

  /// No description provided for @barcodeFoundOff.
  ///
  /// In de, this message translates to:
  /// **'Bei Open Food Facts gefunden'**
  String get barcodeFoundOff;

  /// No description provided for @barcodeImportOff.
  ///
  /// In de, this message translates to:
  /// **'Nährwerte von Open Food Facts importieren?'**
  String get barcodeImportOff;

  /// No description provided for @barcodeImport.
  ///
  /// In de, this message translates to:
  /// **'Importieren'**
  String get barcodeImport;

  /// No description provided for @searchFoodHint.
  ///
  /// In de, this message translates to:
  /// **'Lebensmittel suchen…'**
  String get searchFoodHint;

  /// No description provided for @clearSearch.
  ///
  /// In de, this message translates to:
  /// **'Suche löschen'**
  String get clearSearch;

  /// No description provided for @templates.
  ///
  /// In de, this message translates to:
  /// **'Vorlagen'**
  String get templates;

  /// No description provided for @tabRecent.
  ///
  /// In de, this message translates to:
  /// **'Zuletzt'**
  String get tabRecent;

  /// No description provided for @tabFavorites.
  ///
  /// In de, this message translates to:
  /// **'Favoriten'**
  String get tabFavorites;

  /// No description provided for @tabShortcuts.
  ///
  /// In de, this message translates to:
  /// **'Kurzbefehle'**
  String get tabShortcuts;

  /// No description provided for @noRecentEntries.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Einträge vorhanden.'**
  String get noRecentEntries;

  /// No description provided for @recentTapHint.
  ///
  /// In de, this message translates to:
  /// **'Tippen = sofort eintragen · Gedrückt halten = Menge anpassen'**
  String get recentTapHint;

  /// No description provided for @noFavorites.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Favoriten.\nMarkiere Lebensmittel in der Lebensmittel-Datenbank mit dem Stern-Symbol.'**
  String get noFavorites;

  /// No description provided for @noShortcuts.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Kurzbefehle.\nTippe auf einen Eintrag unter „Zuletzt“ oder „Favoriten“ und wähle „Als Kurzbefehl speichern“.'**
  String get noShortcuts;

  /// No description provided for @shortcutSaved.
  ///
  /// In de, this message translates to:
  /// **'Kurzbefehl „{label}“ gespeichert'**
  String shortcutSaved(String label);

  /// No description provided for @shortcut.
  ///
  /// In de, this message translates to:
  /// **'Kurzbefehl'**
  String get shortcut;

  /// No description provided for @macroProteinShort.
  ///
  /// In de, this message translates to:
  /// **'P'**
  String get macroProteinShort;

  /// No description provided for @macroFatShort.
  ///
  /// In de, this message translates to:
  /// **'F'**
  String get macroFatShort;

  /// No description provided for @macroCarbsShort.
  ///
  /// In de, this message translates to:
  /// **'K'**
  String get macroCarbsShort;

  /// No description provided for @portion.
  ///
  /// In de, this message translates to:
  /// **'Portion'**
  String get portion;

  /// No description provided for @portions.
  ///
  /// In de, this message translates to:
  /// **'Portionen'**
  String get portions;

  /// No description provided for @scanNutritionLabel.
  ///
  /// In de, this message translates to:
  /// **'Nährwertetikett scannen'**
  String get scanNutritionLabel;

  /// No description provided for @suggestionsHint.
  ///
  /// In de, this message translates to:
  /// **'Häufig auch:'**
  String get suggestionsHint;

  /// No description provided for @shortOnProtein.
  ///
  /// In de, this message translates to:
  /// **'Zu wenig Eiweiß:'**
  String get shortOnProtein;

  /// No description provided for @shortOnCarbs.
  ///
  /// In de, this message translates to:
  /// **'Zu wenig Kohlenhydrate:'**
  String get shortOnCarbs;

  /// No description provided for @shortOnFat.
  ///
  /// In de, this message translates to:
  /// **'Zu wenig Fett:'**
  String get shortOnFat;

  /// No description provided for @searchActivityHint.
  ///
  /// In de, this message translates to:
  /// **'Aktivitäten suchen…'**
  String get searchActivityHint;

  /// No description provided for @noRecentActivities.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Aktivitäten vorhanden.'**
  String get noRecentActivities;

  /// No description provided for @noFavoriteActivities.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Lieblings-Aktivitäten.\nMarkiere Aktivitäten in der Datenbank mit dem Stern-Symbol.'**
  String get noFavoriteActivities;

  /// No description provided for @noActivityShortcuts.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Kurzbefehle.\nTippe auf einen Eintrag unter „Zuletzt“ oder „Favoriten“ und wähle „Als Kurzbefehl speichern“.'**
  String get noActivityShortcuts;

  /// No description provided for @activityAdded.
  ///
  /// In de, this message translates to:
  /// **'„{name}\" hinzugefügt'**
  String activityAdded(String name);

  /// No description provided for @durationMinutes.
  ///
  /// In de, this message translates to:
  /// **'Dauer (Min)'**
  String get durationMinutes;

  /// No description provided for @noKcalEstimate.
  ///
  /// In de, this message translates to:
  /// **'Gewicht setzen für kcal-Schätzung'**
  String get noKcalEstimate;

  /// No description provided for @tutorialSkip.
  ///
  /// In de, this message translates to:
  /// **'Überspringen'**
  String get tutorialSkip;

  /// No description provided for @tutorialNext.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get tutorialNext;

  /// No description provided for @tutorialDone.
  ///
  /// In de, this message translates to:
  /// **'Verstanden'**
  String get tutorialDone;

  /// No description provided for @tutorialOverviewTitle.
  ///
  /// In de, this message translates to:
  /// **'Deine Tagesübersicht'**
  String get tutorialOverviewTitle;

  /// No description provided for @tutorialOverviewBody.
  ///
  /// In de, this message translates to:
  /// **'Sieh Kalorien, Makros und Wasser auf einen Blick und wechsle zwischen den Tagen.'**
  String get tutorialOverviewBody;

  /// No description provided for @tutorialFoodTitle.
  ///
  /// In de, this message translates to:
  /// **'Mahlzeiten erfassen'**
  String get tutorialFoodTitle;

  /// No description provided for @tutorialFoodBody.
  ///
  /// In de, this message translates to:
  /// **'Trag hier alles ein, was du isst – Lebensmittel suchen, Etiketten scannen oder frühere Mahlzeiten wiederholen.'**
  String get tutorialFoodBody;

  /// No description provided for @tutorialActivitiesTitle.
  ///
  /// In de, this message translates to:
  /// **'Aktivitäten erfassen'**
  String get tutorialActivitiesTitle;

  /// No description provided for @tutorialActivitiesBody.
  ///
  /// In de, this message translates to:
  /// **'Erfasse Sport und Bewegung, um sie in deine Tagesbilanz einzurechnen.'**
  String get tutorialActivitiesBody;

  /// No description provided for @tutorialReportsTitle.
  ///
  /// In de, this message translates to:
  /// **'Deinen Fortschritt sehen'**
  String get tutorialReportsTitle;

  /// No description provided for @tutorialReportsBody.
  ///
  /// In de, this message translates to:
  /// **'Diagramme und Trends zeigen, wie sich deine Ernährung über die Zeit entwickelt.'**
  String get tutorialReportsBody;

  /// No description provided for @tutorialAddTitle.
  ///
  /// In de, this message translates to:
  /// **'Eintrag hinzufügen'**
  String get tutorialAddTitle;

  /// No description provided for @tutorialAddBody.
  ///
  /// In de, this message translates to:
  /// **'Tippe jederzeit auf das +, um schnell eine Mahlzeit zu erfassen.'**
  String get tutorialAddBody;

  /// No description provided for @replayTutorialTitle.
  ///
  /// In de, this message translates to:
  /// **'Tutorial erneut anzeigen'**
  String get replayTutorialTitle;

  /// No description provided for @replayTutorialSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Die kurze App-Tour wiederholen'**
  String get replayTutorialSubtitle;

  /// No description provided for @estimateLabel.
  ///
  /// In de, this message translates to:
  /// **'Wie sicher?'**
  String get estimateLabel;

  /// No description provided for @estimateNone.
  ///
  /// In de, this message translates to:
  /// **'Genau'**
  String get estimateNone;

  /// No description provided for @estimateLow.
  ///
  /// In de, this message translates to:
  /// **'Ziemlich sicher'**
  String get estimateLow;

  /// No description provided for @estimateMedium.
  ///
  /// In de, this message translates to:
  /// **'Ungefähr'**
  String get estimateMedium;

  /// No description provided for @estimateHigh.
  ///
  /// In de, this message translates to:
  /// **'Geschätzt'**
  String get estimateHigh;

  /// No description provided for @describeMealTitle.
  ///
  /// In de, this message translates to:
  /// **'Mahlzeit beschreiben'**
  String get describeMealTitle;

  /// No description provided for @describeMealIntro.
  ///
  /// In de, this message translates to:
  /// **'Beschreibe, was du gegessen hast – wir schlagen passende Einträge vor. Sie werden als Schätzung erfasst.'**
  String get describeMealIntro;

  /// No description provided for @describeMealHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. Reis mit Paprika und Erbsen, zwei Teller'**
  String get describeMealHint;

  /// No description provided for @describeMealSuggest.
  ///
  /// In de, this message translates to:
  /// **'Vorschläge erstellen'**
  String get describeMealSuggest;

  /// No description provided for @describeMealNoMatch.
  ///
  /// In de, this message translates to:
  /// **'Kein Treffer'**
  String get describeMealNoMatch;

  /// No description provided for @describeMealEmpty.
  ///
  /// In de, this message translates to:
  /// **'Nichts erkannt – nenne die Lebensmittel.'**
  String get describeMealEmpty;

  /// No description provided for @describeMealAddAll.
  ///
  /// In de, this message translates to:
  /// **'Zum Tagebuch hinzufügen'**
  String get describeMealAddAll;

  /// No description provided for @describeMealCreateFood.
  ///
  /// In de, this message translates to:
  /// **'Neu anlegen'**
  String get describeMealCreateFood;

  /// No description provided for @describeMealVoice.
  ///
  /// In de, this message translates to:
  /// **'Sprechen'**
  String get describeMealVoice;

  /// No description provided for @voiceUnavailable.
  ///
  /// In de, this message translates to:
  /// **'Spracheingabe ist auf diesem Gerät nicht verfügbar.'**
  String get voiceUnavailable;

  /// No description provided for @aiMealTitle.
  ///
  /// In de, this message translates to:
  /// **'KI-Mahlzeitenerkennung'**
  String get aiMealTitle;

  /// No description provided for @aiMealDescription.
  ///
  /// In de, this message translates to:
  /// **'Wandelt deine Beschreibung mit einem privaten Modell direkt auf dem Gerät in Einträge um (Beta).'**
  String get aiMealDescription;

  /// No description provided for @aiMealEnable.
  ///
  /// In de, this message translates to:
  /// **'Aktivieren (~230 MB)'**
  String get aiMealEnable;

  /// No description provided for @aiMealDownloading.
  ///
  /// In de, this message translates to:
  /// **'Wird geladen …'**
  String get aiMealDownloading;

  /// No description provided for @aiMealReady.
  ///
  /// In de, this message translates to:
  /// **'Bereit'**
  String get aiMealReady;

  /// No description provided for @aiMealRemove.
  ///
  /// In de, this message translates to:
  /// **'Entfernen'**
  String get aiMealRemove;

  /// No description provided for @aiModelDownloadFailed.
  ///
  /// In de, this message translates to:
  /// **'Download fehlgeschlagen. Bitte erneut versuchen.'**
  String get aiModelDownloadFailed;

  /// No description provided for @estimateProbUnderGoal.
  ///
  /// In de, this message translates to:
  /// **'≈ {pct}% unter deinem Ziel'**
  String estimateProbUnderGoal(int pct);

  /// No description provided for @gearTitle.
  ///
  /// In de, this message translates to:
  /// **'Ausrüstung'**
  String get gearTitle;

  /// No description provided for @gearAdd.
  ///
  /// In de, this message translates to:
  /// **'Ausrüstung hinzufügen'**
  String get gearAdd;

  /// No description provided for @gearEdit.
  ///
  /// In de, this message translates to:
  /// **'Ausrüstung bearbeiten'**
  String get gearEdit;

  /// No description provided for @gearEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Ausrüstung. Lege ein Paar Laufschuhe oder ein Rad an, um Kilometer und Zeit dafür zu sammeln.'**
  String get gearEmpty;

  /// No description provided for @gearNameLabel.
  ///
  /// In de, this message translates to:
  /// **'Name'**
  String get gearNameLabel;

  /// No description provided for @gearNameHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. Nike Pegasus 41'**
  String get gearNameHint;

  /// No description provided for @gearCategory.
  ///
  /// In de, this message translates to:
  /// **'Kategorie'**
  String get gearCategory;

  /// No description provided for @gearCategoryShoes.
  ///
  /// In de, this message translates to:
  /// **'Schuhe'**
  String get gearCategoryShoes;

  /// No description provided for @gearCategoryBike.
  ///
  /// In de, this message translates to:
  /// **'Fahrrad'**
  String get gearCategoryBike;

  /// No description provided for @gearCategoryOther.
  ///
  /// In de, this message translates to:
  /// **'Sonstiges'**
  String get gearCategoryOther;

  /// No description provided for @gearDefaultActivity.
  ///
  /// In de, this message translates to:
  /// **'Automatisch zuordnen bei'**
  String get gearDefaultActivity;

  /// No description provided for @gearDefaultActivityHelp.
  ///
  /// In de, this message translates to:
  /// **'Importierte Workouts dieses Typs bekommen diese Ausrüstung automatisch.'**
  String get gearDefaultActivityHelp;

  /// No description provided for @gearInitialDistance.
  ///
  /// In de, this message translates to:
  /// **'Vorhandene Distanz (optional)'**
  String get gearInitialDistance;

  /// No description provided for @gearInitialDistanceHelp.
  ///
  /// In de, this message translates to:
  /// **'Kilometer, die schon vor dem Tracking darauf waren.'**
  String get gearInitialDistanceHelp;

  /// No description provided for @gearRetireAt.
  ///
  /// In de, this message translates to:
  /// **'Austauschen bei (optional)'**
  String get gearRetireAt;

  /// No description provided for @gearRetireAtHelp.
  ///
  /// In de, this message translates to:
  /// **'Laufschuhe halten typischerweise 600–800 km.'**
  String get gearRetireAtHelp;

  /// No description provided for @gearRetired.
  ///
  /// In de, this message translates to:
  /// **'Ausgemustert'**
  String get gearRetired;

  /// No description provided for @gearRetire.
  ///
  /// In de, this message translates to:
  /// **'Ausmustern'**
  String get gearRetire;

  /// No description provided for @gearUnretire.
  ///
  /// In de, this message translates to:
  /// **'Wieder aktivieren'**
  String get gearUnretire;

  /// No description provided for @gearNone.
  ///
  /// In de, this message translates to:
  /// **'Keine'**
  String get gearNone;

  /// No description provided for @gearFieldLabel.
  ///
  /// In de, this message translates to:
  /// **'Ausrüstung (optional)'**
  String get gearFieldLabel;

  /// No description provided for @gearStats.
  ///
  /// In de, this message translates to:
  /// **'{km} km · {hours} h · {count} Aktivitäten'**
  String gearStats(String km, String hours, int count);

  /// No description provided for @gearWearBudget.
  ///
  /// In de, this message translates to:
  /// **'{used} von {total} km'**
  String gearWearBudget(String used, String total);

  /// No description provided for @gearDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Ausrüstung löschen?'**
  String get gearDeleteTitle;

  /// No description provided for @gearDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Die damit erfassten Aktivitäten bleiben erhalten, verlieren aber die Zuordnung.'**
  String get gearDeleteMessage;

  /// No description provided for @gearOfflineHint.
  ///
  /// In de, this message translates to:
  /// **'Ausrüstung kann offline nicht geändert werden.'**
  String get gearOfflineHint;

  /// No description provided for @describeMealApproximate.
  ///
  /// In de, this message translates to:
  /// **'ungefähr'**
  String get describeMealApproximate;

  /// No description provided for @describeMealSubstituteHint.
  ///
  /// In de, this message translates to:
  /// **'Dieses Lebensmittel wurde nicht gefunden. Das Modell hat einen ähnlichen Ersatz vorgeschlagen — bitte prüfen.'**
  String get describeMealSubstituteHint;

  /// No description provided for @gearAssignPrompt.
  ///
  /// In de, this message translates to:
  /// **'Welche Ausrüstung?'**
  String get gearAssignPrompt;

  /// No description provided for @activityLabel.
  ///
  /// In de, this message translates to:
  /// **'Aktivität'**
  String get activityLabel;

  /// No description provided for @activityVisibilityLegend.
  ///
  /// In de, this message translates to:
  /// **'🌍 öffentlich  🕐 ausstehend  👤 privat'**
  String get activityVisibilityLegend;

  /// No description provided for @startTime.
  ///
  /// In de, this message translates to:
  /// **'Startzeit'**
  String get startTime;

  /// No description provided for @duration.
  ///
  /// In de, this message translates to:
  /// **'Dauer'**
  String get duration;

  /// No description provided for @minutes.
  ///
  /// In de, this message translates to:
  /// **'Minuten'**
  String get minutes;

  /// No description provided for @durationHelp.
  ///
  /// In de, this message translates to:
  /// **'Wie lange war die Aktivität?'**
  String get durationHelp;

  /// No description provided for @caloriesOptional.
  ///
  /// In de, this message translates to:
  /// **'Kalorien (optional)'**
  String get caloriesOptional;

  /// No description provided for @autoEstimatedWeight.
  ///
  /// In de, this message translates to:
  /// **'Wird automatisch geschätzt ({weight} kg)'**
  String autoEstimatedWeight(String weight);

  /// No description provided for @estimatedBurnedCalories.
  ///
  /// In de, this message translates to:
  /// **'Geschätzte verbrannte Kalorien'**
  String get estimatedBurnedCalories;

  /// No description provided for @distanceOptional.
  ///
  /// In de, this message translates to:
  /// **'Distanz (optional)'**
  String get distanceOptional;

  /// No description provided for @distanceCovered.
  ///
  /// In de, this message translates to:
  /// **'Zurückgelegte Distanz'**
  String get distanceCovered;

  /// No description provided for @activityNotesHint.
  ///
  /// In de, this message translates to:
  /// **'z.B. Ort, Intensität, Besonderheiten...'**
  String get activityNotesHint;

  /// No description provided for @totalForAmount.
  ///
  /// In de, this message translates to:
  /// **'Gesamt für {amount}:'**
  String totalForAmount(String amount);

  /// No description provided for @manageDatabase.
  ///
  /// In de, this message translates to:
  /// **'Datenbank verwalten'**
  String get manageDatabase;

  /// No description provided for @searchFood.
  ///
  /// In de, this message translates to:
  /// **'Lebensmittel suchen'**
  String get searchFood;

  /// No description provided for @noResults.
  ///
  /// In de, this message translates to:
  /// **'Keine Ergebnisse'**
  String get noResults;

  /// No description provided for @searchWaking.
  ///
  /// In de, this message translates to:
  /// **'Datenbank wird geweckt …'**
  String get searchWaking;

  /// No description provided for @searchUnreachable.
  ///
  /// In de, this message translates to:
  /// **'Die Datenbank ist gerade nicht erreichbar.'**
  String get searchUnreachable;

  /// No description provided for @searchRetry.
  ///
  /// In de, this message translates to:
  /// **'Erneut versuchen'**
  String get searchRetry;

  /// No description provided for @options.
  ///
  /// In de, this message translates to:
  /// **'Optionen'**
  String get options;

  /// No description provided for @resultsCount.
  ///
  /// In de, this message translates to:
  /// **'{count} Ergebnisse'**
  String resultsCount(int count);

  /// No description provided for @addToDbTip.
  ///
  /// In de, this message translates to:
  /// **'Tipp: Zur Datenbank hinzufügen'**
  String get addToDbTip;

  /// No description provided for @addToDbTipBody.
  ///
  /// In de, this message translates to:
  /// **'Nach dem Ausfüllen kannst du dieses Lebensmittel für die Zukunft speichern!'**
  String get addToDbTipBody;

  /// No description provided for @enterName.
  ///
  /// In de, this message translates to:
  /// **'Bitte Name eingeben'**
  String get enterName;

  /// No description provided for @enterAmount.
  ///
  /// In de, this message translates to:
  /// **'Bitte Menge eingeben'**
  String get enterAmount;

  /// No description provided for @invalidAmount.
  ///
  /// In de, this message translates to:
  /// **'Ungültige Menge'**
  String get invalidAmount;

  /// No description provided for @enterNutritionPer100.
  ///
  /// In de, this message translates to:
  /// **'Alle Nährwerte pro 100g bzw. 100ml angeben'**
  String get enterNutritionPer100;

  /// No description provided for @nutritionalValues.
  ///
  /// In de, this message translates to:
  /// **'Nährwerte'**
  String get nutritionalValues;

  /// No description provided for @optionalSection.
  ///
  /// In de, this message translates to:
  /// **'Optional'**
  String get optionalSection;

  /// No description provided for @saveFoodForFuture.
  ///
  /// In de, this message translates to:
  /// **'Speichere dieses Lebensmittel für zukünftige Verwendung'**
  String get saveFoodForFuture;

  /// No description provided for @activityTotal.
  ///
  /// In de, this message translates to:
  /// **'Gesamt'**
  String get activityTotal;

  /// No description provided for @measuredOn.
  ///
  /// In de, this message translates to:
  /// **'Gemessen am: {date}'**
  String measuredOn(String date);

  /// No description provided for @quickEstimate.
  ///
  /// In de, this message translates to:
  /// **'Schätzen'**
  String get quickEstimate;

  /// No description provided for @quickEstimateTitle.
  ///
  /// In de, this message translates to:
  /// **'Schnelle Schätzung'**
  String get quickEstimateTitle;

  /// No description provided for @quickEstimateHint.
  ///
  /// In de, this message translates to:
  /// **'Nur ein Log-Eintrag — deine Lebensmittel-Datenbank bleibt unberührt.'**
  String get quickEstimateHint;

  /// No description provided for @quickEstimateBasisTotal.
  ///
  /// In de, this message translates to:
  /// **'Gesamt'**
  String get quickEstimateBasisTotal;

  /// No description provided for @quickEstimateBasisPer100.
  ///
  /// In de, this message translates to:
  /// **'Pro 100'**
  String get quickEstimateBasisPer100;

  /// No description provided for @quickEstimateWeightOptional.
  ///
  /// In de, this message translates to:
  /// **'Gewicht (optional)'**
  String get quickEstimateWeightOptional;

  /// No description provided for @quickEstimateNeedsValue.
  ///
  /// In de, this message translates to:
  /// **'Mindestens einen Nährwert angeben'**
  String get quickEstimateNeedsValue;

  /// No description provided for @quickEstimateLogQuery.
  ///
  /// In de, this message translates to:
  /// **'\"{query}\" schätzen'**
  String quickEstimateLogQuery(String query);

  /// No description provided for @entryToFoodUpdate.
  ///
  /// In de, this message translates to:
  /// **'Auch im Lebensmittel korrigieren'**
  String get entryToFoodUpdate;

  /// No description provided for @entryToFoodUpdateSubtitle.
  ///
  /// In de, this message translates to:
  /// **'\"{name}\" übernimmt diese Werte pro 100.'**
  String entryToFoodUpdateSubtitle(String name);

  /// No description provided for @entryToFoodCopy.
  ///
  /// In de, this message translates to:
  /// **'Korrigierte Kopie speichern'**
  String get entryToFoodCopy;

  /// No description provided for @entryToFoodCopySubtitle.
  ///
  /// In de, this message translates to:
  /// **'\"{name}\" gehört dir nicht. Dieser Eintrag zeigt danach auf deine Kopie.'**
  String entryToFoodCopySubtitle(String name);

  /// No description provided for @entryToFoodCreate.
  ///
  /// In de, this message translates to:
  /// **'Zu meinen Lebensmitteln hinzufügen'**
  String get entryToFoodCreate;

  /// No description provided for @entryToFoodCreateSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Legt ein Lebensmittel aus diesen Werten pro 100 an und verknüpft diesen Eintrag damit.'**
  String get entryToFoodCreateSubtitle;

  /// No description provided for @entryToFoodUpdated.
  ///
  /// In de, this message translates to:
  /// **'Lebensmittel aktualisiert'**
  String get entryToFoodUpdated;

  /// No description provided for @entryToFoodCreated.
  ///
  /// In de, this message translates to:
  /// **'\"{name}\" zu deinen Lebensmitteln hinzugefügt'**
  String entryToFoodCreated(String name);

  /// No description provided for @entryToFoodMicrosNote.
  ///
  /// In de, this message translates to:
  /// **'Mikronährstoffe werden nicht übertragen.'**
  String get entryToFoodMicrosNote;

  /// No description provided for @exerciseCreditTitle.
  ///
  /// In de, this message translates to:
  /// **'Sport-Anrechnung'**
  String get exerciseCreditTitle;

  /// No description provided for @exerciseCreditSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Wie viel von verbrannten Kalorien auf dein Tagesbudget angerechnet wird.'**
  String get exerciseCreditSubtitle;

  /// No description provided for @exerciseCreditExplainer.
  ///
  /// In de, this message translates to:
  /// **'Verbrannte Kalorien sind eine Schätzung – und ein Teil davon steckt schon in deinem Ziel, wenn dieses aus einem Aktivitätslevel berechnet wurde. Dazu spart der Körper einen Teil des Mehrverbrauchs an anderer Stelle wieder ein. Ein Faktor unter 100 % rechnet das ein.'**
  String get exerciseCreditExplainer;

  /// No description provided for @exerciseCreditFieldLabel.
  ///
  /// In de, this message translates to:
  /// **'Anteil der verbrannten Kalorien (%)'**
  String get exerciseCreditFieldLabel;

  /// No description provided for @exerciseCreditFieldHelper.
  ///
  /// In de, this message translates to:
  /// **'0 = Training zählt gar nicht, 100 = jede Kalorie zählt.'**
  String get exerciseCreditFieldHelper;

  /// No description provided for @exerciseCreditInvalid.
  ///
  /// In de, this message translates to:
  /// **'Bitte einen Wert zwischen 0 und 200 eingeben'**
  String get exerciseCreditInvalid;

  /// No description provided for @exerciseCreditFull.
  ///
  /// In de, this message translates to:
  /// **'Alles (100 %)'**
  String get exerciseCreditFull;

  /// No description provided for @exerciseCreditUseDefault.
  ///
  /// In de, this message translates to:
  /// **'Standard verwenden ({value})'**
  String exerciseCreditUseDefault(String value);

  /// No description provided for @exerciseCreditFollowDay.
  ///
  /// In de, this message translates to:
  /// **'Dem Tag folgen ({value})'**
  String exerciseCreditFollowDay(String value);

  /// No description provided for @exerciseCreditDayTitle.
  ///
  /// In de, this message translates to:
  /// **'Anrechnung an diesem Tag'**
  String get exerciseCreditDayTitle;

  /// No description provided for @exerciseCreditDayFromProfile.
  ///
  /// In de, this message translates to:
  /// **'{value} · dein Standard'**
  String exerciseCreditDayFromProfile(String value);

  /// No description provided for @exerciseCreditDayOwn.
  ///
  /// In de, this message translates to:
  /// **'{value} · nur an diesem Tag'**
  String exerciseCreditDayOwn(String value);

  /// No description provided for @exerciseCreditActivityTitle.
  ///
  /// In de, this message translates to:
  /// **'Anrechnung dieser Aktivität'**
  String get exerciseCreditActivityTitle;

  /// No description provided for @exerciseCreditActivityOwn.
  ///
  /// In de, this message translates to:
  /// **'{value} · nur diese Aktivität'**
  String exerciseCreditActivityOwn(String value);

  /// No description provided for @exerciseCreditSaveFailed.
  ///
  /// In de, this message translates to:
  /// **'Die Sport-Anrechnung konnte nicht gespeichert werden'**
  String get exerciseCreditSaveFailed;

  /// No description provided for @caloriesCreditedOf.
  ///
  /// In de, this message translates to:
  /// **'{credited} von {burned} kcal'**
  String caloriesCreditedOf(String credited, String burned);

  /// No description provided for @exerciseCreditOfBurned.
  ///
  /// In de, this message translates to:
  /// **'von {burned} kcal'**
  String exerciseCreditOfBurned(String burned);

  /// No description provided for @editDone.
  ///
  /// In de, this message translates to:
  /// **'Fertig'**
  String get editDone;

  /// No description provided for @editDiscardedInvalid.
  ///
  /// In de, this message translates to:
  /// **'Ungültige Eingabe — der bisherige Wert bleibt'**
  String get editDiscardedInvalid;

  /// No description provided for @foodImageNone.
  ///
  /// In de, this message translates to:
  /// **'Kein Bild'**
  String get foodImageNone;

  /// No description provided for @foodImagePick.
  ///
  /// In de, this message translates to:
  /// **'Bild wählen'**
  String get foodImagePick;

  /// No description provided for @foodImageUploaded.
  ///
  /// In de, this message translates to:
  /// **'Bild hochgeladen'**
  String get foodImageUploaded;

  /// No description provided for @foodImageDeleted.
  ///
  /// In de, this message translates to:
  /// **'Bild gelöscht'**
  String get foodImageDeleted;

  /// No description provided for @foodImageUploadFailed.
  ///
  /// In de, this message translates to:
  /// **'Bild konnte nicht hochgeladen werden'**
  String get foodImageUploadFailed;

  /// No description provided for @foodImageDeleteFailed.
  ///
  /// In de, this message translates to:
  /// **'Bild konnte nicht gelöscht werden'**
  String get foodImageDeleteFailed;

  /// No description provided for @foodImageReadFailed.
  ///
  /// In de, this message translates to:
  /// **'Die Bilddatei konnte nicht gelesen werden'**
  String get foodImageReadFailed;

  /// No description provided for @foodImagePickFailed.
  ///
  /// In de, this message translates to:
  /// **'Das Bild konnte nicht geladen werden'**
  String get foodImagePickFailed;

  /// No description provided for @foodImagePickUnavailableLinux.
  ///
  /// In de, this message translates to:
  /// **'Bilderauswahl unter Linux nicht verfügbar. Bitte stelle sicher, dass ein Standard-Dateimanager installiert ist.'**
  String get foodImagePickUnavailableLinux;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
