/// Ev signature mini-games (shared rules, all aisles).
enum SignatureGameModeId {
  pictureWord,
  groupPhoto,
  wordSticker;

  String get localizationKey => switch (this) {
        SignatureGameModeId.pictureWord => 'game_picture_word',
        SignatureGameModeId.groupPhoto => 'game_group_photo',
        SignatureGameModeId.wordSticker => 'game_word_sticker',
      };

  String get storageSegment => name;
}
