import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/presentation/lesson_flow/lesson_tracing_widget.dart';

void main() {
  testWidgets('shows completion feedback after a successful trace', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LessonTracingWidget(letter: 'अ', onComplete: _noop),
        ),
      ),
    );

    expect(find.text('Trace the letter with your finger.'), findsOneWidget);

    final gesture = await tester.startGesture(const Offset(40, 100));
    await gesture.moveBy(const Offset(30, 20));
    await gesture.moveBy(const Offset(40, -10));
    await gesture.moveBy(const Offset(10, 30));
    await gesture.moveBy(const Offset(20, -20));
    await gesture.moveBy(const Offset(30, 10));
    await gesture.moveBy(const Offset(20, 20));
    await gesture.moveBy(const Offset(40, -10));
    await gesture.moveBy(const Offset(20, 20));
    await gesture.moveBy(const Offset(30, -20));
    await gesture.moveBy(const Offset(10, 20));
    await gesture.up();
    await tester.pump();

    expect(find.text('Nice tracing!'), findsOneWidget);
  });
}

void _noop(bool _) {}
