import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:velora/screens/splash_screen.dart';

void main() {
  testWidgets('Splash displays brand and completes after 2.8 seconds', (tester) async {
    var finished = false;
    await tester.pumpWidget(MaterialApp(home: SplashScreen(onFinished: () => finished = true)));
    expect(find.text('Velora'), findsOneWidget);
    expect(finished, false);
    await tester.pump(const Duration(milliseconds: 2800));
    expect(finished, true);
    await tester.pumpWidget(const SizedBox());
  });
}
