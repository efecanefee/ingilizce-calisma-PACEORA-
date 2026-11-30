import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'providers.dart';

/// Kullanıcının çalışma arkadaşı: Pace ya da kız arkadaşı Pia.
///
/// Kayıtlardaki kimliği `paci` kalır (ilk adı buydu): seçimini yapmış
/// kullanıcıların tercihi kaybolmasın. Ekranda görünen ad [displayName].
///
/// Yalnızca görünüm ve hitap değişir: maskot çizimleri, logo rozeti,
/// varsayılan vurgu rengi ve metinlerdeki ad. İlerleme, XP ve formalar
/// ikisinde ortaktır.
enum Companion {
  pace('Pace'),
  paci('Pia');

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
  /// de uydurur: Pace'in → Pia'nın, Pace'e → Pia'ya, Pace'i → Pia'yı,
  /// Pace'le → Pia'yla, Pace'te → Pia'da. "Paceora" dokunulmaz.
  ///
  /// Pace ünsüzle ("Peys") ve ince ünlüyle okunur; Pia ünlüyle ve kalın
  /// ünlüyle biter. Bu yüzden kaynaştırma harfi eklenir, ekin ünlüleri
  /// kalınlaşır, sert ünsüz (t) yumuşar.
  String say(String text) {
    if (this == pace) return text;
    return text.replaceAllMapped(_pattern, (m) {
      final apostrophe = m[1];
      final suffix = m[2];
      if (apostrophe == null || suffix == null) return displayName;
      return '$displayName$apostrophe${_harmonized(_buffered(suffix))}';
    });
  }

  static final _pattern = RegExp(
    r"Pace(?!ora)(?:(['’])(\p{L}+))?",
    unicode: true,
  );

  /// Ekin ünlülerini adın son ünlüsüne (kalın "a") uydurur: e → a, i → ı,
  /// ü → u. Ünlüyle biten addan sonra t yumuşar: Pace'te → Pia'da.
  String _harmonized(String suffix) {
    final last = displayName
        .toLowerCase()
        .split('')
        .lastWhere('aeıioöuü'.contains, orElse: () => 'e');
    if (!'aıou'.contains(last)) return suffix;
    const back = {'e': 'a', 'i': 'ı', 'ü': 'u', 'ö': 'o'};
    final out = [for (final ch in suffix.split('')) back[ch] ?? ch].join();
    return out.startsWith('t') ? 'd${out.substring(1)}' : out;
  }

  static String _buffered(String suffix) {
    // İlk harf ünlüyse kaynaştırma: tamlayan -in → -nin, diğerleri -y-.
    const vowels = 'aeıioöuü';
    if (suffix.isEmpty || !vowels.contains(suffix[0])) {
      // Pace'le → Pia'yla; Pace'den, Pace'de yalnızca uyumlanır.
      // Yalnızca ile eki (-le) kaynaşır; Pace'li → Pia'lı.
      final withIle = suffix.startsWith('le') || suffix.startsWith('la');
      return withIle ? 'y$suffix' : suffix;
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
  Companion build() =>
      Companion.fromName(ref.watch(sharedPreferencesProvider).getString(key));

  Future<void> choose(Companion companion) async {
    await ref.read(sharedPreferencesProvider).setString(key, companion.name);
    state = companion;
  }
}

final companionProvider = NotifierProvider<CompanionNotifier, Companion>(
  CompanionNotifier.new,
);
