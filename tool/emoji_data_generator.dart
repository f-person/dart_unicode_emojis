import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:unicode_emojis/src/emoji_dto.dart';
import 'package:unicode_emojis/src/emoji.dart';

class EmojiDataGenerator {
  static const emojiDataUrl =
      'https://raw.githubusercontent.com/milesj/emojibase/refs/heads/master/packages/data/en/data.raw.json';
  static const groupsMetaUrl =
      'https://raw.githubusercontent.com/milesj/emojibase/refs/heads/master/packages/data/meta/groups.json';

  Future<List<EmojiDto>> fetchData() async {
    final response = await http.get(Uri.parse(emojiDataUrl));
    if (response.statusCode != 200) {
      throw Exception('Failed to fetch emoji data: ${response.statusCode}');
    }

    final List<dynamic> jsonData = json.decode(response.body);
    final emojis = <EmojiDto>[];

    for (int i = 0; i < jsonData.length; i++) {
      try {
        final emoji = EmojiDto.fromJson(jsonData[i]);
        emojis.add(emoji);
      } catch (e) {
        print('Error parsing emoji at index $i: ${jsonData[i]}');
        print('Error: $e');
        rethrow;
      }
    }

    return emojis;
  }

  Future<Map<String, dynamic>> fetchGroupsMetadata() async {
    final response = await http.get(Uri.parse(groupsMetaUrl));
    if (response.statusCode != 200) {
      throw Exception(
        'Failed to fetch groups metadata: ${response.statusCode}',
      );
    }

    return json.decode(response.body);
  }

  Future<void> generateEmojiDataFile() async {
    print('Fetching emoji data...');
    final emojis = await fetchData();

    print('Processing ${emojis.length} emojis...');
    final highLevelEmojis = emojis
        .map((dto) => dto.toEntity())
        .nonNulls
        .toList();

    print('Generating Dart code...');
    final dartCode = _generateDartCode(highLevelEmojis);

    final file = File('lib/src/unicode_emojis.dart');
    await file.writeAsString(dartCode);

    print('Generated emoji data file with ${highLevelEmojis.length} emojis');
  }

  String _generateDartCode(List<HighLevelEmoji> emojis) {
    final buffer = StringBuffer();

    buffer.writeln('// Generated file - do not edit manually');
    buffer.writeln('// Generated from emojibase data');
    buffer.writeln();
    buffer.writeln("import 'emoji.dart';");
    buffer.writeln();
    buffer.writeln(
      '/// All Unicode emojis grouped by category for emoji picker usage',
    );
    buffer.writeln('class UnicodeEmojis {');
    buffer.writeln('  static const List<HighLevelEmoji> all = [');

    for (final emoji in emojis) {
      buffer.writeln('    ${_generateEmojiCode(emoji)},');
    }

    buffer.writeln('  ];');
    buffer.writeln();

    // Generate grouped emojis for easy category access
    final groupedEmojis = <EmojiGroup, List<HighLevelEmoji>>{};
    for (final emoji in emojis) {
      groupedEmojis.putIfAbsent(emoji.emoji.group, () => []).add(emoji);
    }

    buffer.writeln('  /// Emojis grouped by category for efficient filtering');
    buffer.writeln(
      '  static const Map<EmojiGroup, List<HighLevelEmoji>> byGroup = {',
    );

    for (final entry in groupedEmojis.entries) {
      buffer.writeln('    EmojiGroup.${entry.key.name}: [');
      for (final emoji in entry.value) {
        buffer.writeln('      ${_generateEmojiCode(emoji)},');
      }
      buffer.writeln('    ],');
    }

    buffer.writeln('  };');
    buffer.writeln('}');

    return buffer.toString();
  }

  String _generateEmojiCode(HighLevelEmoji emoji) {
    final skinVariationsCode = emoji.skinVariations == null
        ? 'null'
        : '[${emoji.skinVariations!.map(_generateSkinVariationCode).join(', ')}]';

    return '''HighLevelEmoji(
      Emoji(
        label: '${_escapeString(emoji.emoji.label)}',
        emoji: '${_escapeString(emoji.emoji.emoji)}',
        order: ${emoji.emoji.order},
        group: EmojiGroup.${emoji.emoji.group.name},
        subgroup: EmojiSubGroup.${emoji.emoji.subgroup.name},
        version: ${emoji.emoji.version},
      ),
      skinVariations: $skinVariationsCode,
      tags: ${emoji.tags != null ? '[${emoji.tags!.map((tag) => "'${_escapeString(tag)}'").join(', ')}]' : 'null'},
    )''';
  }

  String _generateSkinVariationCode(EmojiSkinToneVariation variation) {
    final emojiCode =
        '''Emoji(
        label: '${_escapeString(variation.emoji.label)}',
        emoji: '${_escapeString(variation.emoji.emoji)}',
        order: ${variation.emoji.order},
        group: EmojiGroup.${variation.emoji.group.name},
        subgroup: EmojiSubGroup.${variation.emoji.subgroup.name},
        version: ${variation.emoji.version},
      )''';

    return switch (variation) {
      SingleToneVariation(tone: final tone) =>
        '''SingleToneVariation(
      $emojiCode,
      tone: EmojiSkinTone.${tone.name},
    )''',
      MultiToneVariation(tones: final tones) =>
        '''MultiToneVariation(
      $emojiCode,
      tones: [${tones.map((t) => 'EmojiSkinTone.${t.name}').join(', ')}],
    )''',
    };
  }

  // todo: is this necessary?
  String _escapeString(String str) {
    return str.replaceAll("'", "\\'").replaceAll('\n', '\\n');
  }
}

/// Fetches the latest json data from emojibase.dev and generates the local data.
///
void main() async {
  final generator = EmojiDataGenerator();
  try {
    // First, let's debug the JSON structure
    final response = await http.get(Uri.parse(EmojiDataGenerator.emojiDataUrl));
    final List<dynamic> jsonData = json.decode(response.body);

    print('Total emojis: ${jsonData.length}');
    if (jsonData.isNotEmpty) {
      print('First emoji structure: ${json.encode(jsonData[0])}');
      print(
        'Sample keys: ${(jsonData[0] as Map<String, dynamic>).keys.toList()}',
      );

      // Look for an emoji with skins
      for (int i = 0; i < jsonData.length && i < 20; i++) {
        final emoji = jsonData[i] as Map<String, dynamic>;
        if (emoji.containsKey('skins') && emoji['skins'] != null) {
          print('Emoji with skins: ${json.encode(emoji)}');
          break;
        }
      }
    }

    await generator.generateEmojiDataFile();

    // run dart format
    Process.runSync('dart', ['format', 'lib/src/unicode_emojis.dart']);
    print('Emoji data generation completed successfully!');
  } catch (e, stackTrace) {
    print('Error generating emoji data: $e');
    print('Stack trace: $stackTrace');
    exit(1);
  }
}
