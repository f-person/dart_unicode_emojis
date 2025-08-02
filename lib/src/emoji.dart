enum EmojiGroup {
  smileysEmotion,
  peopleBody,
  component,
  animalsNature,
  foodDrink,
  travelPlaces,
  activities,
  objects,
  symbols,
  flags,
}

enum EmojiSubGroup {
  faceSmiling,
  faceAffection,
  faceTongue,
  faceHand,
  faceNeutralSkeptical,
  faceSleepy,
  faceUnwell,
  faceHat,
  faceGlasses,
  faceConcerned,
  faceNegative,
  faceCostume,
  catFace,
  monkeyFace,
  heart,
  emotion,
  handFingersOpen,
  handFingersPartial,
  handSingleFinger,
  handFingersClosed,
  hands,
  handProp,
  bodyParts,
  person,
  personGesture,
  personRole,
  personFantasy,
  personActivity,
  personSport,
  personResting,
  family,
  personSymbol,
  skinTone,
  hairStyle,
  animalMammal,
  animalBird,
  animalAmphibian,
  animalReptile,
  animalMarine,
  animalBug,
  plantFlower,
  plantOther,
  foodFruit,
  foodVegetable,
  foodPrepared,
  foodAsian,
  foodMarine,
  foodSweet,
  drink,
  dishware,
  placeMap,
  placeGeographic,
  placeBuilding,
  placeReligious,
  placeOther,
  transportGround,
  transportWater,
  transportAir,
  hotel,
  time,
  skyWeather,
  event,
  awardMedal,
  sport,
  game,
  artsAndCrafts,
  clothing,
  sound,
  music,
  musicalInstrument,
  phone,
  computer,
  lightAndVideo,
  bookPaper,
  money,
  mail,
  writing,
  office,
  lock,
  tool,
  science,
  medical,
  household,
  otherObject,
  transportSign,
  warning,
  arrow,
  religion,
  zodiac,
  avSymbol,
  gender,
  math,
  punctuation,
  currency,
  otherSymbol,
  keycap,
  alphanum,
  geometric,
  flag,
  countryFlag,
  subdivisionFlag,
}

class Emoji {
  const Emoji({
    required this.label,
    required this.emoji,
    required this.order,
    required this.group,
    required this.subgroup,
    required this.version,
  });

  /// he name of the emoji.
  /// e.g., "person golfing: medium skin tone"
  final String label;

  /// the emoji symbol.
  final String emoji;

  /// additional text that is linked to this emoji.
  /// not yet sure what the point of _this_ is
  //final String text;

  // NOTE: in the original dataset, there is also a "type", which can have the value of either 0 or 1
  //       it determines whether `text` or `emoji` should be used to represent an emoji.
  // 			 however, it isn't reaaallly clear what the difference between the two is.
  //       we don't need this distinction in our app, but it might still make sense to pick either one
  //       when parsing the dataset.
  // final int type;

  /// the global ordering of othis emoji.
  /// note that this keeps increasing even for "skin tone" emojis.
  /// e.g., if a 🫳 has `229` as order, it's first skin tone, 🫳🏻 will have `230`
  final int order;

  /// The global group this emoji belongs to.
  final EmojiGroup group;

  final EmojiSubGroup subgroup;

  /// indicates the unicode version this emoji was added in.
  final double version;
}

/// Represents the highest-level emoji, which _possibly_ has [skinVariations].
class HighLevelEmoji {
  const HighLevelEmoji(this.emoji, {required this.skinVariations, this.tags});

  final Emoji emoji;

  /// The skin variations of this emoji.
  ///
  /// Contains both single-tone variations (keyed by tone) and multi-tone variations
  /// (stored as separate entries with distinct identifiers).
  final List<EmojiSkinToneVariation>? skinVariations;

  final List<String>? tags;
}

sealed class EmojiSkinToneVariation {
  const EmojiSkinToneVariation(this.emoji);

  final Emoji emoji;
}

/// Single skin tone variation (most common case)
class SingleToneVariation extends EmojiSkinToneVariation {
  const SingleToneVariation(super.emoji, {required this.tone});

  final EmojiSkinTone tone;
}

/// Multi-tone variation for emojis like handshakes with different skin tones
class MultiToneVariation extends EmojiSkinToneVariation {
  const MultiToneVariation(super.emoji, {required this.tones});

  final List<EmojiSkinTone> tones;
}

enum EmojiSkinTone {
  dark,
  mediumDark,
  mediumLight,
  medium,
  light;

  static EmojiSkinTone defaultTone = medium;
}
