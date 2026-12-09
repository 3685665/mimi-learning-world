String humanizeId(String id) {
  if (id.contains('_')) {
    return id
        .split('_')
        .where((w) => w.isNotEmpty)
        .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }
  final spaced = id.replaceAllMapped(
    RegExp(r'([a-z0-9])([A-Z])|([A-Z]+)([A-Z][a-z])'),
    (m) {
      if (m[1] != null) {
        return '${m[1]} ${m[2]}';
      }
      return '${m[3]} ${m[4]}';
    },
  );
  return spaced.isEmpty
      ? id
      : spaced[0].toUpperCase() + spaced.substring(1);
}