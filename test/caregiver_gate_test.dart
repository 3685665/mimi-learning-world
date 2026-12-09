import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mimi_learning_world/core/l10n/generated/app_localizations.dart';
import 'package:mimi_learning_world/features/caregiver_gate/caregiver_challenge.dart';
import 'package:mimi_learning_world/features/caregiver_gate/caregiver_gate.dart';

void main() {
  test('generated sums stay in two digits', () {
    final random = Random(42);
    for (var i = 0; i < 200; i++) {
      final challenge = CaregiverChallenge.generate(random);
      expect(challenge.answer, inInclusiveRange(20, 36));
      expect(challenge.left, inInclusiveRange(12, 19));
      expect(challenge.right, inInclusiveRange(8, 17));
    }
  });

  testWidgets('correct sum unlocks the gate', (tester) async {
    final random = Random(7);
    final expected = CaregiverChallenge.generate(Random(7));
    bool? allowed;

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Builder(
          builder: (context) {
            return TextButton(
              onPressed: () async {
                allowed = await showDialog<bool>(
                  context: context,
                  builder: (_) => CaregiverGateDialog(random: random),
                );
              },
              child: const Text('open'),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(
      find.text('What is ${expected.left} + ${expected.right}?'),
      findsOneWidget,
    );

    for (final digit in expected.answer.toString().split('')) {
      await tester.tap(find.byKey(Key('caregiver-digit-$digit')));
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(allowed, isTrue);
  });
}