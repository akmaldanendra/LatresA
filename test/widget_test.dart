import 'package:flutter_test/flutter_test.dart';
import 'package:latres_a/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp(isLoggedIn: false));
  });
}
