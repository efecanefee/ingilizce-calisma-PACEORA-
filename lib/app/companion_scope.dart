import 'package:flutter/widgets.dart';

import '../data/companion.dart';

/// Seçili arkadaşı (Pace/Paci) ağaç boyunca taşır. Maskot ve logo
/// bileşenleri buradan okur; üstünde yoksa Pace varsayılır (testler ve
/// önizlemeler ek kurulum gerektirmesin).
class CompanionScope extends InheritedWidget {
  const CompanionScope({
    super.key,
    required this.companion,
    required super.child,
  });

  final Companion companion;

  static Companion of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<CompanionScope>()?.companion ??
      Companion.pace;

  @override
  bool updateShouldNotify(CompanionScope oldWidget) =>
      oldWidget.companion != companion;
}

/// Metindeki "Pace" adını seçili arkadaşa göre çevirir.
extension CompanionText on BuildContext {
  String say(String text) => CompanionScope.of(this).say(text);
}
