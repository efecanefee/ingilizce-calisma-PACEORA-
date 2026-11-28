import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'providers.dart';

/// Kullanıcının çalışma arkadaşı: Pace ya da kız versiyonu Paci.
///
/// Yalnızca görünüm ve hitap değişir: maskot çizimleri, logo rozeti,
/// varsayılan vurgu rengi ve metinlerdeki ad. İlerleme, XP ve formalar
/// ikisinde ortaktır.
enum Companion {
  pace('Pace'),
  paci('Paci');

  const Companion(this.displayName);

  /// Metinlerde geçen adı.
  final String displayName;

  /// Maskot görsellerinin dosya öneki (assets/mascot/pace_run.png ...).
  String get filePrefix => name;

  /// Çıkartma pozlarının klasörü.
  String get poseDir => this == pace ? 'assets/pace' : 'assets/paci';

  /// Logo rozeti.
  String get badge => 'assets/mascot/${name}_badge.png';

  static Companion fromName(String? name) =>
      values.firstWhere((c) => c.name == name, orElse: () => Companion.pace);

  /// Metindeki "Pace" adını bu arkadaşın adıyla değiştirir; Türkçe ekleri
  /// de uydurur: Pace'in → Paci'nin, Pace'e → Paci'ye, Pace'i → Paci'yi,
  /// Pace'le → Paci'yle. "Paceora" dokunulmaz.
  ///
  /// Pace ünsüz sesle ("Peys"), Paci ünlüyle bitiyor; ikisinin de son ünlüsü
  /// ince olduğu için ünlü uyumu aynı kalır, yalnızca kaynaştırma harfi
  /// eklenir.
  String say(String text) {
    if (this == pace) return text;
    return text.replaceAllMapped(_pattern, (m) {
      final apostrophe = m[1];
      final suffix = m[2];
      if (apostrophe == null || suffix == null) return displayName;
      return '$displayName$apostrophe${_buffered(suffix)}';
    });
  }

  static final _pattern = RegExp(r"Pace(?!ora)(?:(['’])(\p{L}+))?", unicode: true);

  static String _buffered(String suffix) {
    // İlk harf ünlüyse kaynaştırma: tamlayan -in → -nin, diğerleri -y-.
    const vowels = 'aeıioöuü';
    if (suffix.isEmpty || !vowels.contains(suffix[0])) {
      // Pace'le → Paci'yle; Pace'den, Pace'de aynı kalır.
      return suffix.startsWith('l') ? 'y$suffix' : suffix;
    }
    if (suffix.startsWith('in') || suffix.startsWith('ın')) return 'n$suffix';
    return 'y$suffix';
  }
}

/// Seçili arkadaş; SharedPreferences'ta durur (cihaz tercihi, sıfırlamada
/// silinmez).
class CompanionNotifier extends Notifier<Companion> {
  static const key = 'companion';

  @override
  Companion build() => Companion.fromName(
    ref.watch(sharedPreferencesProvider).getString(key),
  );

  Future<void> choose(Companion companion) async {
    await ref.read(sharedPreferencesProvider).setString(key, companion.name);
    state = companion;
  }
}

final companionProvider = NotifierProvider<CompanionNotifier, Companion>(
  CompanionNotifier.new,
);
