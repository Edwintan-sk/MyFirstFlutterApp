import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:hobby_tracker/main.dart';
import 'package:hobby_tracker/providers/hobby_provider.dart';

void main() {
  testWidgets('shows empty hobby message', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => HobbyProvider(),
        child: const HobbyTrackerApp(),
      ),
    );

    expect(find.text('No hobbies added yet!'), findsOneWidget);
  });
}