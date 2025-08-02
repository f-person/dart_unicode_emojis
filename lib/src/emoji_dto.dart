import 'package:json_annotation/json_annotation.dart';

import 'emoji.dart';

part 'emoji_dto.g.dart';

EmojiGroup _mapIntToGroup(int intValue) {
  return switch (intValue) {
    0 => EmojiGroup.smileysEmotion,
    1 => EmojiGroup.peopleBody,
    2 => EmojiGroup.component,
    3 => EmojiGroup.animalsNature,
    4 => EmojiGroup.foodDrink,
    5 => EmojiGroup.travelPlaces,
    6 => EmojiGroup.activities,
    7 => EmojiGroup.objects,
    8 => EmojiGroup.symbols,
    9 => EmojiGroup.flags,
    _ => EmojiGroup.smileysEmotion,
  };
}

EmojiSubGroup _mapIntToSubGroup(int intValue) {
  return switch (intValue) {
    0 => EmojiSubGroup.faceSmiling,
    1 => EmojiSubGroup.faceAffection,
    2 => EmojiSubGroup.faceTongue,
    3 => EmojiSubGroup.faceHand,
    4 => EmojiSubGroup.faceNeutralSkeptical,
    5 => EmojiSubGroup.faceSleepy,
    6 => EmojiSubGroup.faceUnwell,
    7 => EmojiSubGroup.faceHat,
    8 => EmojiSubGroup.faceGlasses,
    9 => EmojiSubGroup.faceConcerned,
    10 => EmojiSubGroup.faceNegative,
    11 => EmojiSubGroup.faceCostume,
    12 => EmojiSubGroup.catFace,
    13 => EmojiSubGroup.monkeyFace,
    14 => EmojiSubGroup.heart,
    15 => EmojiSubGroup.emotion,
    16 => EmojiSubGroup.handFingersOpen,
    17 => EmojiSubGroup.handFingersPartial,
    18 => EmojiSubGroup.handSingleFinger,
    19 => EmojiSubGroup.handFingersClosed,
    20 => EmojiSubGroup.hands,
    21 => EmojiSubGroup.handProp,
    22 => EmojiSubGroup.bodyParts,
    23 => EmojiSubGroup.person,
    24 => EmojiSubGroup.personGesture,
    25 => EmojiSubGroup.personRole,
    26 => EmojiSubGroup.personFantasy,
    27 => EmojiSubGroup.personActivity,
    28 => EmojiSubGroup.personSport,
    29 => EmojiSubGroup.personResting,
    30 => EmojiSubGroup.family,
    31 => EmojiSubGroup.personSymbol,
    32 => EmojiSubGroup.skinTone,
    33 => EmojiSubGroup.hairStyle,
    34 => EmojiSubGroup.animalMammal,
    35 => EmojiSubGroup.animalBird,
    36 => EmojiSubGroup.animalAmphibian,
    37 => EmojiSubGroup.animalReptile,
    38 => EmojiSubGroup.animalMarine,
    39 => EmojiSubGroup.animalBug,
    40 => EmojiSubGroup.plantFlower,
    41 => EmojiSubGroup.plantOther,
    42 => EmojiSubGroup.foodFruit,
    43 => EmojiSubGroup.foodVegetable,
    44 => EmojiSubGroup.foodPrepared,
    45 => EmojiSubGroup.foodAsian,
    46 => EmojiSubGroup.foodMarine,
    47 => EmojiSubGroup.foodSweet,
    48 => EmojiSubGroup.drink,
    49 => EmojiSubGroup.dishware,
    50 => EmojiSubGroup.placeMap,
    51 => EmojiSubGroup.placeGeographic,
    52 => EmojiSubGroup.placeBuilding,
    53 => EmojiSubGroup.placeReligious,
    54 => EmojiSubGroup.placeOther,
    55 => EmojiSubGroup.transportGround,
    56 => EmojiSubGroup.transportWater,
    57 => EmojiSubGroup.transportAir,
    58 => EmojiSubGroup.hotel,
    59 => EmojiSubGroup.time,
    60 => EmojiSubGroup.skyWeather,
    61 => EmojiSubGroup.event,
    62 => EmojiSubGroup.awardMedal,
    63 => EmojiSubGroup.sport,
    64 => EmojiSubGroup.game,
    65 => EmojiSubGroup.artsAndCrafts,
    66 => EmojiSubGroup.clothing,
    67 => EmojiSubGroup.sound,
    68 => EmojiSubGroup.music,
    69 => EmojiSubGroup.musicalInstrument,
    70 => EmojiSubGroup.phone,
    71 => EmojiSubGroup.computer,
    72 => EmojiSubGroup.lightAndVideo,
    73 => EmojiSubGroup.bookPaper,
    74 => EmojiSubGroup.money,
    75 => EmojiSubGroup.mail,
    76 => EmojiSubGroup.writing,
    77 => EmojiSubGroup.office,
    78 => EmojiSubGroup.lock,
    79 => EmojiSubGroup.tool,
    80 => EmojiSubGroup.science,
    81 => EmojiSubGroup.medical,
    82 => EmojiSubGroup.household,
    83 => EmojiSubGroup.otherObject,
    84 => EmojiSubGroup.transportSign,
    85 => EmojiSubGroup.warning,
    86 => EmojiSubGroup.arrow,
    87 => EmojiSubGroup.religion,
    88 => EmojiSubGroup.zodiac,
    89 => EmojiSubGroup.avSymbol,
    90 => EmojiSubGroup.gender,
    91 => EmojiSubGroup.math,
    92 => EmojiSubGroup.punctuation,
    93 => EmojiSubGroup.currency,
    94 => EmojiSubGroup.otherSymbol,
    95 => EmojiSubGroup.keycap,
    96 => EmojiSubGroup.alphanum,
    97 => EmojiSubGroup.geometric,
    98 => EmojiSubGroup.flag,
    99 => EmojiSubGroup.countryFlag,
    100 => EmojiSubGroup.subdivisionFlag,
    _ => EmojiSubGroup.faceSmiling,
  };
}

