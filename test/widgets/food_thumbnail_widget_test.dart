import 'package:dietry/models/food_item.dart';
import 'package:dietry/services/food_image_service.dart';
import 'package:dietry/widgets/food_thumbnail_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _png =
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==';

class _FakeImages implements FoodImageService {
  String? image;
  int fetches = 0;

  @override
  Future<String?> fetchImage(String foodId) async {
    fetches++;
    return image;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

FoodItem _food({required bool hasImage}) => FoodItem(
      id: 'f1',
      name: 'Moussaka',
      calories: 100,
      protein: 1,
      fat: 1,
      carbs: 1,
      isPublic: false,
      isApproved: false,
      hasImage: hasImage,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

void main() {
  late _FakeImages images;
  late Map<String, String?> cache;

  setUp(() {
    images = _FakeImages();
    cache = {};
  });

  Widget row({required bool hasImage, Key? key}) => MaterialApp(
        home: FoodThumbnailWidget(
          key: key,
          food: _food(hasImage: hasImage),
          imageService: images,
          imageCache: cache,
        ),
      );

  Finder picture() => find.byWidgetPredicate(
      (w) => w is CircleAvatar && w.backgroundImage != null);

  testWidgets('a food without an image is not looked up', (tester) async {
    await tester.pumpWidget(row(hasImage: false));
    await tester.pumpAndSettle();
    expect(find.text('M'), findsOneWidget);
    expect(images.fetches, 0);
  });

  testWidgets('an image added later shows in the same row', (tester) async {
    await tester.pumpWidget(row(hasImage: false));
    await tester.pumpAndSettle();
    images.image = _png;
    await tester.pumpWidget(row(hasImage: true));
    await tester.pumpAndSettle();
    expect(picture(), findsOneWidget);
  });

  testWidgets('an image added later shows after the list is rebuilt',
      (tester) async {
    await tester.pumpWidget(row(hasImage: false, key: const Key('a')));
    await tester.pumpAndSettle();
    images.image = _png;
    await tester.pumpWidget(row(hasImage: true, key: const Key('b')));
    await tester.pumpAndSettle();
    expect(picture(), findsOneWidget);
  });
}
