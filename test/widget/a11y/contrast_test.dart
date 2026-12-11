import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foco/app/theme/theme.dart';
import 'package:foco/app/theme/tokens.dart';

/// WCAG 2.2 relative contrast ratio between two opaque colors.
double contrast(Color a, Color b) {
  final double la = a.computeLuminance();
  final double lb = b.computeLuminance();
  final double lighter = math.max(la, lb);
  final double darker = math.min(la, lb);
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  group('text contrast (AA >= 4.5:1)', () {
    void checkScheme(ColorScheme scheme, String name) {
      final List<(String, Color, Color)> pairs = <(String, Color, Color)>[
        ('$name onSurface/surface', scheme.onSurface, scheme.surface),
        (
          '$name onSurfaceVariant/surface',
          scheme.onSurfaceVariant,
          scheme.surface,
        ),
        ('$name onPrimary/primary', scheme.onPrimary, scheme.primary),
        ('$name onError/error', scheme.onError, scheme.error),
        (
          '$name onSecondaryContainer/secondaryContainer',
          scheme.onSecondaryContainer,
          scheme.secondaryContainer,
        ),
        (
          '$name onPrimaryContainer/primaryContainer',
          scheme.onPrimaryContainer,
          scheme.primaryContainer,
        ),
        (
          '$name onTertiaryContainer/tertiaryContainer',
          scheme.onTertiaryContainer,
          scheme.tertiaryContainer,
        ),
      ];
      for (final (String label, Color foreground, Color background) in pairs) {
        expect(
          contrast(foreground, background),
          greaterThanOrEqualTo(4.5),
          reason: label,
        );
      }
    }

    test('light theme', () => checkScheme(focoLightTheme.colorScheme, 'luz'));
    test('dark theme', () => checkScheme(focoDarkTheme.colorScheme, 'escuro'));
  });

  group('non-text contrast (>= 3:1)', () {
    test('outline separates from the paper surface', () {
      expect(
        contrast(focoLightTheme.colorScheme.outline, FocoColors.paper),
        greaterThanOrEqualTo(3),
      );
    });

    test('the accent reads on paper', () {
      expect(
        contrast(FocoColors.accent, FocoColors.paper),
        greaterThanOrEqualTo(3),
      );
    });

    test('every discipline color reads on paper and paperDim', () {
      for (final Color color in FocoColors.disciplinePalette) {
        expect(
          contrast(color, FocoColors.paper),
          greaterThanOrEqualTo(3),
          reason: 'sobre paper: $color',
        );
        expect(
          contrast(color, FocoColors.paperDim),
          greaterThanOrEqualTo(3),
          reason: 'sobre paperDim: $color',
        );
      }
    });
  });
}
