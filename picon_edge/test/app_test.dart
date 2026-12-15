import 'package:flutter_test/flutter_test.dart';
import 'package:picon_edge/main.dart' as app;

void main() {
  testWidgets('The app starts without WAMR', (tester) async {
    await app.main();
    await tester.pumpAndSettle();

    expect(find.text('P!CON Edge'), findsOneWidget);
  });
}
