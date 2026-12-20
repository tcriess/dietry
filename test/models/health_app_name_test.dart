import 'package:dietry/l10n/app_localizations_de.dart';
import 'package:dietry/l10n/app_localizations_en.dart';
import 'package:dietry/l10n/app_localizations_es.dart';
import 'package:dietry/models/tracking_method.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Takes a `dynamic` localization, so the analyzer cannot check the call.
  test('the resting-rate guideline names the health app', () {
    for (final l in [
      AppLocalizationsDe(),
      AppLocalizationsEn(),
      AppLocalizationsEs(),
    ]) {
      expect(TrackingMethod.bmrOnly.localizedTrackingGuideline(l),
          contains('Health Connect'));
      expect(l.healthConnectUnavailable('Apple Health'),
          contains('Apple Health'));
    }
  });
}
