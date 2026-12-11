/// RN3.1 — a study discipline. [colorValue] is an ARGB int taken from
/// `FocoColors.disciplinePalette` and identifies the discipline across the UI.
class Discipline {
  const Discipline({
    required this.id,
    required this.name,
    required this.colorValue,
    this.teacher,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final int colorValue;
  final String? teacher;
  final DateTime createdAt;
  final DateTime updatedAt;

  Discipline copyWith({
    String? name,
    int? colorValue,
    String? Function()? teacher,
    DateTime? updatedAt,
  }) {
    return Discipline(
      id: id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      teacher: teacher != null ? teacher() : this.teacher,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
