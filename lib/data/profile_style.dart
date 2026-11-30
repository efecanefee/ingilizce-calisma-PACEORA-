import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'providers.dart';
import 'rewards.dart';

/// Profilin görünümü: avatar, renk, çerçeve ve rozet vitrini.
///
/// Yalnızca süs olduğu için veritabanında değil SharedPreferences'ta durur
/// (`profile_` önekli anahtarlar; "Her şeyi sıfırla" bunları da siler).

/// Seçilebilir bir avatar: emoji ve aramada eşleşen Türkçe adları.
typedef AvatarOption = ({String emoji, String names});

/// Avatar kategorileri: profil düzenleyicide sekme sekme gösterilir.
const avatarCategories = <(String, List<AvatarOption>)>[
  (
    'Hayvanlar',
    [
      (emoji: '🦊', names: 'tilki'),
      (emoji: '🐼', names: 'panda'),
      (emoji: '🦉', names: 'baykuş'),
      (emoji: '🐯', names: 'kaplan'),
      (emoji: '🐨', names: 'koala'),
      (emoji: '🐸', names: 'kurbağa'),
      (emoji: '🐙', names: 'ahtapot'),
      (emoji: '🦁', names: 'aslan'),
      (emoji: '🐧', names: 'penguen'),
      (emoji: '🐺', names: 'kurt'),
      (emoji: '🦄', names: 'tek boynuzlu at unicorn'),
      (emoji: '🐝', names: 'arı'),
      (emoji: '🐬', names: 'yunus'),
      (emoji: '🐢', names: 'kaplumbağa'),
      (emoji: '🐱', names: 'kedi'),
      (emoji: '🐶', names: 'köpek'),
      (emoji: '🐰', names: 'tavşan'),
      (emoji: '🐻', names: 'ayı'),
      (emoji: '🐵', names: 'maymun'),
      (emoji: '🦋', names: 'kelebek'),
      (emoji: '🐳', names: 'balina'),
      (emoji: '🦒', names: 'zürafa'),
      (emoji: '🐘', names: 'fil'),
      (emoji: '🦜', names: 'papağan'),
    ],
  ),
  (
    'Yüzler',
    [
      (emoji: '😀', names: 'gülen yüz mutlu'),
      (emoji: '😎', names: 'güneş gözlüklü havalı'),
      (emoji: '🤓', names: 'inek gözlüklü'),
      (emoji: '🥳', names: 'parti kutlama'),
      (emoji: '🤩', names: 'yıldız gözlü'),
      (emoji: '😇', names: 'melek'),
      (emoji: '🤠', names: 'kovboy'),
      (emoji: '🥸', names: 'kılık değiştirmiş bıyık'),
      (emoji: '🤖', names: 'robot'),
      (emoji: '👽', names: 'uzaylı'),
      (emoji: '👻', names: 'hayalet'),
      (emoji: '😺', names: 'gülen kedi'),
    ],
  ),
  (
    'Spor',
    [
      (emoji: '⚽', names: 'futbol top'),
      (emoji: '🏀', names: 'basketbol'),
      (emoji: '🏐', names: 'voleybol'),
      (emoji: '🎾', names: 'tenis'),
      (emoji: '🏈', names: 'amerikan futbolu'),
      (emoji: '⚾', names: 'beyzbol'),
      (emoji: '🏓', names: 'masa tenisi pinpon'),
      (emoji: '🥊', names: 'boks eldiveni'),
      (emoji: '🏆', names: 'kupa'),
      (emoji: '🥇', names: 'altın madalya birinci'),
      (emoji: '🛹', names: 'kaykay'),
      (emoji: '🏄', names: 'sörf'),
    ],
  ),
  (
    'Araçlar',
    [
      (emoji: '🏎️', names: 'yarış arabası araba'),
      (emoji: '🚗', names: 'araba otomobil'),
      (emoji: '🚙', names: 'cip suv araba'),
      (emoji: '🏍️', names: 'motosiklet motor'),
      (emoji: '🚀', names: 'roket'),
      (emoji: '✈️', names: 'uçak'),
      (emoji: '🚂', names: 'tren'),
      (emoji: '🚲', names: 'bisiklet'),
    ],
  ),
  (
    'Yiyecek',
    [
      (emoji: '🍕', names: 'pizza'),
      (emoji: '🍔', names: 'hamburger'),
      (emoji: '🍩', names: 'donut'),
      (emoji: '🍓', names: 'çilek'),
      (emoji: '🍉', names: 'karpuz'),
      (emoji: '🍦', names: 'dondurma'),
      (emoji: '🌮', names: 'taco'),
      (emoji: '🍣', names: 'suşi'),
      (emoji: '🧋', names: 'bubble tea çay'),
      (emoji: '🍫', names: 'çikolata'),
    ],
  ),
  (
    'Doğa',
    [
      (emoji: '🌈', names: 'gökkuşağı'),
      (emoji: '⭐', names: 'yıldız'),
      (emoji: '🌙', names: 'ay hilal'),
      (emoji: '☀️', names: 'güneş'),
      (emoji: '🔥', names: 'ateş alev'),
      (emoji: '⚡', names: 'şimşek yıldırım'),
      (emoji: '🌸', names: 'çiçek kiraz'),
      (emoji: '🍀', names: 'yonca şans'),
      (emoji: '🌊', names: 'dalga deniz'),
      (emoji: '🪐', names: 'gezegen satürn'),
    ],
  ),
];

