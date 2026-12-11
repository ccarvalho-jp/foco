import 'package:flutter/material.dart';

import '../../../app/theme/tokens.dart';

/// Tom semântico de um selo de status.
enum BadgeTone { neutral, danger, success, warning }

/// Selo textual de status. A cor reforça, mas o [label] é que carrega o
/// significado — atraso e status nunca dependem só da cor (WCAG 2.2 AA).
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    this.tone = BadgeTone.neutral,
  });

  /// Texto do selo, em sentence case (ex.: "Atrasada").
  final String label;

  /// Tom semântico do selo.
  final BadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final (Color background, Color foreground) = _palette(
      tone,
      theme.brightness,
    );

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: FocoSpacing.sm,
        vertical: FocoSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(FocoRadii.control),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelLarge?.copyWith(color: foreground),
      ),
    );
  }

  /// Par (fundo, texto) por tom, com contraste de texto >= 4.5:1.
  (Color, Color) _palette(BadgeTone tone, Brightness brightness) {
    final bool dark = brightness == Brightness.dark;
    return switch (tone) {
      BadgeTone.neutral =>
        dark
            ? (const Color(0xFF2A241E), const Color(0xFFEDE6DD))
            : (FocoColors.paperDim, FocoColors.ink),
      BadgeTone.danger =>
        dark
            ? (const Color(0xFF5C1F1B), const Color(0xFFF2B8B5))
            : (const Color(0xFFF7DAD7), const Color(0xFF7A1A16)),
      BadgeTone.success =>
        dark
            ? (const Color(0xFF1F3D24), const Color(0xFF9CCBA0))
            : (const Color(0xFFD9E8DA), const Color(0xFF24552B)),
      BadgeTone.warning =>
        dark
            ? (const Color(0xFF4A3708), const Color(0xFFE9C46A))
            : (const Color(0xFFF3E4C2), const Color(0xFF5C4100)),
    };
  }
}
