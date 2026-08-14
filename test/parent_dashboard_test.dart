import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/profile/presentation/parent_dashboard_screen.dart';

void main() {
  testWidgets('parent dashboard renders with overview content', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ParentDashboardScreen()));

    expect(find.text('Parent Dashboard'), findsOneWidget);
    expect(find.textContaining('Child overview'), findsOneWidget);
    expect(find.textContaining('This week'), findsOneWidget);
    expect(find.textContaining('Learning journey'), findsOneWidget);
  });
}
