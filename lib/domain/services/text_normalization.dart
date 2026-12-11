/// Minimal, dependency-free diacritics folding for pt-BR text used in
/// case/accent-insensitive sorting (disciplines and tasks).
const Map<String, String> _folding = <String, String>{
  'á': 'a',
  'à': 'a',
  'ã': 'a',
  'â': 'a',
  'ä': 'a',
  'Á': 'a',
  'À': 'a',
  'Ã': 'a',
  'Â': 'a',
  'Ä': 'a',
  'é': 'e',
  'è': 'e',
  'ê': 'e',
  'ë': 'e',
  'É': 'e',
  'È': 'e',
  'Ê': 'e',
  'Ë': 'e',
  'í': 'i',
  'ì': 'i',
  'î': 'i',
  'ï': 'i',
  'Í': 'i',
  'Ì': 'i',
  'Î': 'i',
  'Ï': 'i',
  'ó': 'o',
  'ò': 'o',
  'õ': 'o',
  'ô': 'o',
  'ö': 'o',
  'Ó': 'o',
  'Ò': 'o',
  'Õ': 'o',
  'Ô': 'o',
  'Ö': 'o',
  'ú': 'u',
  'ù': 'u',
  'û': 'u',
  'ü': 'u',
  'Ú': 'u',
  'Ù': 'u',
  'Û': 'u',
  'Ü': 'u',
  'ç': 'c',
  'Ç': 'c',
  'ñ': 'n',
  'Ñ': 'n',
};

/// Returns [input] with common Latin diacritics folded to ASCII.
String stripDiacritics(String input) {
  final StringBuffer buffer = StringBuffer();
  for (final String char in input.split('')) {
    buffer.write(_folding[char] ?? char);
  }
  return buffer.toString();
}

/// Case- and accent-insensitive key for sorting and duplicate checks.
String normalizeKey(String input) =>
    stripDiacritics(input).toLowerCase().trim();

/// Compares two strings using their [normalizeKey] form.
int compareNormalized(String a, String b) =>
    normalizeKey(a).compareTo(normalizeKey(b));
