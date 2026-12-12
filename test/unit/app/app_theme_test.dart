import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sport_running/app/theme/app_theme.dart';

double _lum(Color c) {
  double ch(double v) =>
      v <= 0.03928 ? v / 12.92 : math.pow((v + 0.055) / 1.055, 2.4).toDouble();
  return 0.2126 * ch(c.r) + 0.7152 * ch(c.g) + 0.0722 * ch(c.b);
}

double contrast(Color a, Color b) {
  final l1 = _lum(a), l2 = _lum(b);
  return (math.max(l1, l2) + 0.05) / (math.min(l1, l2) + 0.05);
}

void main() {
  // WCAG AA body text needs 4.5:1. Dark values are an unapproved proposal; this only guards legibility.
  for (final entry in {
    'light': AppTheme.light,
    'dark': AppTheme.dark,
  }.entries) {
    final s = entry.value.colorScheme;
    test(
      '${entry.key}: primary button text is legible',
      () => expect(contrast(s.onPrimary, s.primary), greaterThanOrEqualTo(4.5)),
    );
    test(
      '${entry.key}: text on surface is legible',
      () => expect(contrast(s.onSurface, s.surface), greaterThanOrEqualTo(4.5)),
    );
    test(
      '${entry.key}: text on the highlighted card is legible',
      () => expect(
        contrast(s.onPrimaryContainer, s.primaryContainer),
        greaterThanOrEqualTo(4.5),
      ),
    );
  }

  test('light theme uses the measured design primary colour', () {
    expect(AppTheme.light.colorScheme.primary, AppColors.lightPrimary);
    expect(AppTheme.light.colorScheme.brightness, Brightness.light);
    expect(AppTheme.dark.colorScheme.brightness, Brightness.dark);
  });
}
