import 'package:dietry/app_features.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  tearDown(AppFeatures.reset);

  test('Pro is not advertised unless PRO_OFFERS is set', () {
    AppFeatures.setRole('free');
    expect(AppFeatures.showProOffers, const bool.fromEnvironment('PRO_OFFERS'));
  });

  test('Pro is never advertised to paid users', () {
    AppFeatures.setRole('pro');
    expect(AppFeatures.showProOffers && AppFeatures.isPaid, isFalse);
  });
}
