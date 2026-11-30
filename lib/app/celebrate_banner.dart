import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../data/companion.dart';
import 'celebration.dart';
import 'companion_scope.dart';
import 'mascot.dart';
import 'motion.dart';
import 'sounds.dart';
import 'theme.dart';

/// Başarı anlarında (gün tamamlandı, seviye atlandı) Paceora afişiyle
/// kutlama.
///
/// Uygulamanın kutlama kuyruğuna ([CelebrationHost]) girer: aynı anda
/// kazanılan rozet ya da seviye kutlamalarıyla üst üste binmez, sırayla ve
/// konfetiyle gösterilir. Hangi ekrana geçilirse geçilsin görünür.
void celebrateWithBanner(
  BuildContext context, {
  required String title,
  required String message,
  SoundEffect sound = SoundEffect.finished,
}) {
  final paci = CompanionScope.of(context) == Companion.paci;
  CelebrationHost.show(
    context,
    Celebration(
      title: title,
      subtitle: message,
      icon: Icons.bolt_rounded,
      color: paci ? PaciBanner.pink : const Color(0xFFC6F432),
      art: const CelebrateBannerArt(),
      sound: sound,
    ),
  );
}

/// Afiş: Pace'in hareketli GIF'i (Paci'de uygulama içinde çizilen
/// afiş), hafifçe büyüyerek gelir.
class CelebrateBannerArt extends StatelessWidget {
  const CelebrateBannerArt({super.key});

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    final companion = CompanionScope.of(context);
    Widget banner = ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: companion == Companion.paci
            ? PaciBanner(still: still)
            : Image.asset(
                still ? paceCelebrateBanner : paceCelebrateGif,
                fit: BoxFit.cover,
                semanticLabel: 'Paceora: şimşekler arasında Pace',
              ),
      ),
    );
    if (!still) {
      banner = banner
          .animate()
          .scale(
            begin: const Offset(0.7, 0.7),
            duration: Motion.slow,
            curve: Curves.easeOutBack,
          )
          .fadeIn(duration: Motion.fast);
    }
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 320),
      child: banner,
    );
  }
}

/// Paci'nin kutlama afişi: koyu zeminde pembe şimşekler, neon PACEORA
/// yazısı ve zıplayan Paci. Pace'in GIF'inin karşılığı; gerçek animasyon
/// gelene kadar uygulama içinde çizilir.
class PaciBanner extends StatefulWidget {
  const PaciBanner({super.key, required this.still});

  static const pink = Color(0xFFFF4FA3);

  /// "Animasyonları azalt": hareketsiz tek kare.
  final bool still;

  @override
  State<PaciBanner> createState() => _PaciBannerState();
}

class _PaciBannerState extends State<PaciBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flash;

  @override
  void initState() {
    super.initState();
    _flash = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );
    if (!widget.still) _flash.repeat();
  }

  @override
  void dispose() {
    _flash.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const pink = PaciBanner.pink;
    Widget title = Text(
      'PACEORA',
      style: TextStyle(
        fontFamily: AppFonts.inter,
        fontSize: 34,
        fontWeight: FontWeight.w900,
        fontStyle: FontStyle.italic,
        letterSpacing: 1,
        color: const Color(0xFFFFE3F1),
        shadows: [
          for (final r in const [4.0, 10.0, 22.0])
            Shadow(color: pink.withValues(alpha: 0.9), blurRadius: r),
        ],
      ),
    );
    Widget paci = const CompanionScope(
      companion: Companion.paci,
      child: PaceMascot(mood: PaceMood.cheer, size: 150, animate: false),
    );
    if (!widget.still) {
      title = title
          .animate()
          .fadeIn(duration: 500.ms)
          .scaleXY(begin: 1.3, end: 1, curve: Curves.easeOutBack);
      paci = paci
          .animate()
          .slideX(begin: -0.6, end: 0, duration: 600.ms, curve: Curves.easeOutBack)
          .then()
          .animate(onPlay: Motion.loop(reverse: true))
          .moveY(begin: 0, end: -8, duration: 500.ms, curve: Curves.easeInOut);
    }
    return Semantics(
      label: 'Paceora: şimşekler arasında Paci',
      image: true,
      excludeSemantics: true,
      child: AnimatedBuilder(
        animation: _flash,
        builder: (context, child) => CustomPaint(
          painter: _BoltsPainter(t: widget.still ? 0.3 : _flash.value),
          child: child,
        ),
        child: Stack(
          children: [
            Align(alignment: const Alignment(0.35, -0.72), child: title),
            Align(alignment: const Alignment(-0.62, 1.15), child: paci),
          ],
        ),
      ),
    );
  }
}

/// Koyu zemin, pembe parıltı ve aralıklarla çakan şimşekler.
class _BoltsPainter extends CustomPainter {
  _BoltsPainter({required this.t});

  final double t;

  static const _bolts = [
    [Offset(0.62, 0.0), Offset(0.58, 0.22), Offset(0.66, 0.3), Offset(0.6, 0.55)],
    [Offset(0.98, 0.1), Offset(0.84, 0.32), Offset(0.9, 0.4), Offset(0.76, 0.7)],
    [Offset(0.3, 0.0), Offset(0.36, 0.18), Offset(0.28, 0.26), Offset(0.34, 0.42)],
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(rect, Paint()..color = const Color(0xFF120D14));
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(0.3, -0.2),
          radius: 0.9,
          colors: [
            PaciBanner.pink.withValues(alpha: 0.32),
            PaciBanner.pink.withValues(alpha: 0),
          ],
        ).createShader(rect),
    );
    for (var i = 0; i < _bolts.length; i++) {
      // Her şimşek kendi anında kısa bir süre parlar.
      final phase = (t + i / _bolts.length) % 1;
      final glow = phase < 0.12 ? 1 - phase / 0.12 : 0.18;
      final path = Path();
      final pts = _bolts[i];
      path.moveTo(pts[0].dx * size.width, pts[0].dy * size.height);
      for (final p in pts.skip(1)) {
        path.lineTo(p.dx * size.width, p.dy * size.height);
      }
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 7
          ..color = PaciBanner.pink.withValues(alpha: 0.35 * glow)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = const Color(0xFFFFD6EA).withValues(alpha: glow),
      );
    }
    // Uçuşan kıvılcımlar.
    final spark = Paint()..color = PaciBanner.pink.withValues(alpha: 0.8);
    for (var i = 0; i < 14; i++) {
      final x = ((i * 0.137 + t * 0.15) % 1) * size.width;
      final y = ((i * 0.291 + t * 0.4 * (i.isEven ? 1 : -1)) % 1) * size.height;
      canvas.drawCircle(Offset(x, y), i % 3 == 0 ? 2.2 : 1.3, spark);
    }
  }

  @override
  bool shouldRepaint(_BoltsPainter old) => old.t != t;
}
