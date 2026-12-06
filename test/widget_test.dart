import 'package:flutter_test/flutter_test.dart';
import 'package:lms_pba/app/app.dart';

void main() {
  testWidgets('App renders welcome screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const LeMaSinApp());

    expect(find.text('Welcome to LeMaSin'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
