import 'package:dietry/widgets/text_controller_scope.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('a dialog can close while the keyboard goes away',
      (tester) async {
    addTearDown(tester.view.reset);
    String? result;
    await tester.pumpWidget(MaterialApp(
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () async {
            result = await showDialog<String>(
              context: context,
              builder: (_) => TextControllerScope(
                text: 'Trip',
                builder: (ctx, controller) => AlertDialog(
                  content: TextField(controller: controller, autofocus: true),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, controller.text),
                      child: const Text('Save'),
                    ),
                  ],
                ),
              ),
            );
          },
          child: const Text('Open'),
        ),
      ),
    ));
    await tester.tap(find.text('Open'));
    tester.view.viewInsets = const FakeViewPadding(bottom: 600);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pump();
    tester.view.viewInsets = FakeViewPadding.zero;
    await tester.pumpAndSettle();
    expect(result, 'Trip');
    expect(tester.takeException(), isNull);
  });
}
