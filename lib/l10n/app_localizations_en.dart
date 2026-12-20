// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Dietry';

  @override
  String get overviewTitle => 'Overview';

  @override
  String get addFoodTitle => 'Add Food';

  @override
  String get nutrientCalories => 'Calories';

  @override
  String get nutrientProtein => 'Protein';

  @override
  String get nutrientFat => 'Fat';

  @override
  String get nutrientCarbs => 'Carbohydrates';

  @override
  String get nutrientFiber => 'Fiber';

  @override
  String get nutrientSugar => 'Sugar';

  @override
  String get nutrientSalt => 'Salt';

  @override
  String get nutrientSaturatedFat => 'Saturated Fat';

  @override
  String get ofWhichCarbs => 'of which sugar';

  @override
  String get ofWhichFat => 'of which saturated';

  @override
  String get satFatExceedsFat => 'Can\'t exceed total fat';

  @override
  String get goal => 'Goal';

  @override
  String get consumed => 'Consumed';

  @override
  String get remaining => 'Remaining';

  @override
  String get goalReached => 'Goal reached';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get moveOrCopy => 'Move or copy';

  @override
  String get copy => 'Copy';

  @override
  String get move => 'Move';

  @override
  String get pickDate => 'Pick date…';

  @override
  String get daySectionLabel => 'Day';

  @override
  String get mealSectionLabel => 'Meal';

  @override
  String get entryCopied => 'Entry copied';

  @override
  String get entryMoved => 'Entry moved';

  @override
  String get activityCopied => 'Activity copied';

  @override
  String get activityMoved => 'Activity moved';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get saving => 'Saving...';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get add => 'Add';

  @override
  String get requiredField => 'Required';

  @override
  String errorPrefix(String error) {
    return 'Error: $error';
  }

  @override
  String get previousDay => 'Previous Day';

  @override
  String get nextDay => 'Next Day';

  @override
  String get loading => 'Loading...';

  @override
  String get navOverview => 'Overview';

  @override
  String get navEntries => 'Entries';

  @override
  String get navActivities => 'Activities';

  @override
  String get navReports => 'Reports';

  @override
  String get mealBreakfast => 'Breakfast';

  @override
  String get mealLunch => 'Lunch';

  @override
  String get mealDinner => 'Dinner';

  @override
  String get mealSnack => 'Snack';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get activityLevelSedentary => 'Sedentary (Office job)';

  @override
  String get activityLevelLight => 'Light (1-3x/week exercise)';

  @override
  String get activityLevelModerate => 'Moderate (3-5x/week exercise)';

  @override
  String get activityLevelActive => 'Active (6-7x/week exercise)';

  @override
  String get activityLevelVeryActive => 'Very active (2x daily training)';

  @override
  String get activityDailySedentary => 'Mostly sitting (e.g. office)';

  @override
  String get activityDailyLight => 'Partly standing or walking';

  @override
  String get activityDailyModerate =>
      'On your feet a lot (e.g. nursing, hospitality)';

  @override
  String get activityDailyActive => 'Physical work (e.g. trades)';

  @override
  String get activityDailyVeryActive =>
      'Heavy physical work (e.g. construction)';

  @override
  String get weightGoalLose => 'Lose Weight (0.5 kg/week)';

  @override
  String get weightGoalMaintain => 'Maintain Weight';

  @override
  String get weightGoalGain => 'Gain Weight (Build Muscle)';

  @override
  String get caloriesBurned => 'Burned';

  @override
  String get netCalories => 'Net';

  @override
  String get date => 'Date';

  @override
  String get noGoalTitle => 'No Nutrition Goal';

  @override
  String get noGoalMessage =>
      'Create your first nutrition goal to track your progress.';

  @override
  String get createGoal => 'Create Nutrition Goal';

  @override
  String get entriesTitle => 'Entries';

  @override
  String get entriesEmpty => 'No entries yet';

  @override
  String get entriesEmptyHint => 'Add your first meal!';

  @override
  String get deleteEntryTitle => 'Delete Entry?';

  @override
  String deleteEntryConfirm(String name) {
    return 'Do you really want to delete \"$name\"?';
  }

  @override
  String get entryDeleted => 'Entry deleted';

  @override
  String get mealTemplateReplaceTitle => 'Replace the entries?';

  @override
  String mealTemplateReplaceBody(int count, String name) {
    return '$count entries become one portion of \"$name\". The day\'s nutrition stays the same.';
  }

  @override
  String get mealTemplateReplaceConfirm => 'Replace';

  @override
  String get mealTemplateReplaceKeep => 'Keep';

  @override
  String get mealTemplateReplaced => 'Entries replaced with the template';

  @override
  String get mealTemplateFromEntries => 'Save as meal template';

  @override
  String get mealTemplateFromEntriesTooltip =>
      'Pick entries and save them as a meal template';

  @override
  String mealTemplateSelectionCount(int count) {
    return '$count selected';
  }

  @override
  String get mealTemplateSelectionEmpty => 'Nothing selected';

  @override
  String repeatYesterdaysMeal(String meal) {
    return 'Repeat yesterday\'s $meal';
  }

  @override
  String repeatTodaysMeal(String meal) {
    return 'Repeat today\'s $meal';
  }

  @override
  String get repeatSelectTitle => 'Select items to repeat';

  @override
  String repeatSelectedCount(int count) {
    return 'Repeat ($count)';
  }

  @override
  String get selectAll => 'Select all';

  @override
  String get deselectAll => 'Deselect all';

  @override
  String get myFoods => 'My Foods';

  @override
  String get addEntry => 'Log Food';

  @override
  String get mealTemplates => 'Meal Templates';

  @override
  String get activitiesTitle => 'Activities';

  @override
  String get activitiesEmpty => 'No Activities';

  @override
  String get activitiesEmptyHint => 'Add your first activity!';

  @override
  String get deleteActivityTitle => 'Delete Activity?';

  @override
  String deleteActivityConfirm(String name) {
    return 'Do you really want to delete \"$name\"?';
  }

  @override
  String get activityDeleted => 'Activity deleted';

  @override
  String get addActivity => 'Add Activity';

  @override
  String get myActivities => 'My Activities';

  @override
  String get activityQuickAdd => 'Quick Add Activity';

  @override
  String importHealthConnect(String healthApp) {
    return 'Import from $healthApp';
  }

  @override
  String get healthConnectImporting => 'Importing activities...';

  @override
  String get healthConnectNoResults => 'No new activities found';

  @override
  String healthConnectSuccess(int count) {
    return '$count activities imported';
  }

  @override
  String healthConnectError(String error) {
    return 'Import failed: $error';
  }

  @override
  String healthConnectUnavailable(String healthApp) {
    return '$healthApp not available on this device';
  }

  @override
  String healthConnectSuccessBody(int count) {
    return '$count measurements imported';
  }

  @override
  String get healthConnectImportingBody => 'Importing measurements...';

  @override
  String get healthConnectNoResultsBody => 'No new measurements found';

  @override
  String get dataSourcesTitle => 'Data sources';

  @override
  String healthConnectToggleTitle(String healthApp) {
    return '$healthApp import';
  }

  @override
  String get healthConnectToggleSubtitle =>
      'Pulls activities and body measurements when refreshing.';

  @override
  String get addFoodScreenTitle => 'Log Food';

  @override
  String get searchHint => 'e.g., Apple, Rice, Chicken...';

  @override
  String get onlineSearch => 'Online Search';

  @override
  String get myDatabase => 'My Database';

  @override
  String get amount => 'Amount';

  @override
  String get unit => 'Unit';

  @override
  String get cookedCalibrateTitle => 'Measure cooking factor';

  @override
  String get cookedCalibrateIntro =>
      'How much does this food become when cooked? Measure once — your own factor is used from then on.';

  @override
  String get cookedCalibrateRaw => 'Weighed raw/dry (g)';

  @override
  String get cookedCalibrateCooked => 'Weighed cooked (g)';

  @override
  String cookedCalibrateResult(String factor, String fallback) {
    return 'Factor $factor (default: $fallback)';
  }

  @override
  String get cookedCalibrateOpen => 'Measure cooking factor…';

  @override
  String get cookedCalibrateSaved => 'Cooking factor saved';

  @override
  String get cookedCalibrateFailed => 'Could not save the cooking factor';

  @override
  String get cookedCalibrateReset => 'Reset to default';

  @override
  String get cookedFactorOwn => 'your factor';

  @override
  String get cookedNudgeText => 'These values are for the raw/dry product.';

  @override
  String get cookedNudgeAction => 'Weighed it cooked?';

  @override
  String get unitGramsRaw => 'g (raw/dry)';

  @override
  String get unitGramsCooked => 'g (cooked)';

  @override
  String cookedHintRaw(String grams) {
    return '≈ $grams g raw';
  }

  @override
  String get mealType => 'Meal';

  @override
  String get manualEntry => 'Manual';

  @override
  String get useFood => 'Use';

  @override
  String get saveToDatabase => 'Add to Database';

  @override
  String get entrySaved => 'Entry saved!';

  @override
  String get foodDatabaseEmpty => 'No custom foods yet';

  @override
  String get searchEnterHint => 'Press Enter to search';

  @override
  String get caloriesLabel => 'Calories';

  @override
  String get proteinLabel => 'Protein';

  @override
  String get fatLabel => 'Fat';

  @override
  String get carbsLabel => 'Carbohydrates';

  @override
  String get foodDatabaseTitle => 'My Foods';

  @override
  String foodAdded(String name) {
    return '\"$name\" added';
  }

  @override
  String foodUpdated(String name) {
    return '\"$name\" updated';
  }

  @override
  String get foodDeleted => 'Deleted';

  @override
  String get deleteFoodTitle => 'Delete Food?';

  @override
  String deleteFoodConfirm(String name) {
    return '\"$name\" will be permanently deleted. Existing entries are preserved.';
  }

  @override
  String get foodName => 'Name';

  @override
  String get foodCaloriesPer100 => 'Calories (kcal/100g)';

  @override
  String get foodProteinPer100 => 'Protein (g/100g)';

  @override
  String get foodFatPer100 => 'Fat (g/100g)';

  @override
  String get foodCarbsPer100 => 'Carbohydrates (g/100g)';

  @override
  String get foodCategory => 'Category (optional)';

  @override
  String get foodBrand => 'Brand (optional)';

  @override
  String get foodPortionsTitle => 'Portion Sizes';

  @override
  String get foodPortionsEmpty => 'No portions defined – always enter in g/ml';

  @override
  String get portionAddNew => '+ New portion size …';

  @override
  String get portionAddTitle => 'New portion size';

  @override
  String get portionNameLabel => 'Name';

  @override
  String get portionNameHint => 'e.g. 1 bar';

  @override
  String get portionAmountLabel => 'Amount per portion';

  @override
  String get portionNameRequired => 'Please enter a name';

  @override
  String get portionAmountInvalid => 'Please enter an amount greater than 0';

  @override
  String get portionNameDuplicate =>
      'This food already has a portion with that name';

  @override
  String get portionNameReserved =>
      '“g”, “ml” and “g (cooked)” are built-in units — please pick another name';

  @override
  String portionSaved(Object name) {
    return 'Portion size “$name” saved';
  }

  @override
  String get portionSaveFailed => 'Could not save the portion size';

  @override
  String portionCopiedToOwn(Object name) {
    return '“$name” was copied into your own foods';
  }

  @override
  String get portionRebaseLabel => 'Nutrition values are for this amount';

  @override
  String portionRebaseHint(Object current, Object rebased) {
    return '$current kcal becomes $rebased kcal per 100 g';
  }

  @override
  String get portionRebased => 'Nutrition rebased to per 100 g';

  @override
  String nutritionPer100Summary(
      Object calories, Object carbs, Object fat, Object protein, Object unit) {
    return '$calories kcal · P $protein · F $fat · C $carbs per 100 $unit';
  }

  @override
  String get foodValuesImpossible =>
      'The online values are impossible (over 100 g of macros, or more than 950 kcal per 100 g) — please check them against the packet.';

  @override
  String get foodValuesEnergyMismatch =>
      'The online calories and macros don\'t add up — please check them against the packet.';

  @override
  String get foodPublic => 'Visible to all users';

  @override
  String get foodPublicOn => 'Everyone can find this food';

  @override
  String get foodPublicOff => 'Only you see this entry';

  @override
  String get foodIsLiquid => 'Liquid food';

  @override
  String get foodIsLiquidHint => 'Amount counted toward daily water intake';

  @override
  String get newFood => 'New Food';

  @override
  String get nutritionPer100 => 'Nutrition per 100g';

  @override
  String get statusPublic => 'Public';

  @override
  String get statusPending => 'Pending';

  @override
  String get editEntryTitle => 'Edit Entry';

  @override
  String get entryUpdated => 'Changes saved!';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileDataTitle => 'Profile Data';

  @override
  String get profileDataEmpty => 'Profile not set up yet';

  @override
  String get setupProfile => 'Set Up Profile';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get goalCardTitle => 'Nutrition Goal';

  @override
  String get goalEmpty => 'No nutrition goal set';

  @override
  String get createGoalButton => 'Create Goal';

  @override
  String get adjustGoal => 'Adjust Goal';

  @override
  String get measurementTitle => 'Current Measurement';

  @override
  String get measurementEmpty => 'No measurement recorded';

  @override
  String get addWeight => 'Enter Weight';

  @override
  String get weight => 'Weight';

  @override
  String get height => 'Height';

  @override
  String get birthdate => 'Date of Birth';

  @override
  String ageYears(int age) {
    return '$age years';
  }

  @override
  String get gender => 'Gender';

  @override
  String get activityLevelLabel => 'Activity Level';

  @override
  String get weightGoalLabel => 'Weight Goal';

  @override
  String get bodyFat => 'Body Fat';

  @override
  String get muscleMass => 'Muscle Mass';

  @override
  String get waist => 'Waist Circumference';

  @override
  String get weightProgress => 'Weight Progress';

  @override
  String get rangeMonth1 => '1 Month';

  @override
  String get rangeMonths3 => '3 Months';

  @override
  String get rangeMonths6 => '6 Months';

  @override
  String get rangeYear1 => '1 Year';

  @override
  String get rangeAll => 'All';

  @override
  String get deleteMeasurementTitle => 'Delete Measurement?';

  @override
  String deleteMeasurementConfirm(String date) {
    return 'Delete measurement from $date?';
  }

  @override
  String get measurementDeleted => 'Measurement deleted';

  @override
  String get profileInfoText =>
      'Your data is used for personalized recommendations.';

  @override
  String measurementsSection(int count) {
    return 'Measurements ($count)';
  }

  @override
  String get latestBadge => 'Latest';

  @override
  String get profileSetupTitle => 'Set Up Profile';

  @override
  String get profileEditTitle => 'Edit Profile';

  @override
  String get birthdateRequired => 'Please select date of birth';

  @override
  String get heightLabel => 'Height *';

  @override
  String get heightInvalid => 'Invalid height (100-250cm)';

  @override
  String get genderLabel => 'Gender';

  @override
  String get activityLevelFieldLabel => 'Activity Level';

  @override
  String get weightGoalFieldLabel => 'Weight Goal';

  @override
  String get profileSaved => 'Profile saved!';

  @override
  String get addMeasurementTitle => 'Enter Measurement';

  @override
  String get editMeasurementTitle => 'Edit Measurement';

  @override
  String get measurementDate => 'Measurement Date';

  @override
  String get weightRequired => 'Please enter weight';

  @override
  String get weightInvalid => 'Invalid weight (30-300kg)';

  @override
  String get bodyFatOptional => 'Body Fat (optional)';

  @override
  String get bodyFatInvalid => 'Invalid (0-50%)';

  @override
  String get muscleOptional => 'Muscle Mass (optional)';

  @override
  String get waistOptional => 'Waist Circumference (optional)';

  @override
  String get notesOptional => 'Notes (optional)';

  @override
  String get notesHint => 'e.g., morning fasting, after exercise...';

  @override
  String get measurementSaved => 'Measurement saved!';

  @override
  String get advancedOptional => 'Advanced (optional)';

  @override
  String get goalRecTitle => 'Calculate nutrition goal';

  @override
  String get recalculateGoal => 'Recalculate goal';

  @override
  String get bodyDataTitle => 'Your Body Data';

  @override
  String get weightLabel => 'Weight';

  @override
  String get weightInvalidRec => 'Please enter valid weight (30-300 kg)';

  @override
  String get heightRecLabel => 'Height';

  @override
  String get heightRecInvalid => 'Please enter valid height (100-250 cm)';

  @override
  String get birthdateLabel => 'Date of Birth';

  @override
  String get birthdateSelect => 'Select date';

  @override
  String birthdateDisplay(String date, int age) {
    return '$date  ($age years)';
  }

  @override
  String get birthdateSelectSnackbar => 'Please select date of birth';

  @override
  String get genderRecLabel => 'Gender';

  @override
  String get activitySectionTitle => 'Your Activity';

  @override
  String get activityRecLabel => 'Activity Level';

  @override
  String get goalSectionTitle => 'Your Goal';

  @override
  String get weightGoalRecLabel => 'Weight Goal';

  @override
  String get calculateButton => 'Calculate Recommendation';

  @override
  String get recalculateButton => 'Recalculate';

  @override
  String get calculating => 'Calculating...';

  @override
  String get trackingMethodRecLabel => 'Tracking Method';

  @override
  String get recommendationTitle => 'Your Recommendation';

  @override
  String trackingMethodLabel(String method) {
    return 'Tracking Method: $method';
  }

  @override
  String get bmrLabel => 'Basal Metabolic Rate (BMR):';

  @override
  String get tdeeLabel => 'Total Daily Energy Expenditure (TDEE):';

  @override
  String get targetCalories => 'Target Calories:';

  @override
  String get macronutrients => 'Macronutrients';

  @override
  String get saveAsGoal => 'Save as Goal';

  @override
  String get saveBodyData => 'Save body data for tracking';

  @override
  String get goalSaved => 'Goal and body data saved!';

  @override
  String get goalSavedOnly => 'Goal saved!';

  @override
  String get goalSavedDialogTitle => 'Goal Saved!';

  @override
  String get goalSavedDialogContent =>
      'Your nutrition goal has been saved successfully.';

  @override
  String goalTargetLine(int calories) {
    return 'Goal: $calories kcal/day';
  }

  @override
  String get toOverview => 'To Overview';

  @override
  String get personalizedRecTitle => 'Personalized Recommendation';

  @override
  String get personalizedRecDesc =>
      'Based on your body data we calculate your individual calorie needs and macronutrient recommendations.';

  @override
  String get goalExplainLose =>
      'With a deficit of ~500 kcal/day you can lose about 0.5 kg per week.';

  @override
  String get goalExplainMaintain =>
      'This calorie amount should maintain your current weight.';

  @override
  String get goalExplainGain =>
      'With a surplus of ~300 kcal/day you can build muscle mass healthily.';

  @override
  String get trackingChooseTitle => 'Choose Tracking Method';

  @override
  String get trackingHowToTrack => 'How do you want to track?';

  @override
  String get trackingDescription =>
      'Choose the method that best fits your lifestyle. You can change it anytime.';

  @override
  String get trackingRecommendedForYou => 'Your Recommendation';

  @override
  String get trackingWhatToTrack => 'What should you track?';

  @override
  String get trackingUseMethod => 'Use This Method';

  @override
  String get trackingMethodBmrOnlyName => 'Resting rate + log all movement';

  @override
  String get trackingMethodBmrOnlyShort =>
      'Goal = resting rate, log every movement';

  @override
  String get trackingMethodBmrOnlyDetail =>
      'Your calorie goal is just your resting rate – what your body burns at complete rest. Everything above that has to be logged as activity, including walking and housework. Standing, sitting or digesting can hardly be logged, so the goal usually ends up somewhat below what you actually need.';

  @override
  String get trackingMethodBmrOnlyRecommended =>
      'A good fit if:\n• a fitness tracker records your whole day\n• you deliberately want to plan conservatively';

  @override
  String get trackingMethodBmrOnlyActivityHint =>
      'Not used with this method – your movement comes from the activities you log.';

  @override
  String trackingMethodBmrOnlyTrackingGuideline(String healthApp) {
    return '✅ Log: every movement\n• Walks and trips on foot\n• Sport\n• Housework and gardening\n\nEasiest with a fitness tracker via $healthApp.';
  }

  @override
  String get trackingMethodTdeeCompleteName => 'All inclusive';

  @override
  String get trackingMethodTdeeCompleteShort =>
      'Daily life and sport are included';

  @override
  String get trackingMethodTdeeCompleteDetail =>
      'Your calorie goal is your estimated total burn: resting rate × activity level. Pick the level for a typical week, sport included. Don\'t log your regular training, or it counts twice – only exceptions such as a full-day hike.';

  @override
  String get trackingMethodTdeeCompleteRecommended =>
      'A good fit if:\n• your weeks look much the same\n• you want to log as little as possible';

  @override
  String get trackingMethodTdeeCompleteActivityHint =>
      'All your movement in a typical week, sport included.';

  @override
  String get trackingMethodTdeeCompleteTrackingGuideline =>
      '✅ Log: exceptions only\n• Full-day hike or bike tour\n• Competition, marathon\n\n❌ Don\'t log: regular training and everyday movement – both are already in the goal.';

  @override
  String get trackingMethodTdeeHybridName =>
      'Daily life included + log workouts';

  @override
  String get trackingMethodTdeeHybridShort =>
      'Daily life is included, you log workouts';

  @override
  String get trackingMethodTdeeHybridDetail =>
      'Your calorie goal is what you burn in daily life without sport: resting rate × activity level. Pick the level from your job and daily routine only. Log every workout as an activity; it raises your budget for that day.';

  @override
  String get trackingMethodTdeeHybridRecommended =>
      'A good fit if:\n• your training varies from week to week\n• you record workouts anyway (e.g. smartwatch)';

  @override
  String get trackingMethodTdeeHybridActivityHint =>
      'Job and daily routine only – leave sport out, you log it separately.';

  @override
  String get trackingMethodTdeeHybridTrackingGuideline =>
      '✅ Log: every workout\n• Strength training, running, cycling, swimming\n• Fitness classes\n\n❌ Don\'t log: everyday movement such as commuting, shopping, housework – that is in the activity level.';

  @override
  String get appSubtitle => 'Your personal nutrition diary';

  @override
  String get featureTrackTitle => 'Track Calories & Macros';

  @override
  String get featureTrackSubtitle => 'Easily record and analyze meals';

  @override
  String get featureDatabaseTitle => 'Large Food Database';

  @override
  String get featureDatabaseSubtitle =>
      'Open Food Facts, USDA and custom entries';

  @override
  String get featureActivitiesTitle => 'Track Activities';

  @override
  String get featureActivitiesSubtitle => 'Sport & exercise in daily balance';

  @override
  String get featureGoalsTitle => 'Individual Goals';

  @override
  String get featureGoalsSubtitle => 'Recommendations based on your body data';

  @override
  String get loginWithGoogle => 'Sign in with Google';

  @override
  String get loginWithApple => 'Sign in with Apple';

  @override
  String get orContinueWith => 'Or continue with';

  @override
  String get loginWithEmail => 'Sign in with email';

  @override
  String get signUpWithEmail => 'Sign up';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get nameOptionalLabel => 'Name (optional)';

  @override
  String get passwordTooShort => 'Password too short (min. 8 characters)';

  @override
  String get alreadyHaveAccount => 'Already have an account? Sign in';

  @override
  String get noAccount => 'No account yet? Sign up';

  @override
  String get signUpSuccess => 'Registration successful!';

  @override
  String get privacyNote =>
      'By signing in you agree to our privacy policy. Your data is stored securely and not shared.';

  @override
  String get impressumLink => 'Legal Notice & Privacy';

  @override
  String loginFailed(String error) {
    return 'Login failed: $error';
  }

  @override
  String get continueAsGuest => 'Continue as Guest';

  @override
  String get guestModeNote =>
      'Your data is stored locally on this device only. No account needed!';

  @override
  String get guestModeError => 'Error enabling guest mode';

  @override
  String get guestModeSignIn => 'Sign in to sync';

  @override
  String get infoTitle => 'Info & Legal Notice';

  @override
  String get infoImpressumSection => 'Legal Notice';

  @override
  String get infoPrivacySection => 'Privacy';

  @override
  String get infoExternalServices => 'External Services & Data Sources';

  @override
  String get infoOpenSource => 'Open Source Libraries';

  @override
  String get infoDisclaimerSection => 'Disclaimer';

  @override
  String infoVersion(String version) {
    return 'Version $version';
  }

  @override
  String get infoDisclaimerText =>
      'The nutritional recommendations and calorie calculations in this app are based on scientific formulas and serve only as guidance. They do not replace professional nutritional or medical advice.';

  @override
  String get infoTmgNotice => 'Information according to § 5 TMG';

  @override
  String get infoContact => 'Contact';

  @override
  String get infoEmail => 'Email: info@dietry.de';

  @override
  String get infoResponsible =>
      'Responsible for content according to § 55 para. 2 RStV: Thorsten Rieß (address as above)';

  @override
  String get infoDataStoredTitle => 'What data is stored?';

  @override
  String get infoDataGoogleAccount =>
      'Account data (email, name) for authentication';

  @override
  String get infoDataBody =>
      'Body data (weight, height, date of birth, gender)';

  @override
  String get infoDataMeals => 'Meal entries and food database';

  @override
  String get infoDataActivities => 'Activities and nutrition goals';

  @override
  String get infoDataStorageText =>
      'All data is stored in a secure database (Neon PostgreSQL). No data is shared with third parties. Authentication is handled via Neon Auth (Google OAuth 2.0 or email/password).';

  @override
  String get infoDataDeletion =>
      'Data can be removed at any time by deleting the account.';

  @override
  String get infoOpenSourceText =>
      'This app was built with Flutter and uses the following packages:';

  @override
  String get infoOffDescription =>
      'Worldwide food database for nutritional information. Data is available under the Open Database License (ODbL).';

  @override
  String get infoUsdaDescription =>
      'Food nutrient database from the U.S. Department of Agriculture.';

  @override
  String get infoBlsName => 'Bundeslebensmittelschlüssel 4.0 (BLS)';

  @override
  String get infoBlsDescription =>
      'German national food composition database published by the Max Rubner-Institut (MRI) and the German Federal Ministry of Food and Agriculture.';

  @override
  String get infoBlsLicense => '© Max Rubner-Institut / BMEL';

  @override
  String get infoNeonName => 'Neon (Database & Authentication)';

  @override
  String get infoNeonDescription =>
      'Serverless PostgreSQL database and OAuth 2.0 authentication service.';

  @override
  String get infoNeonLicense => 'Proprietary service';

  @override
  String get infoGoogleDescription =>
      'Optional authentication via Google account. Only email address and name are transmitted.';

  @override
  String get infoNrvName => 'EU Nutrient Reference Values (NRV)';

  @override
  String get infoNrvDescription =>
      'Daily micronutrient recommendations are based on Nutrient Reference Values (NRV) per Regulation (EU) No 1169/2011 of the European Parliament and of the Council.';

  @override
  String get infoNrvLicense => 'Regulation (EU) No 1169/2011';

  @override
  String get cannotNavigateToFuture => 'You cannot navigate into the future';

  @override
  String noGoalForDate(String date) {
    return 'No nutrition goal found for $date';
  }

  @override
  String get infoCopyright => '© 2025 Thorsten Rieß · dietry.de';

  @override
  String get offlineMode =>
      'Offline – changes will sync when connection is restored';

  @override
  String get pendingSyncCount => 'changes pending sync';

  @override
  String get syncNow => 'Sync now';

  @override
  String get sessionExpired => 'Session expired – please sign in again';

  @override
  String get signInAgain => 'Sign in';

  @override
  String get refreshTooltip => 'Refresh';

  @override
  String get appBarTitle => 'Dietry';

  @override
  String get profileTooltip => 'Profile';

  @override
  String get infoTooltip => 'Info & Legal Notice';

  @override
  String get userManual => 'User manual';

  @override
  String get languageTooltip => 'Change language';

  @override
  String get themeTooltip => 'Change theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get logoutTooltip => 'Logout';

  @override
  String get accountSectionTitle => 'Account & Data';

  @override
  String get exportDataButton => 'Export data';

  @override
  String get exportDataDescription => 'Download all your entries as CSV files';

  @override
  String get deleteAccountButton => 'Delete account';

  @override
  String get deleteAccountDescription =>
      'Permanently delete all your data and sign out';

  @override
  String get deleteAccountConfirmTitle => 'Really delete account?';

  @override
  String get deleteAccountConfirmText =>
      'All your food entries, activities, body measurements and goals will be permanently deleted. This action cannot be undone.';

  @override
  String get deleteAccountConfirmButton => 'Delete permanently';

  @override
  String get deleteAccountCredentialsHint =>
      'Note: Due to current limitations of the authentication provider (Neon Auth), your login credentials cannot be removed automatically along with your data. Please contact support if you also need those removed.';

  @override
  String get deleteAccountSuccess => 'All data has been deleted.';

  @override
  String get exportDataSuccess => 'Export successful';

  @override
  String exportDataError(String error) {
    return 'Export failed: $error';
  }

  @override
  String deleteAccountError(String error) {
    return 'Deletion failed: $error';
  }

  @override
  String get emailVerificationTitle => 'Check your inbox!';

  @override
  String emailVerificationBody(String email) {
    return 'We sent a confirmation link to $email. Please click it to activate your account, then sign in.';
  }

  @override
  String get emailVerificationBack => 'Back to sign in';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get resetPasswordTitle => 'Reset password';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get resetLinkSent => 'Link sent!';

  @override
  String resetLinkSentBody(String email) {
    return 'We sent a password reset link to $email.';
  }

  @override
  String get waterTitle => 'Water intake';

  @override
  String waterGoalLabel(int amount) {
    return 'Goal: $amount ml';
  }

  @override
  String get waterAdd => 'Add water';

  @override
  String get waterRemove => 'Remove water';

  @override
  String get devBannerText =>
      '⚠️ Preview build · Development database · Data is not permanently stored';

  @override
  String get guestModeBannerText =>
      '👤 Guest mode · Data stored locally · Sign in to sync';

  @override
  String get waterGoalFieldLabel => 'Water goal';

  @override
  String get waterGoalFieldHint =>
      'Recommended: approx. 25 ml per kg body weight (drinks only)';

  @override
  String waterGoalRecommended(int amount) {
    return 'Recommended: $amount ml (drinks only)';
  }

  @override
  String get useRecommendation => 'Use recommendation';

  @override
  String get waterReminderTitle => 'Drink reminders';

  @override
  String get waterReminderSubtitle => 'Remind to drink water every 4 hours';

  @override
  String get foodLogReminderTitle => 'Meal log reminder';

  @override
  String get foodLogReminderSubtitle =>
      'Remind in the afternoon if nothing has been logged yet';

  @override
  String get waterFromFood => 'from food';

  @override
  String get waterManual => 'manual';

  @override
  String get cheatDayTitle => 'Cheat Day';

  @override
  String get cheatDayBanner =>
      'Cheat Day! Enjoy yourself — excluded from reports.';

  @override
  String get markAsCheatDay => 'Cheat Day';

  @override
  String get cheatDayMarked => 'Cheat day marked ✓';

  @override
  String get cheatDayRemoved => 'Cheat day removed';

  @override
  String get closeDay => 'Close day';

  @override
  String get dayClosedBanner => 'Day closed. Reopen it to make changes.';

  @override
  String get reopenDay => 'Reopen';

  @override
  String get dayClosedSnack => 'Day closed 🔒';

  @override
  String get dayReopenedSnack => 'Day reopened';

  @override
  String get autoCloseDaysTitle => 'Close days automatically';

  @override
  String get autoCloseDaysSubtitle =>
      'Closes a day once the day after it is over';

  @override
  String get moveTargetDayClosed => 'This day is closed.';

  @override
  String cheatDayMonthlyNudge(int count) {
    return 'You\'ve had $count cheat days this month. All good, no judgement!';
  }

  @override
  String get holidaysTitle => 'Holidays';

  @override
  String get holidaysProfileSubtitle => 'Plan several cheat days in a row';

  @override
  String get holidaysEmpty => 'No holidays planned yet';

  @override
  String get holidaysEmptyHint =>
      'Pick a date range — every day in it counts as a cheat day, future dates included.';

  @override
  String get holidayAdd => 'Add holiday';

  @override
  String get holidayUnnamed => 'Holiday';

  @override
  String get holidayNameLabel => 'Name (optional)';

  @override
  String get holidayNameHint => 'e.g. Summer vacation';

  @override
  String holidayDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String holidayCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cheat days created',
      one: '1 cheat day created',
    );
    return '$_temp0';
  }

  @override
  String get holidayDeleted => 'Holiday removed';

  @override
  String get holidayDeleteTitle => 'Remove holiday?';

  @override
  String get holidayDeleteMessage =>
      'Every day of this holiday will stop being marked as a cheat day.';

  @override
  String get holidayRename => 'Rename';

  @override
  String get holidaySectionCurrent => 'Happening now';

  @override
  String get holidaySectionUpcoming => 'Planned';

  @override
  String get holidaySectionPast => 'Past';

  @override
  String get holidayHasGaps => 'some days removed';

  @override
  String holidayBanner(String name) {
    return '$name — cheat day, not counted in reports.';
  }

  @override
  String get holidayLoadError => 'Could not load holidays';

  @override
  String get holidaySaveError => 'Could not save the holiday';

  @override
  String get holidayFromCalendar => 'From calendar';

  @override
  String get holidayCalendarTitle => 'Pick a calendar entry';

  @override
  String get holidayCalendarHint =>
      'Only all-day entries are listed. You can adjust the dates before saving.';

  @override
  String get holidayCalendarEmpty =>
      'No all-day entries found in your calendars.';

  @override
  String get holidayCalendarDenied =>
      'Without calendar access the entries can\'t be read. You can grant it in the system settings.';

  @override
  String streakDays(int count) {
    return '$count day streak';
  }

  @override
  String get streakStart => 'Start your streak today!';

  @override
  String streakBestLabel(int count) {
    return 'Best: $count';
  }

  @override
  String get streakMilestoneTitle => 'Milestone reached!';

  @override
  String streakMilestoneBody(int count) {
    return 'You\'ve completed a $count-day streak. Keep it up!';
  }

  @override
  String get serverConfigButton => 'Server configuration';

  @override
  String get serverConfigTitle => 'Server configuration';

  @override
  String get serverConfigDescription =>
      'For self-hosted installations you can point the app to your own Neon PostgREST and Auth endpoints. Leave unchanged to use the default managed server.';

  @override
  String get serverConfigDataApiUrl => 'PostgREST API URL';

  @override
  String get serverConfigAuthBaseUrl => 'Auth base URL';

  @override
  String get serverConfigCustomActive =>
      'Custom server active — using your own endpoints.';

  @override
  String get serverConfigReset => 'Reset to defaults';

  @override
  String get feedbackTitle => 'Send Feedback';

  @override
  String get feedbackTooltip => 'Send feedback';

  @override
  String get feedbackEarlyAccessNote =>
      'You\'re using an early access version. Your feedback helps us improve!';

  @override
  String get feedbackTypeLabel => 'Type';

  @override
  String get feedbackTypeBug => 'Bug';

  @override
  String get feedbackTypeFeature => 'Feature request';

  @override
  String get feedbackTypeGeneral => 'General';

  @override
  String get feedbackRatingLabel => 'Rating (optional)';

  @override
  String get feedbackMessageLabel => 'Message';

  @override
  String get feedbackMessageHint =>
      'Describe the bug, your idea, or your experience…';

  @override
  String get feedbackMessageTooShort => 'Please enter at least 10 characters.';

  @override
  String get feedbackSubmit => 'Submit';

  @override
  String get feedbackThankYou => 'Thank you for your feedback!';

  @override
  String get reportsTitle => 'Reports';

  @override
  String get reportsRangeWeek => 'Week';

  @override
  String get reportsRangeMonth => 'Month';

  @override
  String get reportsRangeYear => 'Year';

  @override
  String get reportsRangeAllTime => 'All time';

  @override
  String get reportsSummary => 'Summary';

  @override
  String get reportsCalorieTrend => 'Calorie Trend';

  @override
  String get reportsMacroAverage => 'Average Macros';

  @override
  String get reportsWaterIntake => 'Water Intake';

  @override
  String get reportsBodyWeight => 'Body Weight';

  @override
  String get reportsMostEatenFoods => 'Top Foods';

  @override
  String get reportsSortCalories => 'kcal';

  @override
  String get reportsSortCount => 'Count';

  @override
  String get reportsSortWeight => 'Weight';

  @override
  String get reportsNoData => 'No data for this period.';

  @override
  String get reportsAvgCalories => 'Avg. daily calories';

  @override
  String get reportsDaysTracked => 'Days tracked';

  @override
  String get reportsDaysOnTarget => 'Days on target';

  @override
  String get reportsAvgWater => 'Avg. daily water';

  @override
  String get reportsGoalLine => 'Goal';

  @override
  String get reportsTargetWithBurn => 'Goal + burned';

  @override
  String get reportsBodyFat => 'Body fat %';

  @override
  String get reportsCaloriesBurned => 'Burned';

  @override
  String get reportsConsumed => 'Consumed';

  @override
  String get reportsBalance => 'Balance';

  @override
  String get reportsUpsellBasic => 'Available in Cloud Edition';

  @override
  String get reportsUpsellPro => 'Available for Pro users';

  @override
  String get reportsGear => 'Gear';

  @override
  String get reportsGearUnused => 'Not used in this period';

  @override
  String reportsGearLifetime(Object km) {
    return '$km km lifetime';
  }

  @override
  String reportsGearWear(Object total, Object used) {
    return '$used of $total km lifetime';
  }

  @override
  String reportsGearWearOver(Object km, Object total) {
    return 'Wear budget used up — $km km lifetime (budget $total km)';
  }

  @override
  String get reportsLoading => 'Loading reports…';

  @override
  String get reportsExportTooltip => 'Export as CSV';

  @override
  String get calendarExportTooltip => 'Export as calendar (.ics)';

  @override
  String get calendarExportName => 'Dietry — Nutrition';

  @override
  String get calendarExportEmpty => 'Nothing logged in this period to export.';

  @override
  String get reportsExportSuccess => 'Export successful';

  @override
  String reportsExportError(String error) {
    return 'Export failed: $error';
  }

  @override
  String get macroOnlyMode => 'Track macros only (no calorie goal)';

  @override
  String get proteinOnlyMode => 'Track protein only';

  @override
  String caloriesTooMuch(String amount) {
    return '$amount too much';
  }

  @override
  String get shareProgressTitle => 'Share Your Progress';

  @override
  String get shareTabStreak => '🔥 Streak';

  @override
  String get shareTabDaily => '📊 Daily Goals';

  @override
  String get shareButton => 'Share to Social Media';

  @override
  String get sharing => 'Sharing...';

  @override
  String get shareHashtags => '#Dietry #NutritionTracking #HealthyLifestyle';

  @override
  String shareStreakCaption(int days) {
    return '🔥 I\'m on a $days-day streak tracking my nutrition!';
  }

  @override
  String get streakDayText => 'day';

  @override
  String get shareStreakCaptionEnd => ' tracking my nutrition!';

  @override
  String get shareDailyCaption => '✅ Met my nutrition goals today!';

  @override
  String get shareSuccessful => '✅ Shared successfully!';

  @override
  String get shareFailed => '❌ Sharing failed. Please try again.';

  @override
  String get logFood => 'Log Food';

  @override
  String get nutritionInfo => 'Nutrition Info';

  @override
  String get per100g => 'per 100g';

  @override
  String get tags => 'Tags';

  @override
  String get addTag => 'Add Tag';

  @override
  String get tagHint => 'e.g., vegetarian, vegan, raw...';

  @override
  String get filterByTag => 'Filter by tag';

  @override
  String get manageTags => 'Manage tags';

  @override
  String get noTagsCreated => 'You haven\'t created any tags yet.';

  @override
  String tagUsageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Used on $count foods',
      one: 'Used on 1 food',
      zero: 'Not used on any food',
    );
    return '$_temp0';
  }

  @override
  String get deleteTagTitle => 'Delete tag?';

  @override
  String deleteTagConfirm(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '\"$name\" will be permanently deleted and removed from $count foods.',
      one: '\"$name\" will be permanently deleted and removed from 1 food.',
      zero: '\"$name\" will be permanently deleted.',
    );
    return '$_temp0 This cannot be undone.';
  }

  @override
  String get tagDeleted => 'Tag deleted';

  @override
  String get tagDeleteFailed => 'Could not delete tag';

  @override
  String get deleteGuestDataTitle => 'Delete Guest Data';

  @override
  String get deleteGuestDataConfirm =>
      'All your guest data (entries, goals, profile) will be deleted and cannot be recovered. Continue?';

  @override
  String get deleteGuestDataSuccess => '✅ All guest data deleted';

  @override
  String get migrationDialogTitle => 'Transfer Guest Data?';

  @override
  String get migrationDialogContent =>
      'You had entries in guest mode. These can be transferred to your account.';

  @override
  String get migrationTransfer => 'Transfer';

  @override
  String get migrationDiscard => 'Discard';

  @override
  String migrationSuccess(int count) {
    return '✅ $count entries transferred';
  }

  @override
  String get migrationError =>
      '⚠️ Migration error (entries can be transferred manually)';

  @override
  String get upgradeProTitle => 'Dietry Pro';

  @override
  String get upgradeProReportsDescription =>
      'Unlock advanced analytics: activity balance, goal compliance, meal timing, and more.';

  @override
  String get upgradeProProfileDescription =>
      'Get access to advanced analytics, detailed reports, and all Pro features.';

  @override
  String get sortBy => 'Sort';

  @override
  String get sortAlphabetical => 'Alphabetical';

  @override
  String get sortNewest => 'Newest first';

  @override
  String get sortRecentlyUsed => 'Recently used';

  @override
  String get searchMyFoodsHint => 'Search my foods…';

  @override
  String noSearchResults(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String get barcodeScanTitle => 'Scan Barcode';

  @override
  String get barcodeField => 'Barcode';

  @override
  String get barcodeHint => 'e.g. 4006381333931';

  @override
  String get barcodeScanHint => 'Hold barcode inside the frame';

  @override
  String get barcodeScanConfirm => 'Search';

  @override
  String get barcodeNotFound => 'Product not found';

  @override
  String get barcodeNotFoundHint => 'No product matched this barcode.';

  @override
  String get barcodeCreateFood => 'Create food';

  @override
  String get barcodeCreatePrompt =>
      'Create a new food with this barcode? You can enter the nutrition yourself or scan it from the label.';

  @override
  String get barcodeFoundOff => 'Found on Open Food Facts';

  @override
  String get barcodeImportOff => 'Import nutrition data from Open Food Facts?';

  @override
  String get barcodeImport => 'Import';

  @override
  String get searchFoodHint => 'Search foods…';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get templates => 'Templates';

  @override
  String get tabRecent => 'Recent';

  @override
  String get tabFavorites => 'Favorites';

  @override
  String get tabShortcuts => 'Shortcuts';

  @override
  String get noRecentEntries => 'No entries yet.';

  @override
  String get recentTapHint =>
      'Tap = log instantly · Long-press = adjust amount';

  @override
  String get noFavorites =>
      'No favorites yet.\nMark foods in the food database with the star icon.';

  @override
  String get noShortcuts =>
      'No shortcuts yet.\nTap an item under “Recent” or “Favorites” and choose “Save as shortcut”.';

  @override
  String shortcutSaved(String label) {
    return 'Shortcut “$label” saved';
  }

  @override
  String get shortcut => 'Shortcut';

  @override
  String get macroProteinShort => 'P';

  @override
  String get macroFatShort => 'F';

  @override
  String get macroCarbsShort => 'C';

  @override
  String get portion => 'portion';

  @override
  String get portions => 'portions';

  @override
  String get scanNutritionLabel => 'Scan nutrition label';

  @override
  String get suggestionsHint => 'Often also:';

  @override
  String get shortOnProtein => 'Short on protein:';

  @override
  String get shortOnCarbs => 'Short on carbs:';

  @override
  String get shortOnFat => 'Short on fat:';

  @override
  String get searchActivityHint => 'Search activities…';

  @override
  String get noRecentActivities => 'No activities yet.';

  @override
  String get noFavoriteActivities =>
      'No favorite activities yet.\nMark activities in the activity database with the star icon.';

  @override
  String get noActivityShortcuts =>
      'No shortcuts yet.\nTap an item under \"Recent\" or \"Favorites\" and choose \"Save as shortcut\".';

  @override
  String activityAdded(String name) {
    return '\"$name\" added';
  }

  @override
  String get durationMinutes => 'Duration (min)';

  @override
  String get noKcalEstimate => 'Set your weight for kcal estimates';

  @override
  String get tutorialSkip => 'Skip';

  @override
  String get tutorialNext => 'Next';

  @override
  String get tutorialDone => 'Got it';

  @override
  String get tutorialOverviewTitle => 'Your daily overview';

  @override
  String get tutorialOverviewBody =>
      'See your calories, macros and water at a glance, and switch between days.';

  @override
  String get tutorialFoodTitle => 'Log your meals';

  @override
  String get tutorialFoodBody =>
      'Add everything you eat here — search foods, scan labels or reuse past meals.';

  @override
  String get tutorialActivitiesTitle => 'Track activities';

  @override
  String get tutorialActivitiesBody =>
      'Log workouts and movement to add them to your daily energy balance.';

  @override
  String get tutorialReportsTitle => 'See your progress';

  @override
  String get tutorialReportsBody =>
      'Charts and trends show how your nutrition develops over time.';

  @override
  String get tutorialAddTitle => 'Add an entry';

  @override
  String get tutorialAddBody =>
      'Tap the + button any time to quickly log a meal.';

  @override
  String get replayTutorialTitle => 'Show tutorial again';

  @override
  String get replayTutorialSubtitle => 'Replay the quick app tour';

  @override
  String get estimateLabel => 'How sure?';

  @override
  String get estimateNone => 'Exact';

  @override
  String get estimateLow => 'Fairly sure';

  @override
  String get estimateMedium => 'Rough';

  @override
  String get estimateHigh => 'Guess';

  @override
  String get describeMealTitle => 'Describe your meal';

  @override
  String get describeMealIntro =>
      'Describe what you ate — we\'ll suggest matching entries. They\'re logged as estimates.';

  @override
  String get describeMealHint => 'e.g. rice with paprika and peas, two plates';

  @override
  String get describeMealSuggest => 'Suggest entries';

  @override
  String get describeMealNoMatch => 'No match';

  @override
  String get describeMealEmpty => 'Nothing recognized — try naming the foods.';

  @override
  String get describeMealAddAll => 'Add to log';

  @override
  String get describeMealCreateFood => 'Create food';

  @override
  String get describeMealVoice => 'Speak';

  @override
  String get voiceUnavailable => 'Voice input isn\'t available on this device.';

  @override
  String get aiMealTitle => 'AI meal recognition';

  @override
  String get aiMealDescription =>
      'Turn your description into entries with a private on-device model (beta).';

  @override
  String get aiMealEnable => 'Enable (~230 MB)';

  @override
  String get aiMealDownloading => 'Downloading…';

  @override
  String get aiMealReady => 'Ready';

  @override
  String get aiMealRemove => 'Remove';

  @override
  String get aiModelDownloadFailed => 'Download failed. Please try again.';

  @override
  String estimateProbUnderGoal(int pct) {
    return '≈ $pct% likely under goal';
  }

  @override
  String get gearTitle => 'Gear';

  @override
  String get gearAdd => 'Add gear';

  @override
  String get gearEdit => 'Edit gear';

  @override
  String get gearEmpty =>
      'No gear yet. Add a pair of running shoes or a bike to start collecting distance and time on it.';

  @override
  String get gearNameLabel => 'Name';

  @override
  String get gearNameHint => 'e.g. Nike Pegasus 41';

  @override
  String get gearCategory => 'Category';

  @override
  String get gearCategoryShoes => 'Shoes';

  @override
  String get gearCategoryBike => 'Bike';

  @override
  String get gearCategoryOther => 'Other';

  @override
  String get gearDefaultActivity => 'Auto-attach to';

  @override
  String get gearDefaultActivityHelp =>
      'Imported workouts of this type get this gear automatically.';

  @override
  String get gearInitialDistance => 'Existing distance (optional)';

  @override
  String get gearInitialDistanceHelp =>
      'Kilometres already on it before you started tracking.';

  @override
  String get gearRetireAt => 'Replace at (optional)';

  @override
  String get gearRetireAtHelp => 'Running shoes typically last 600–800 km.';

  @override
  String get gearRetired => 'Retired';

  @override
  String get gearRetire => 'Retire';

  @override
  String get gearUnretire => 'Reactivate';

  @override
  String get gearNone => 'None';

  @override
  String get gearFieldLabel => 'Gear (optional)';

  @override
  String gearStats(String km, String hours, int count) {
    return '$km km · $hours h · $count activities';
  }

  @override
  String gearWearBudget(String used, String total) {
    return '$used of $total km';
  }

  @override
  String get gearDeleteTitle => 'Delete gear?';

  @override
  String get gearDeleteMessage =>
      'The activities logged with it are kept, but lose the attribution.';

  @override
  String get gearOfflineHint => 'Gear can\'t be changed while offline.';

  @override
  String get describeMealApproximate => 'approximate';

  @override
  String get describeMealSubstituteHint =>
      'This food wasn\'t found. The model suggested a close stand-in — please check it.';

  @override
  String get gearAssignPrompt => 'Which gear?';

  @override
  String get activityLabel => 'Activity';

  @override
  String get activityVisibilityLegend => '🌍 public  🕐 pending  👤 private';

  @override
  String get startTime => 'Start time';

  @override
  String get duration => 'Duration';

  @override
  String get minutes => 'Minutes';

  @override
  String get durationHelp => 'How long was the activity?';

  @override
  String get caloriesOptional => 'Calories (optional)';

  @override
  String autoEstimatedWeight(String weight) {
    return 'Auto-estimated ($weight kg)';
  }

  @override
  String get estimatedBurnedCalories => 'Estimated calories burned';

  @override
  String get distanceOptional => 'Distance (optional)';

  @override
  String get distanceCovered => 'Distance covered';

  @override
  String get activityNotesHint => 'e.g. location, intensity, notes...';

  @override
  String totalForAmount(String amount) {
    return 'Total for $amount:';
  }

  @override
  String get manageDatabase => 'Manage database';

  @override
  String get searchFood => 'Search food';

  @override
  String get noResults => 'No results';

  @override
  String get searchWaking => 'Waking the database …';

  @override
  String get searchUnreachable => 'The database could not be reached.';

  @override
  String get searchRetry => 'Try again';

  @override
  String get options => 'Options';

  @override
  String resultsCount(int count) {
    return '$count results';
  }

  @override
  String get addToDbTip => 'Tip: Add to database';

  @override
  String get addToDbTipBody =>
      'After filling in the details you can save this food for future use!';

  @override
  String get enterName => 'Please enter a name';

  @override
  String get enterAmount => 'Please enter an amount';

  @override
  String get invalidAmount => 'Invalid amount';

  @override
  String get enterNutritionPer100 =>
      'Enter all nutritional values per 100 g / 100 ml';

  @override
  String get nutritionalValues => 'Nutritional values';

  @override
  String get optionalSection => 'Optional';

  @override
  String get saveFoodForFuture => 'Save this food for future use';

  @override
  String get activityTotal => 'Total';

  @override
  String measuredOn(String date) {
    return 'Measured on: $date';
  }

  @override
  String get quickEstimate => 'Estimate';

  @override
  String get quickEstimateTitle => 'Quick estimate';

  @override
  String get quickEstimateHint =>
      'Just a log entry — your food database stays untouched.';

  @override
  String get quickEstimateBasisTotal => 'Total';

  @override
  String get quickEstimateBasisPer100 => 'Per 100';

  @override
  String get quickEstimateWeightOptional => 'Weight (optional)';

  @override
  String get quickEstimateNeedsValue => 'Enter at least one nutrition value';

  @override
  String quickEstimateLogQuery(String query) {
    return 'Estimate \"$query\"';
  }

  @override
  String get entryToFoodUpdate => 'Also correct the food';

  @override
  String entryToFoodUpdateSubtitle(String name) {
    return '\"$name\" takes over these per-100 values.';
  }

  @override
  String get entryToFoodCopy => 'Save a corrected copy';

  @override
  String entryToFoodCopySubtitle(String name) {
    return '\"$name\" isn\'t yours to edit. This entry will point at your copy.';
  }

  @override
  String get entryToFoodCreate => 'Add to my foods';

  @override
  String get entryToFoodCreateSubtitle =>
      'Creates a food from these per-100 values and links this entry to it.';

  @override
  String get entryToFoodUpdated => 'Food updated';

  @override
  String entryToFoodCreated(String name) {
    return '\"$name\" added to your foods';
  }

  @override
  String get entryToFoodMicrosNote => 'Micronutrients are not carried over.';

  @override
  String get exerciseCreditTitle => 'Exercise credit';

  @override
  String get exerciseCreditSubtitle =>
      'How much of a workout\'s burn is added to your daily budget.';

  @override
  String get exerciseCreditExplainer =>
      'A burn figure is an estimate, and part of it is already inside your goal whenever that goal was built from an activity level. On top of that, the body claws back some of the extra spend elsewhere in the day. A factor below 100% prices that in.';

  @override
  String get exerciseCreditFieldLabel => 'Share of the burn (%)';

  @override
  String get exerciseCreditFieldHelper =>
      '0 = workouts don\'t count at all, 100 = every calorie counts.';

  @override
  String get exerciseCreditInvalid => 'Enter a value between 0 and 200';

  @override
  String get exerciseCreditFull => 'All of it (100%)';

  @override
  String exerciseCreditUseDefault(String value) {
    return 'Use the default ($value)';
  }

  @override
  String exerciseCreditFollowDay(String value) {
    return 'Follow the day ($value)';
  }

  @override
  String get exerciseCreditDayTitle => 'Credit on this day';

  @override
  String exerciseCreditDayFromProfile(String value) {
    return '$value · your default';
  }

  @override
  String exerciseCreditDayOwn(String value) {
    return '$value · this day only';
  }

  @override
  String get exerciseCreditActivityTitle => 'Credit for this activity';

  @override
  String exerciseCreditActivityOwn(String value) {
    return '$value · this activity only';
  }

  @override
  String get exerciseCreditSaveFailed =>
      'The exercise credit could not be saved';

  @override
  String caloriesCreditedOf(String credited, String burned) {
    return '$credited of $burned kcal';
  }

  @override
  String exerciseCreditOfBurned(String burned) {
    return 'of $burned kcal';
  }

  @override
  String get editDone => 'Done';

  @override
  String get editDiscardedInvalid =>
      'Invalid entry — the previous value was kept';

  @override
  String get foodImageNone => 'No image';

  @override
  String get foodImagePick => 'Choose image';

  @override
  String get foodImageUploaded => 'Image uploaded';

  @override
  String get foodImageDeleted => 'Image deleted';

  @override
  String get foodImageUploadFailed => 'The image could not be uploaded';

  @override
  String get foodImageDeleteFailed => 'The image could not be deleted';

  @override
  String get foodImageReadFailed => 'The image file could not be read';

  @override
  String get foodImagePickFailed => 'The image could not be loaded';

  @override
  String get foodImagePickUnavailableLinux =>
      'Choosing an image is not available on Linux. Please make sure a default file manager is installed.';
}
