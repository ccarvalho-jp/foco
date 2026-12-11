import 'package:flutter/material.dart';

import 'tokens.dart';

/// Números sempre tabulares: tempos e estatísticas não "dançam" ao atualizar.
const List<FontFeature> _tabularFigures = <FontFeature>[
  FontFeature.tabularFigures(),
];

/// Escala: display 30/46 · title 24 · headline 18/24 · body 16 · label 14 · caption 12.
/// Títulos em serifada (Noto Serif do sistema no Android) para o ar de caderno.
const TextTheme _baseTextTheme = TextTheme(
  displayLarge: TextStyle(
    fontFamily: 'serif',
    fontSize: 30,
    fontWeight: FontWeight.w600,
    height: 1.2,
    fontFeatures: _tabularFigures,
  ),
  displayMedium: TextStyle(
    fontFamily: 'serif',
    fontSize: 46,
    fontWeight: FontWeight.w600,
    height: 1.1,
    fontFeatures: _tabularFigures,
  ),
  titleLarge: TextStyle(
    fontFamily: 'serif',
    fontSize: 24,
    fontWeight: FontWeight.w500,
    height: 1.25,
    fontFeatures: _tabularFigures,
  ),
  headlineMedium: TextStyle(
    fontFamily: 'serif',
    fontSize: 24,
    fontWeight: FontWeight.w500,
    height: 1.2,
  ),
  headlineSmall: TextStyle(
    fontFamily: 'serif',
    fontSize: 18,
    fontWeight: FontWeight.w500,
    height: 1.3,
    fontFeatures: _tabularFigures,
  ),
  bodyLarge: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.4,
    fontFeatures: _tabularFigures,
  ),
  bodyMedium: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.4,
    fontFeatures: _tabularFigures,
  ),
  labelLarge: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.3,
    fontFeatures: _tabularFigures,
  ),
  bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, height: 1.35),
);

const ColorScheme _lightScheme = ColorScheme.light(
  primary: FocoColors.accent,
  onPrimary: Color(0xFFFFFFFF),
  primaryContainer: Color(0xFFF3D9CE),
  onPrimaryContainer: Color(0xFF40190C),
  secondary: Color(0xFF6B6259),
  onSecondary: Color(0xFFFFFFFF),
  secondaryContainer: Color(0xFFEDE6DD),
  onSecondaryContainer: Color(0xFF29241F),
  tertiary: FocoColors.success,
  onTertiary: Color(0xFFFFFFFF),
  tertiaryContainer: Color(0xFFD5E4D6),
  onTertiaryContainer: Color(0xFF12240F),
  error: FocoColors.danger,
  onError: Color(0xFFFFFFFF),
  errorContainer: Color(0xFFF7DAD7),
  onErrorContainer: Color(0xFF7A1A16),
  surface: FocoColors.paper,
  onSurface: FocoColors.ink,
  surfaceContainerHighest: FocoColors.paperDim,
  onSurfaceVariant: FocoColors.inkMuted,
  outline: Color(0xFF8A8078),
  outlineVariant: Color(0xFFDCD4C9),
);

const ColorScheme _darkScheme = ColorScheme.dark(
  primary: Color(0xFFF1A98A),
  onPrimary: Color(0xFF4A1E0D),
  primaryContainer: Color(0xFF6B2A14),
  onPrimaryContainer: Color(0xFFFFDBCC),
  secondary: Color(0xFFCFC4B8),
  onSecondary: Color(0xFF332D27),
  secondaryContainer: Color(0xFF423A32),
  onSecondaryContainer: Color(0xFFEDE2D6),
  tertiary: Color(0xFF9CCBA0),
  onTertiary: Color(0xFF123019),
  tertiaryContainer: Color(0xFF274A2C),
  onTertiaryContainer: Color(0xFFD5E8D6),
  error: Color(0xFFF2B8B5),
  onError: Color(0xFF601410),
  errorContainer: Color(0xFF8C1D18),
  onErrorContainer: Color(0xFFF9DEDC),
  surface: Color(0xFF14110E),
  onSurface: Color(0xFFEDE6DD),
  surfaceContainerHighest: Color(0xFF2A241E),
  onSurfaceVariant: Color(0xFFC9BFB4),
  outline: Color(0xFF8A8078),
  outlineVariant: Color(0xFF40382F),
);

/// Tema M3 do Foco para o [brightness] dado.
ThemeData buildFocoTheme(Brightness brightness) {
  final ColorScheme scheme = brightness == Brightness.light
      ? _lightScheme
      : _darkScheme;
  final TextTheme textTheme = _baseTextTheme.apply(
    bodyColor: scheme.onSurface,
    displayColor: scheme.onSurface,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: scheme.surface,
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: textTheme.titleLarge,
    ),
    cardTheme: CardThemeData(
      color: scheme.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FocoRadii.card),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: scheme.outlineVariant,
      thickness: 1,
      space: 1,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: scheme.surface,
      indicatorColor: scheme.primaryContainer,
      elevation: 0,
      labelTextStyle: WidgetStatePropertyAll<TextStyle?>(textTheme.labelLarge),
    ),
  );
}

final ThemeData focoLightTheme = buildFocoTheme(Brightness.light);
final ThemeData focoDarkTheme = buildFocoTheme(Brightness.dark);
