import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/core/design_system/design_system.dart';

void main() {
  group('App design system', () {
    testWidgets('uses semantic theme tokens for consistent visuals', (tester) async {
      final theme = AppTheme.lightTheme();

      expect(theme.colorScheme.primary, AppColors.primary);
      expect(theme.colorScheme.secondary, AppColors.secondary);
      expect(theme.colorScheme.surface, AppColors.surface);
      expect(theme.colorScheme.error, AppColors.error);
      expect(theme.textTheme.displayLarge?.fontSize, AppTypography.displaySize);
    });

    testWidgets('provides reusable spacing tokens', (tester) async {
      expect(AppSpacing.xs, 4.0);
      expect(AppSpacing.sm, 8.0);
      expect(AppSpacing.md, 12.0);
      expect(AppSpacing.lg, 16.0);
      expect(AppSpacing.xl, 24.0);
      expect(AppSpacing.xxl, 32.0);
    });

    testWidgets('exposes accessible button semantics', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: Scaffold(
            body: AppPrimaryButton(
              label: 'Start learning',
              semanticLabel: 'Start learning journey',
              onPressed: () {},
            ),
          ),
        ),
      );

      final semantics = tester.getSemantics(find.text('Start learning'));
      expect(semantics, isNotNull);
      expect(find.bySemanticsLabel('Start learning journey'), findsOneWidget);
    });

    testWidgets('supports large text and small screens without overflow', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: MediaQuery(
            data: const MediaQueryData(size: Size(320, 640), textScaler: TextScaler.linear(1.5)),
            child: Scaffold(
              body: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: AppCard(
                  title: 'Practice',
                  subtitle: 'A short warm-up for today',
                  child: const Text('Hello'),
                ),
              ),
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.text('Practice'), findsOneWidget);
    });
  });
}
