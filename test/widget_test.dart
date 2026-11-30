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
}