EmojiSkinTone _mapIntToSkinTone(int dtoValue) {
  return switch (dtoValue) {
    1 => EmojiSkinTone.light,
    2 => EmojiSkinTone.mediumLight,
    3 => EmojiSkinTone.medium,
    4 => EmojiSkinTone.mediumDark,
    5 => EmojiSkinTone.dark,

    _ => EmojiSkinTone.defaultTone,
  };
}

@JsonSerializable()
class EmojiDto {
  const EmojiDto({
    required this.label,
    required this.hexcode,
    this.tags,
    required this.emoji,
    this.text,
    required this.type,
    this.order,
    this.group,
    this.subgroup,
    required this.version,
    this.skins,
  });

  factory EmojiDto.fromJson(Map<String, dynamic> json) =>
      _$EmojiDtoFromJson(json);

  HighLevelEmoji? toEntity() {
    if (group == null) {
      return null; // no group: (the "regional indicator" symbols)
    }

    return HighLevelEmoji(
      Emoji(
        label: label,
        emoji: type == 0 ? (text ?? emoji) : emoji,
        order: order ?? 0,
        group: _mapIntToGroup(group ?? 0),
        subgroup: _mapIntToSubGroup(subgroup ?? 0),
        version: version,
      ),
      skinVariations: _mapSkinsToEntity(skins),
      tags: tags,
    );
  }

  List<EmojiSkinToneVariation>? _mapSkinsToEntity(
    List<EmojiSkinVariationDto>? skins,
  ) {
    if (skins == null || skins.isEmpty) {
      return null;
    }

    return skins.map((skinDto) => skinDto.toEntity()).toList();
  }

  final String label;
  final String hexcode;
  final List<String>? tags;
  final String emoji;
  final String? text;
  final int type;
  final int? order;
  final int? group;
  final int? subgroup;
  final double version;
  final List<EmojiSkinVariationDto>? skins;

  Map<String, dynamic> toJson() => _$EmojiDtoToJson(this);
}

@JsonSerializable()
class EmojiSkinVariationDto {
  const EmojiSkinVariationDto({
    required this.label,
    required this.hexcode,
    required this.emoji,
    this.text,
    required this.type,
    this.order,
    this.group,
    this.subgroup,
    required this.version,
    required this.tone,
  });

  factory EmojiSkinVariationDto.fromJson(Map<String, dynamic> json) =>
      _$EmojiSkinVariationDtoFromJson(json);

  final String label;
  final String hexcode;
  final String emoji;
  final String? text;
  final int type;
  final int? order;
  final int? group;
  final int? subgroup;
  final double version;

  @JsonKey(name: 'tone')
  final Object tone; // Can be int or List<int>

  EmojiSkinToneVariation toEntity() {
    final emojiEntity = Emoji(
      label: label,
      emoji: type == 0 ? (text ?? emoji) : emoji,
      order: order ?? 0,
      group: _mapIntToGroup(group ?? 0),
      subgroup: _mapIntToSubGroup(subgroup ?? 0),
      version: version,
    );

    if (tone is int) {
      // Single tone variation
      return SingleToneVariation(
        emojiEntity,
        tone: _mapIntToSkinTone(tone as int),
      );
    } else if (tone is List) {
      // Multi-tone variation
      final toneList = (tone as List).cast<int>();
      return MultiToneVariation(
        emojiEntity,
        tones: toneList.map(_mapIntToSkinTone).toList(),
      );
    } else {
      // Fallback to single tone with default
      return SingleToneVariation(emojiEntity, tone: EmojiSkinTone.defaultTone);
    }
  }

  Map<String, dynamic> toJson() => _$EmojiSkinVariationDtoToJson(this);
}