/// Seçilebilir bütün avatarlar (kayıtlı seçimi doğrulamak için).
final avatarEmojis = [
  for (final (_, list) in avatarCategories) ...list.map((o) => o.emoji),
];

/// Türkçe aramada avatarları bulur (ör. "araba", "kedi"). Boş sorgu boş
/// liste döndürür.
List<String> searchAvatars(String query) {
  final q = query
      .trim()
      .replaceAll('İ', 'i')
      .replaceAll('I', 'ı')
      .toLowerCase();
  if (q.isEmpty) return const [];
  return [
    for (final (category, list) in avatarCategories)
      for (final o in list)
        if (o.names.contains(q) || category.toLowerCase().contains(q)) o.emoji,
  ];
}

/// Son seçilen avatarlar için en fazla kaç tane tutulur.
const recentAvatarsSize = 8;

/// Avatar arka plan renkleri.
const avatarColors = [
  Color(0xFFC6F432), // lime
  Color(0xFF60A5FA), // gök
  Color(0xFFA78BFA), // mor
  Color(0xFFFB923C), // turuncu
  Color(0xFFF472B6), // pembe
  Color(0xFF34D399), // yeşil
  Color(0xFFFBBF24), // kehribar
  Color(0xFF94A3B8), // gri
];

/// Avatar çerçevesi; oyuncu seviyesiyle açılır.
enum AvatarFrame {
  none('Sade', 1, []),
  bronze('Bronz', 3, [Color(0xFFE2A66B), Color(0xFF8C5A2B)]),
  silver('Gümüş', 5, [Color(0xFFF1F5F9), Color(0xFF94A3B8)]),
  gold('Altın', 7, [Color(0xFFFDE68A), Color(0xFFD97706)]);

  const AvatarFrame(this.label, this.unlockLevel, this.colors);

  final String label;

  /// Bu çerçeveyi açan oyuncu seviyesi.
  final int unlockLevel;
  final List<Color> colors;

  bool unlockedAt(int level) => level >= unlockLevel;

  /// Seviyenin açtığı en iyi çerçeve.
  static AvatarFrame bestFor(int level) =>
      values.lastWhere((f) => f.unlockedAt(level));
}

/// Vitrindeki en fazla rozet sayısı.
const showcaseSize = 3;

class ProfileStyle {
  const ProfileStyle({
    this.emoji = '🦊',
    this.colorIndex = 0,
    this.frame,
    this.showcase,
    this.recent = const [],
  });

  static const emojiKey = 'profile_avatar';
  static const colorKey = 'profile_color';
  static const frameKey = 'profile_frame';
  static const showcaseKey = 'profile_showcase';
  static const recentKey = 'profile_recent_avatars';

