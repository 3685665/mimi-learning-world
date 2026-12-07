enum WorldCue {
  roar,
  meow,
  bark,
  chirp,
  splash,
  rumble,
  honk,
  siren,
  rain,
  wind,
  thunder,
  chime,
  nibble,
  pop,
  drum,
  buzz,
  hoot,
  moo,
  neigh,
}

class ItemLesson {
  const ItemLesson({
    required this.id,
    required this.cue,
    required this.tags,
    required this.factEn,
    required this.factTr,
  });

  final String id;
  final WorldCue cue;
  final Set<String> tags;
  final String factEn;
  final String factTr;

  String factFor(String localeCode) => localeCode == 'tr' ? factTr : factEn;

  bool hasTag(String tag) => tags.contains(tag);
}
