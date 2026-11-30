import 'dart:math';

import 'package:flutter/material.dart';

import 'motion.dart';

/// Cevap verilince ekranın üst kısmında kısa süre beliren tepki emojisi.
///
/// Sesten bağımsızdır: ses kapalı olsa da görünür. "Animasyonları azalt"
/// açıksa hiç gösterilmez.
abstract final class EmojiReactions {
  static const correctEmojis = ['🎉', '✨', '💪', '🔥', '👏', '🙌'];
  static const wrongEmojis = ['🤔', '💡', '🙈', '😅'];

  static final _random = Random();

  /// Gösterilecek emoji ve her gösterimde artan sayaç.
  static final current = ValueNotifier<(String, int)?>(null);

  static void answer({required bool correct}) {
    final list = correct ? correctEmojis : wrongEmojis;
    show(list[_random.nextInt(list.length)]);
  }

  static void show(String emoji) {
    if (Motion.reduced) return;
    current.value = (emoji, (current.value?.$2 ?? 0) + 1);
  }
}

/// Uygulamanın en üstünde durur ve [EmojiReactions] tepkilerini çizer.
class EmojiReactionHost extends StatelessWidget {
  const EmojiReactionHost({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        ValueListenableBuilder(
          valueListenable: EmojiReactions.current,
          builder: (context, value, _) {
            if (value == null) return const SizedBox.shrink();
            return Positioned(
              left: 0,
              right: 0,
              top: MediaQuery.paddingOf(context).top + 72,
              child: IgnorePointer(
                child: ExcludeSemantics(
                  child: _Pop(key: ValueKey(value.$2), emoji: value.$1),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _Pop extends StatefulWidget {
  const _Pop({super.key, required this.emoji});

  final String emoji;

  @override
  State<_Pop> createState() => _PopState();
}

class _PopState extends State<_Pop> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 950),
  )..forward();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) {
        final t = _c.value;
        final scale = Curves.elasticOut.transform((t / 0.45).clamp(0, 1));
        final opacity = t < 0.7 ? 1.0 : 1 - (t - 0.7) / 0.3;
        return Transform.translate(
          offset: Offset(0, -40 * t),
          child: Opacity(
            opacity: opacity.clamp(0, 1),
            child: Transform.scale(scale: 0.3 + 0.7 * scale, child: child),
          ),
        );
      },
      child: Center(
        child: Text(
          widget.emoji,
          textScaler: TextScaler.noScaling,
          style: const TextStyle(fontSize: 56),
        ),
      ),
    );
  }
}

/// Kutlamalarda alttan yükselip sallanarak kaybolan emojiler.
class EmojiRain extends StatefulWidget {
  const EmojiRain({super.key, required this.emojis, this.count = 14});

  final List<String> emojis;
  final int count;

  @override
  State<EmojiRain> createState() => _EmojiRainState();
}

class _EmojiRainState extends State<EmojiRain>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2800),
    value: Motion.reduced ? 1 : 0,
  )..forward();

  late final List<(String, double, double, double, double)> _drops = () {
    final r = Random(11);
    return [
      for (var i = 0; i < widget.count; i++)
        (
          widget.emojis[i % widget.emojis.length],
          r.nextDouble(), // x
          r.nextDouble() * 0.35, // gecikme
          22 + r.nextDouble() * 18, // boyut
          r.nextDouble() * pi * 2, // salınım evresi
        ),
    ];
  }();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ExcludeSemantics(
        child: LayoutBuilder(
          builder: (context, box) => AnimatedBuilder(
            animation: _c,
            builder: (context, _) {
              if (_c.value == 1) return const SizedBox.shrink();
              return Stack(
                children: [
                  for (final (emoji, x, delay, size, phase) in _drops)
                    if (_c.value > delay)
                      () {
                        final t = ((_c.value - delay) / (1 - delay)).clamp(
                          0.0,
                          1.0,
                        );
                        return Positioned(
                          left:
                              x * (box.maxWidth - size) +
                              sin(phase + t * 6) * 14,
                          top: box.maxHeight * (1.05 - t * 1.1),
                          child: Opacity(
                            opacity: t < 0.8 ? 1 : (1 - (t - 0.8) / 0.2),
                            child: Text(
                              emoji,
                              textScaler: TextScaler.noScaling,
                              style: TextStyle(fontSize: size),
                            ),
                          ),
                        );
                      }(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
