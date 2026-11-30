import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/companion.dart';
import '../data/providers.dart';
import '../data/wardrobe.dart';
import 'companion_scope.dart';
import 'motion.dart';

/// Pace'in pozları. Her biri şeffaf zeminli ayrı bir görsel.
enum PaceMood {
  /// Koşarken başparmak kaldırıyor: varsayılan, "hadi başlayalım".
  run('pace_run', 'Pace koşuyor'),

  /// Elinde alevle zıplıyor: seri, ders bitişi, kutlama.
  cheer('pace_cheer', 'Pace kutlama yapıyor'),

  /// Kulaklık ve defterle çalışıyor: ders, seviye testi.
  study('pace_study', 'Pace ders çalışıyor'),

  /// Şaşırmış: seri tehlikede, hata, boş durumlar.
  surprised('pace_surprised', 'Pace şaşırmış');

  const PaceMood(this.file, this.label);

  final String file;

  /// Ekran okuyucunun söyleyeceği açıklama.
  final String label;

  String get asset => assetFor(Companion.pace);

  /// Formanın gri gövdesi (renklendirme maskesi).
  String get kitMask => kitMaskFor(Companion.pace);

  /// Formanın lime şeritleri (renklendirme maskesi).
  String get trimMask => trimMaskFor(Companion.pace);

  String _file(Companion c) => file.replaceFirst('pace', c.filePrefix);

  /// Seçili arkadaşın (Pace/Paci) bu pozdaki görseli.
  String assetFor(Companion c) => '${MascotAssets.dir}/${_file(c)}.png';

  String kitMaskFor(Companion c) => '${MascotAssets.dir}/${_file(c)}_kit.png';

  String trimMaskFor(Companion c) =>
      '${MascotAssets.dir}/${_file(c)}_trim.png';
}

abstract class MascotAssets {
  static const dir = 'assets/mascot';

  /// Lime halka içinde Pace: logo amblemi.
  static const badge = '$dir/pace_badge.png';

  /// Açılışta önbelleğe alınacak görseller; ilk gösterimde "pat" diye
  /// belirmesinler.
  static List<String> get all => allFor(Companion.pace);

  static List<String> allFor(Companion c) => [
    c.badge,
    for (final m in PaceMood.values) ...[
      m.assetFor(c),
      m.kitMaskFor(c),
      m.trimMaskFor(c),
    ],
  ];
}

/// Pace görsellerini uygulama açılırken önbelleğe alır. Çözünürlük
/// (1x/2x/3x) cihaza göre seçildiği için MediaQuery altında çalışmalı.
class MascotPrecache extends StatefulWidget {
  const MascotPrecache({super.key, required this.child});

  final Widget child;

  @override
  State<MascotPrecache> createState() => _MascotPrecacheState();
}

class _MascotPrecacheState extends State<MascotPrecache> {
  var _done = false;
  Companion? _for;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final companion = CompanionScope.of(context);
    if (_done && _for == companion) return;
    _done = true;
    _for = companion;
    for (final asset in MascotAssets.allFor(companion)) {
      precacheImage(AssetImage(asset), context).ignore();
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Paceora maskotu Pace (çita).
class PaceMascot extends StatelessWidget {
  const PaceMascot({
    super.key,
    this.mood = PaceMood.run,
    this.kit = PaceKit.classic,
    this.size = 120,
    this.animate = true,
    this.semanticLabel,
  });

  final PaceMood mood;

  /// Giydiği forma; [PaceKit.classic] görseli olduğu gibi gösterir.
  final PaceKit kit;

  /// Görselin yüksekliği; genişlik pozun oranına göre ayarlanır.
  final double size;

  /// Hafif nefes alma animasyonu. Sistemde "animasyonları azalt" açıksa
  /// her durumda kapalıdır.
  final bool animate;

  /// Boşsa pozun açıklaması kullanılır.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    Widget layer(String asset) => Image.asset(
      asset,
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
      excludeFromSemantics: true,
    );

    // Maskeler gri tonlu gölgelendirme taşır; modulate ile çarpılınca
    // çizimin ışık-gölgesi korunarak forma rengine boyanır.
    Widget tinted(String asset, Color color) => Positioned.fill(
      child: ColorFiltered(
        colorFilter: ColorFilter.mode(color, BlendMode.modulate),
        child: layer(asset),
      ),
    );

    final companion = CompanionScope.of(context);
    final body = kit.body;
    final trim = kit.trim;
    Widget mascot = body == null && trim == null
        ? layer(mood.assetFor(companion))
        : Stack(
            children: [
              layer(mood.assetFor(companion)),
              if (body != null) tinted(mood.kitMaskFor(companion), body),
              if (trim != null) tinted(mood.trimMaskFor(companion), trim),
            ],
          );

    if (animate && !MediaQuery.disableAnimationsOf(context)) {
      mascot = mascot
          .animate(onPlay: Motion.loop(reverse: true))
          .scaleXY(
            begin: 1,
            end: 1.03,
            duration: 1600.ms,
            curve: Curves.easeInOut,
            alignment: Alignment.bottomCenter,
          );
    }

    return Semantics(
      label: semanticLabel ?? companion.say(mood.label),
      image: true,
      child: mascot,
    );
  }
}

