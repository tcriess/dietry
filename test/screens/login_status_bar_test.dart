import 'package:dietry/l10n/app_localizations.dart';
import 'package:dietry/main.dart';
import 'package:dietry/services/app_logger.dart';
import 'package:dietry/services/neon_auth_service.dart';
import 'package:dietry/services/neon_database_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(initializeAppLogger);

  for (final theme in Brightness.values) {
    testWidgets('status bar icons contrast with the ${theme.name} login screen',
        (tester) async {
      FlutterSecureStorage.setMockInitialValues({});
      tester.view.physicalSize = const Size(1179, 2556);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(MaterialApp(
        theme: ThemeData(brightness: theme),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: LoginScreen(
          authService: NeonAuthService(),
          dbService: NeonDatabaseService(),
          onLocaleChanged: (_) {},
        ),
      ));
      await tester.pump();

      // On iOS this names the background the icons have to contrast with.
      expect(SystemChrome.latestStyle?.statusBarBrightness, theme);
    });
  }
}
