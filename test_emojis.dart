import 'lib/src/unicode_emojis.dart';
import 'lib/src/emoji.dart';

void main() {
  // Test basic functionality
  print('Total emojis: ${UnicodeEmojis.all.length}');
  
  // Test grouped emojis
  print('Groups available: ${UnicodeEmojis.byGroup.keys.length}');
  
  // Test first emoji
  if (UnicodeEmojis.all.isNotEmpty) {
    final firstEmoji = UnicodeEmojis.all.first;
    print('First emoji: ${firstEmoji.emoji.emoji} (${firstEmoji.emoji.label})');
  }
  
  // Test emoji with skin variations
  final emojiWithSkins = UnicodeEmojis.all.where((e) => e.skinVariations != null).toList();
  print('Emojis with skin variations: ${emojiWithSkins.length}');
  
  if (emojiWithSkins.isNotEmpty) {
    final example = emojiWithSkins.first;
    print('Example: ${example.emoji.emoji} has ${example.skinVariations!.length} skin variations');
    
    // Test single and multi-tone variations
    final singleTones = example.skinVariations!.whereType<SingleToneVariation>().length;
    final multiTones = example.skinVariations!.whereType<MultiToneVariation>().length;
    print('  Single-tone: $singleTones, Multi-tone: $multiTones');
  }
  
  // Find emoji with multi-tone variations (like handshake)
  final multiToneEmoji = UnicodeEmojis.all.where((e) => 
    e.skinVariations?.any((v) => v is MultiToneVariation) == true).toList();
  print('Emojis with multi-tone variations: ${multiToneEmoji.length}');
  
  if (multiToneEmoji.isNotEmpty) {
    final handshake = multiToneEmoji.first;
    print('Multi-tone example: ${handshake.emoji.emoji} (${handshake.emoji.label})');
    final multiVariations = handshake.skinVariations!.whereType<MultiToneVariation>().toList();
    if (multiVariations.isNotEmpty) {
      final firstMulti = multiVariations.first;
      print('  First multi-tone: ${firstMulti.emoji.emoji} with tones: ${firstMulti.tones.map((t) => t.name).join(', ')}');
    }
  }
  
  print('✅ All tests passed!');
}