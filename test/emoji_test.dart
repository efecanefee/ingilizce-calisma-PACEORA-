import 'package:flutter_test/flutter_test.dart';
import 'package:paceora/app/emoji_reaction.dart';
import 'package:paceora/app/motion.dart';
import 'package:paceora/data/profile_style.dart';

void main() {
  test('avatarlar kategorilere ayrılmış ve tekrar yok', () {
    expect(avatarCategories.length, greaterThanOrEqualTo(5));
    expect(avatarEmojis.toSet().length, avatarEmojis.length);
    // Eski kayıtlar bozulmasın: varsayılan avatar hâlâ ilk sırada.
    expect(avatarEmojis.first, const ProfileStyle().emoji);
  });

  test('tepki emojisi doğru/yanlışa göre seçilir', () {
    EmojiReactions.answer(correct: true);
    expect(EmojiReactions.correctEmojis, contains(EmojiReactions.current.value!.$1));
    EmojiReactions.answer(correct: false);
    expect(EmojiReactions.wrongEmojis, contains(EmojiReactions.current.value!.$1));
  });

  test('animasyonlar azaltılmışsa tepki gösterilmez', () {
    EmojiReactions.current.value = null;
    final before = Motion.reduced;
    Motion.reduced = true;
    EmojiReactions.answer(correct: true);
    expect(EmojiReactions.current.value, isNull);
    Motion.reduced = before;
  });
}
