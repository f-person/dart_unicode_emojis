// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'emoji_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmojiDto _$EmojiDtoFromJson(Map<String, dynamic> json) => EmojiDto(
  label: json['label'] as String,
  hexcode: json['hexcode'] as String,
  tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
  emoji: json['emoji'] as String,
  text: json['text'] as String?,
  type: (json['type'] as num).toInt(),
  order: (json['order'] as num?)?.toInt(),
  group: (json['group'] as num?)?.toInt(),
  subgroup: (json['subgroup'] as num?)?.toInt(),
  version: (json['version'] as num).toDouble(),
  skins: (json['skins'] as List<dynamic>?)
      ?.map((e) => EmojiSkinVariationDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$EmojiDtoToJson(EmojiDto instance) => <String, dynamic>{
  'label': instance.label,
  'hexcode': instance.hexcode,
  'tags': instance.tags,
  'emoji': instance.emoji,
  'text': instance.text,
  'type': instance.type,
  'order': instance.order,
  'group': instance.group,
  'subgroup': instance.subgroup,
  'version': instance.version,
  'skins': instance.skins,
};

EmojiSkinVariationDto _$EmojiSkinVariationDtoFromJson(
  Map<String, dynamic> json,
) => EmojiSkinVariationDto(
  label: json['label'] as String,
  hexcode: json['hexcode'] as String,
  emoji: json['emoji'] as String,
  text: json['text'] as String?,
  type: (json['type'] as num).toInt(),
  order: (json['order'] as num?)?.toInt(),
  group: (json['group'] as num?)?.toInt(),
  subgroup: (json['subgroup'] as num?)?.toInt(),
  version: (json['version'] as num).toDouble(),
  tone: json['tone'] as Object,
);

Map<String, dynamic> _$EmojiSkinVariationDtoToJson(
  EmojiSkinVariationDto instance,
) => <String, dynamic>{
  'label': instance.label,
  'hexcode': instance.hexcode,
  'emoji': instance.emoji,
  'text': instance.text,
  'type': instance.type,
  'order': instance.order,
  'group': instance.group,
  'subgroup': instance.subgroup,
  'version': instance.version,
  'tone': instance.tone,
};