  final String emoji;
  final int colorIndex;

  /// null: seviyenin açtığı en iyi çerçeve kendiliğinden kullanılır.
  final AvatarFrame? frame;

  /// Son seçilen avatarlar, en yenisi başta.
  final List<String> recent;

  /// Kullanıcının seçtiği rozetler; null ise hiç seçim yapılmadı.
  final List<String>? showcase;

  Color get color => avatarColors[colorIndex % avatarColors.length];

  /// Kullanılacak çerçeve: seçilen açık değilse (seviye düşmez ama veri
  /// sıfırlanmış olabilir) seviyenin en iyisine düşülür.
  AvatarFrame frameFor(int level) {
    final chosen = frame;
    if (chosen != null && chosen.unlockedAt(level)) return chosen;
    return AvatarFrame.bestFor(level);
  }

  /// Vitrinde gösterilecek rozetler; yalnızca kazanılmış olanlar.
  ///
  /// Seçim yapılmadıysa kazanılanların en zorları (listenin sonundakiler)
  /// gösterilir, böylece vitrin baştan boş kalmaz.
  List<BadgeDef> showcaseBadges(Set<String> earned) {
    final picked = showcase;
    if (picked == null) {
      final all = badges.where((b) => earned.contains(b.id)).toList();
      return all.reversed.take(showcaseSize).toList();
    }
    return [
      for (final id in picked)
        if (earned.contains(id)) ?badges.where((b) => b.id == id).firstOrNull,
    ];
  }
}

class ProfileStyleNotifier extends Notifier<ProfileStyle> {
  @override
  ProfileStyle build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final frameName = prefs.getString(ProfileStyle.frameKey);
    final emoji = prefs.getString(ProfileStyle.emojiKey);
    return ProfileStyle(
      emoji: avatarEmojis.contains(emoji) ? emoji! : avatarEmojis.first,
      colorIndex: prefs.getInt(ProfileStyle.colorKey) ?? 0,
      frame: AvatarFrame.values.where((f) => f.name == frameName).firstOrNull,
      showcase: prefs.getStringList(ProfileStyle.showcaseKey),
      recent: [
        for (final e in prefs.getStringList(ProfileStyle.recentKey) ?? const <String>[])
          if (avatarEmojis.contains(e)) e,
      ],
    );
  }

  Future<void> setEmoji(String emoji) async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(ProfileStyle.emojiKey, emoji);
    final recent = [
      emoji,
      ...?prefs.getStringList(ProfileStyle.recentKey)?.where((e) => e != emoji),
    ].take(recentAvatarsSize).toList();
    await prefs.setStringList(ProfileStyle.recentKey, recent);
    ref.invalidateSelf();
  }

  Future<void> setColor(int index) async {
    await ref
        .read(sharedPreferencesProvider)
        .setInt(ProfileStyle.colorKey, index);
    ref.invalidateSelf();
  }

  Future<void> setFrame(AvatarFrame frame) async {
    await ref
        .read(sharedPreferencesProvider)
        .setString(ProfileStyle.frameKey, frame.name);
    ref.invalidateSelf();
  }

  /// Rozeti vitrine ekler ya da çıkarır. Vitrin doluysa en eski çıkar.
  ///
  /// [earned]: şu an kazanılmış rozetler; ilk seçimde otomatik vitrin
  /// kullanıcının listesine dönüştürülürken gerekir.
  Future<void> toggleShowcase(String badgeId, Set<String> earned) async {
    final current = [for (final b in state.showcaseBadges(earned)) b.id];
    final next = current.contains(badgeId)
        ? (current..remove(badgeId))
        : [...current, badgeId];
    while (next.length > showcaseSize) {
      next.removeAt(0);
    }
    await ref
        .read(sharedPreferencesProvider)
        .setStringList(ProfileStyle.showcaseKey, next);
    ref.invalidateSelf();
  }
}

final profileStyleProvider =
    NotifierProvider<ProfileStyleNotifier, ProfileStyle>(
      ProfileStyleNotifier.new,
    );
