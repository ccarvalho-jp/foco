import 'package:flutter/material.dart';

/// Assinatura visual do Foco: a "lombada" de cor que identifica a disciplina
/// em cada linha (RN3.1). É decoração — o significado nunca depende só da cor.
class DisciplineStripe extends StatelessWidget {
  const DisciplineStripe({
    super.key,
    required this.color,
    this.width = 4,
    this.height,
  });

  /// Cor da disciplina (ver `FocoColors.disciplinePalette`).
  final Color color;

  /// Largura da lombada em dp. Padrão 4.
  final double width;

  /// Altura da lombada em dp; `null` deixa a altura ser definida pelo pai.
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
