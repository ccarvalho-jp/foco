import 'package:flutter/material.dart';

/// Tokens da identidade "papel e tinta" do Foco.
///
/// Neutros quentes (papel) com um único acento terracota. A cor do mundo
/// aparece no acento e na lombada das disciplinas, nunca no chrome.
abstract final class FocoColors {
  /// Fundo principal, tom de papel.
  static const Color paper = Color(0xFFFAF7F2);

  /// Superfície elevada / tom de papel mais escuro.
  static const Color paperDim = Color(0xFFF2EDE6);

  /// Texto principal (tinta).
  static const Color ink = Color(0xFF1F1B17);

  /// Texto secundário.
  static const Color inkMuted = Color(0xFF6B6259);

  /// Único acento: terracota-tinta. Ação primária e seleção.
  static const Color accent = Color(0xFFB4451E);

  /// Semântica: atraso / erro.
  static const Color danger = Color(0xFFB3261E);

  /// Semântica: meta batida / concluído.
  static const Color success = Color(0xFF3F7A46);

  /// Semântica: atenção / prazo próximo.
  static const Color warning = Color(0xFF8A6100);

  /// Paleta fixa de disciplinas: 8 tons dessaturados, todos com contraste
  /// de componente (>= 3:1) sobre [paper] e [paperDim].
  static const List<Color> disciplinePalette = <Color>[
    Color(0xFF8C4A2F), // terracota queimado
    Color(0xFF2F6E6A), // verde-água profundo
    Color(0xFF6A5B8C), // ameixa
    Color(0xFF7A5C10), // ocre
    Color(0xFF3F7A46), // oliva
    Color(0xFF9C3D5A), // vinho
    Color(0xFF3D5A8C), // azul-tinta
    Color(0xFF5B6B2F), // musgo
  ];
}

/// Escala de espaçamento em grid de 4dp.
abstract final class FocoSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

/// Raios aninhados (interno = externo - padding, mínimo 4).
abstract final class FocoRadii {
  static const double control = 10;
  static const double card = 14;
}
