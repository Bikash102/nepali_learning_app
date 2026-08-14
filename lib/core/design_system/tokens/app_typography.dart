import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTypography {
  AppTypography._();

  static const double displaySize = 34;
  static const double headingSize = 28;
  static const double titleSize = 20;
  static const double subtitleSize = 16;
  static const double bodySize = 14;
  static const double captionSize = 12;

  static const TextStyle display = TextStyle(
    fontSize: displaySize,
    fontWeight: FontWeight.w800,
    height: 1.1,
    letterSpacing: -0.5,
  );

  static const TextStyle heading = TextStyle(
    fontSize: headingSize,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );

  static const TextStyle title = TextStyle(
    fontSize: titleSize,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: subtitleSize,
    fontWeight: FontWeight.w600,
    height: 1.35,
  );

  static const TextStyle body = TextStyle(
    fontSize: bodySize,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static const TextStyle caption = TextStyle(
    fontSize: captionSize,
    fontWeight: FontWeight.w500,
    height: 1.4,
  );

  static TextTheme buildTextTheme([TextTheme? base]) {
    final theme = base ?? const TextTheme();
    return theme.copyWith(
      displayLarge: display.copyWith(color: AppColors.onSurface),
      headlineMedium: heading.copyWith(color: AppColors.onSurface),
      titleLarge: title.copyWith(color: AppColors.onSurface),
      titleMedium: subtitle.copyWith(color: AppColors.onSurfaceVariant),
      bodyLarge: body.copyWith(color: AppColors.onSurface),
      bodyMedium: body.copyWith(color: AppColors.onSurfaceVariant),
      labelSmall: caption.copyWith(color: AppColors.onSurfaceVariant),
    );
  }
}