/// Kullanıcının giydirdiği formayla Pace.
class EquippedPace extends ConsumerWidget {
  const EquippedPace({
    super.key,
    this.mood = PaceMood.run,
    this.size = 120,
    this.animate = true,
  });

  final PaceMood mood;
  final double size;
  final bool animate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kit = ref.watch(wardrobeProvider).equipped;
    return PaceMascot(mood: mood, kit: kit, size: size, animate: animate);
  }
}

/// Pace'in çıkartma pozları (assets/pace). [PaceMood]'dan farkı: forma
/// renklendirme maskesi yok, her zaman klasik formayla görünür. Tanıtım,
/// ders arası, sonuç ve boş ekranlarda çeşitlilik için kullanılır.
enum PacePose {
  trophy('Pace kupayı kaldırıyor'),
  cool('Pace güneş gözlüğüyle başparmak kaldırıyor'),
  sleep('Pace uyuyor'),
  confused('Pace kafası karışmış'),
  strong('Pace kaslarını gösteriyor'),
  flip('Pace takla atıyor'),
  idea('Pace\'in aklına bir fikir geldi'),
  confident('Pace kollarını kavuşturmuş, kendinden emin'),
  facepalm('Pace elini alnına koymuş'),
  wink('Pace göz kırpıp gösteriyor'),
  meditate('Pace meditasyon yapıyor'),
  skate('Pace kaykayla hızlanıyor'),
  late('Pace saate bakıyor'),
  wave('Pace el sallıyor'),
  graduate('Pace mezuniyet kepiyle'),
  peek('Pace şimşeğin arkasından bakıyor'),
  dance('Pace dans ediyor'),
  selfie('Pace özçekim yapıyor'),
  salute('Pace selam veriyor'),
  tired('Pace yorulmuş');

  const PacePose(this.label);

  /// Ekran okuyucunun söyleyeceği açıklama.
  final String label;

  String get asset => assetFor(Companion.pace);

  /// Seçili arkadaşın (Pace/Paci) bu pozdaki görseli.
  String assetFor(Companion c) => '${c.poseDir}/$name.png';
}

/// Kutlama afişi: ders ya da gün bitince, başarı anlarında.
const paceCelebrateGif = 'assets/pace/celebrate.gif';

/// Aynı afişin durağan karesi ("Animasyonları azalt" açıkken).
const paceCelebrateBanner = 'assets/pace/celebrate_banner.webp';

/// Tek bir [PacePose] görseli; isteğe bağlı hafif nefes animasyonu.
class PaceSticker extends StatelessWidget {
  const PaceSticker(
    this.pose, {
    super.key,
    this.size = 120,
    this.animate = true,
  });

  final PacePose pose;

  /// Görselin yüksekliği.
  final double size;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final companion = CompanionScope.of(context);
    Widget image = Image.asset(
      pose.assetFor(companion),
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
      excludeFromSemantics: true,
      // Görsel yüklenirken düzen kaymasın.
      frameBuilder: (context, child, frame, sync) =>
          SizedBox(height: size, child: child),
    );
    if (animate && !MediaQuery.disableAnimationsOf(context)) {
      image = image
          .animate(onPlay: Motion.loop(reverse: true))
          .scaleXY(
            begin: 1,
            end: 1.03,
            duration: 1600.ms,
            curve: Curves.easeInOut,
            alignment: Alignment.bottomCenter,
          );
    }
    return Semantics(
      label: companion.say(pose.label),
      image: true,
      child: image,
    );
  }
}
