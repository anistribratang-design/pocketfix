import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pocketfix/main.dart';

void main() {
  test('seed content includes at least 30 official fixes', () {
    final store = Store();
    expect(store.fixes.length, greaterThanOrEqualTo(30));
    expect(
      store.fixes.map((fix) => fix.category).toSet(),
      containsAll(categories),
    );
  });

  test('bookmark and history state update locally', () {
    final store = Store();
    final fix = store.fixes.first;
    store.bookmark(fix);
    store.view(fix);
    expect(store.saved, contains(fix.id));
    expect(store.viewed.first, fix.id);
    store.bookmark(fix);
    expect(store.saved, isNot(contains(fix.id)));
  });

  test('progress completes and can be reversed', () {
    final store = Store();
    final fix = store.fixes.first;
    for (var index = 0; index < fix.steps.length; index++) {
      store.step(fix, index);
    }
    expect(store.done(fix.id), fix.steps.length);
    expect(store.finished, contains(fix.id));
    store.step(fix, 0);
    expect(store.done(fix.id), fix.steps.length - 1);
    expect(store.finished, isNot(contains(fix.id)));
  });

  testWidgets('welcome screen enters the app and bottom navigation works', (
    tester,
  ) async {
    await tester.pumpWidget(const PocketFixApp());
    expect(find.text('PocketFix'), findsOneWidget);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('What do you need to fix?'), findsOneWidget);
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(
      find.text('Browse practical solutions by category.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('PocketFixer'), findsOneWidget);
  });

  testWidgets('search page filters seeded content', (tester) async {
    final store = Store()..welcome = false;
    await tester.pumpWidget(
      AppStore(
        store: store,
        child: const MaterialApp(home: Shell()),
      ),
    );
    await tester.tap(find.text('Search a problem...'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'keyboard');
    await tester.pump();
    expect(find.text('Clean a Laptop Keyboard'), findsOneWidget);
  });
}
