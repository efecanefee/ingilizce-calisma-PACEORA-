import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paceora/app/companion_card.dart';
import 'package:paceora/app/companion_scope.dart';
import 'package:paceora/app/constants.dart';
import 'package:paceora/app/mascot.dart';
import 'package:paceora/app/splash.dart';
import 'package:paceora/app/theme.dart';
import 'package:paceora/data/companion.dart';
import 'package:paceora/data/database.dart';
import 'package:paceora/data/providers.dart';
import 'package:paceora/data/reminder_service.dart';
import 'package:paceora/data/settings_providers.dart';
import 'package:paceora/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _advance(WidgetTester tester) async {
  for (var i = 0; i < 15; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<ProviderContainer> _container(Map<String, Object> values) async {
  SharedPreferences.setMockInitialValues(values);
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  group('arkadaş seçimi', () {
    test('kayıt yoksa Pace, seçim kaydedilir', () async {
      final c = await _container({});
      expect(c.read(companionProvider), Companion.pace);
      await c.read(companionProvider.notifier).choose(Companion.paci);
      expect(c.read(companionProvider), Companion.paci);
      final prefs = c.read(sharedPreferencesProvider);
      expect(prefs.getString(CompanionNotifier.key), 'paci');
    });

    test('renk seçilmediyse Paci gül, Pace lime vurgu alır', () async {
      final c = await _container({});
      expect(c.read(accentProvider), AppAccent.lime);
      await c.read(companionProvider.notifier).choose(Companion.paci);
      expect(c.read(accentProvider), AppAccent.rose);
    });

    test('kullanıcının seçtiği renk arkadaş değişince korunur', () async {
      final c = await _container({AppConstants.prefAccent: 'ocean'});
      await c.read(companionProvider.notifier).choose(Companion.paci);
      expect(c.read(accentProvider), AppAccent.ocean);
    });

    test('bildirim metinleri arkadaşın adını kullanır', () {
      const content = ReminderContent(
        title: 'Seri',
        body: "Pace hazır! Pace'in dolabı da.",
      );
      expect(
        content.sayFor(Companion.paci).body,
        "Paci hazır! Paci'nin dolabı da.",
      );
      expect(content.sayFor(Companion.pace).body, content.body);
    });

    test('Paci görselleri ayrı klasörden gelir', () {
      expect(
        PaceMood.cheer.assetFor(Companion.paci),
        'assets/mascot/paci_cheer.png',
      );
      expect(PacePose.wave.assetFor(Companion.paci), 'assets/paci/wave.png');
      expect(PaceMood.cheer.asset, 'assets/mascot/pace_cheer.png');
    });
  });

  testWidgets('isim yazınca arkadaş önceden işaretlenir, elle seçim korunur', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    late WidgetRef widgetRef;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          databaseProvider.overrideWithValue(db),
        ],
        child: Consumer(
          builder: (context, ref, _) {
            widgetRef = ref;
            return const PaceoraApp(onboardingDone: false);
          },
        ),
      ),
    );
    await _advance(tester);

    expect(find.byType(CompanionCard), findsNWidgets(2));
    await tester.enterText(find.byType(TextField), 'Zeynep');
    await tester.pump();
    expect(widgetRef.read(companionProvider), Companion.paci);
    expect(find.textContaining('Adına göre Paci seçildi'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Mehmet');
    await tester.pump();
    expect(widgetRef.read(companionProvider), Companion.pace);

    // Elle seçince isim değişse de seçim değişmez.
    final paciCard = find.widgetWithText(CompanionCard, 'Paci');
    await tester.ensureVisible(paciCard);
    await tester.tap(paciCard);
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'Ahmet');
    await tester.pump();
    expect(widgetRef.read(companionProvider), Companion.paci);
    await _advance(tester);
  });

  testWidgets('açılış ekranı sürerken klavye açılmaz, bitince açılır', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          databaseProvider.overrideWithValue(db),
        ],
        child: const PaceoraApp(onboardingDone: false, showSplash: true),
      ),
    );
    await _advance(tester);
    bool nameFocused() => tester
        .widget<EditableText>(find.byType(EditableText))
        .focusNode
        .hasFocus;
    expect(nameFocused(), isFalse);

    // Açılış süresi ve kapanış animasyonu biter.
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump();
    expect(SplashOverlay.showing.value, isFalse);
    expect(nameFocused(), isTrue);
    await _advance(tester);
  });

  testWidgets('CompanionScope metinleri ve maskotu Paci yapar', (tester) async {
    late String said;
    await tester.pumpWidget(
      MaterialApp(
        home: CompanionScope(
          companion: Companion.paci,
          child: Builder(
            builder: (context) {
              said = context.say("Pace'in dolabı");
              return const PaceMascot(size: 80, animate: false);
            },
          ),
        ),
      ),
    );
    expect(said, "Paci'nin dolabı");
    final image = tester.widget<Image>(find.byType(Image).first);
    expect((image.image as AssetImage).assetName, contains('paci_'));
  });
}
