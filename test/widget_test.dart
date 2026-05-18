import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_companion/app.dart';

void main() {
  testWidgets('App starts correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: TravelCompanionApp(),
      ),
    );
    await tester.pumpAndSettle();
    
    expect(find.text('旅伴'), findsOneWidget);
    expect(find.text('首页'), findsOneWidget);
  });
}
