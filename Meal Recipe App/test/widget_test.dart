import 'package:flutter_test/flutter_test.dart';
import 'package:rasoi/app/app.dart';

void main() {
  testWidgets('home screen opens ingredient selection', (tester) async {
    await tester.pumpWidget(const RecipeApp());

    expect(find.text('Good food starts\nwith what you have.'), findsOneWidget);
    await tester.tap(find.text('Find a recipe'));
    await tester.pumpAndSettle();

    expect(find.text('What do you have?'), findsOneWidget);
    expect(find.text('Choose ingredients'), findsOneWidget);
  });
}
