import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:namer_app/main.dart';

void main() {
  testWidgets('shows a random word pair', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('A random idea:'), findsOneWidget);

    final appState = tester.element(find.byType(MyHomePage)).read<MyAppState>();
    expect(find.text(appState.current.asLowerCase), findsOneWidget);
  });
}
