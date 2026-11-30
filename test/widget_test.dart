import 'package:english_words/english_words.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:namer_app/main.dart';

class _FakeAppState extends MyAppState {
  @override
  void getNext() {
    current = WordPair('alpha', 'beta');
    notifyListeners();
  }
}

void main() {
  testWidgets('shows a random word pair', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final appState = tester.element(find.byType(MyHomePage)).read<MyAppState>();
    final bigCard = tester.widget<BigCard>(find.byType(BigCard));

    expect(bigCard.pair, appState.current);
    expect(find.text(appState.current.asLowerCase), findsOneWidget);
  });

  testWidgets('Next button updates the word pair', (WidgetTester tester) async {
    final appState = _FakeAppState();
    await tester.pumpWidget(
      ChangeNotifierProvider<MyAppState>.value(
        value: appState,
        child: const MaterialApp(home: MyHomePage()),
      ),
    );

    await tester.tap(find.text('Next'));
    await tester.pump();

    expect(find.text('alphabeta'), findsOneWidget);
  });

  testWidgets('Like button toggles the current word pair', (
    WidgetTester tester,
  ) async {
    final appState = MyAppState();
    await tester.pumpWidget(
      ChangeNotifierProvider<MyAppState>.value(
        value: appState,
        child: const MaterialApp(home: MyHomePage()),
      ),
    );

    expect(find.byIcon(Icons.favorite_border), findsOneWidget);

    final likeButton = find.widgetWithText(ElevatedButton, 'Like');

    await tester.tap(find.text('Like'));
    await tester.pump();

    expect(appState.favorites, contains(appState.current));
    expect(
      find.descendant(of: likeButton, matching: find.byIcon(Icons.favorite)),
      findsOneWidget,
    );

    await tester.tap(find.text('Like'));
    await tester.pump();

    expect(appState.favorites, isNot(contains(appState.current)));
    expect(
      find.descendant(
        of: likeButton,
        matching: find.byIcon(Icons.favorite_border),
      ),
      findsOneWidget,
    );
  });

  testWidgets('navigation rail switches between Home and Favorites', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(GeneratorPage), findsOneWidget);

    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();

    expect(find.byType(FavoritesPage), findsOneWidget);
    expect(find.text('No favorites yet.'), findsOneWidget);
    expect(find.byType(GeneratorPage), findsNothing);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();

    expect(find.byType(GeneratorPage), findsOneWidget);
  });

  testWidgets('favorites page lists liked word pairs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    final appState = tester.element(find.byType(MyHomePage)).read<MyAppState>();

    await tester.tap(find.text('Like'));
    await tester.pump();

    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();

    expect(find.text('You have 1 favorites:'), findsOneWidget);
    expect(
      find.widgetWithText(ListTile, appState.current.asLowerCase),
      findsOneWidget,
    );
  });
}
