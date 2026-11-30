import 'package:flutter/material.dart';

/// Uygulamanın emoji dili: her anlam için tek bir emoji. Yeni bir yerde
/// emoji kullanılacaksa önce buradan seçilir; böylece aynı şey her ekranda
/// aynı emojiyle anlatılır.
abstract final class Emojis {
  // Çalışma ve ilerleme
  static const streak = '🔥';
  static const goal = '🎯';
  static const level = '🚀';
  static const badge = '🏅';
  static const trophy = '🏆';
  static const star = '⭐';
  static const sparkle = '✨';
  static const party = '🎉';
  static const strong = '💪';
  static const lightning = '⚡';

  // İçerik
  static const word = '📖';
  static const report = '📊';
  static const growth = '📈';
  static const plan = '🗓️';
  static const idea = '💡';

  // Cevap tepkileri
  static const correct = ['🎉', '✨', '💪', '🔥', '👏', '🙌'];
  static const wrong = ['🤔', '💡', '🙈', '😅'];

  // Kutlamalar
  static const levelUp = [level, star, party, trophy];
  static const newBadge = [badge, sparkle, party];
  static const streakGoal = [streak, strong, streak, lightning];
  static const generic = [party, sparkle, star];
}

/// Emoji boyutları: metin içi, liste, seçici, vurgu ve tepki.
enum EmojiSize {
  inline(16),
  small(20),
  medium(24),
  large(40),
  hero(56);

  const EmojiSize(this.points);

  final double points;
}

/// Emojiyi her yerde aynı kurallarla çizer: yazı ölçeğiyle büyümez (kutusundan
/// taşmasın), satır yüksekliği sabittir, istenirse ekran okuyucuya anlamı
/// söylenir; söylenmezse süs sayılıp atlanır.
class AppEmoji extends StatelessWidget {
  const AppEmoji(
    this.emoji, {
    super.key,
    this.size = EmojiSize.medium,
    this.points,
    this.label,
  });

  final String emoji;
  final EmojiSize size;

  /// [size] yerine serbest boyut (ör. avatarın yarısı).
  final double? points;

  /// Ekran okuyucunun okuyacağı anlam; null ise emoji süstür.
  final String? label;

  @override
  Widget build(BuildContext context) {
    final text = Text(
      emoji,
      textScaler: TextScaler.noScaling,
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: points ?? size.points, height: 1.15),
    );
    if (label == null) return ExcludeSemantics(child: text);
    return Semantics(label: label, excludeSemantics: true, child: text);
  }
}
