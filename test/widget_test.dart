import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n_planter/main.dart';

void main() {
  testWidgets('navigates to schedule and saves shared demo state', (
    tester,
  ) async {
    await tester.pumpWidget(const NPlanterApp());

    expect(find.text('N.Planter'), findsOneWidget);

    await tester.tap(find.text('Schedule'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('schedule-name-field')),
      'Evening herb pass',
    );
    await tester.enterText(find.byKey(const Key('schedule-area-field')), '64');

    await tester.ensureVisible(find.byKey(const Key('save-schedule-button')));
    await tester.tap(find.byKey(const Key('save-schedule-button')));
    await tester.pumpAndSettle();

    expect(find.text('Evening herb pass'), findsOneWidget);
    expect(find.textContaining('64 sq m'), findsWidgets);
  });
}
