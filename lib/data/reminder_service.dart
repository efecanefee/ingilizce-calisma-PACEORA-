import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../app/app_emoji.dart';
import 'companion.dart';

/// Hatırlatma bildiriminin metni.
class ReminderContent {
  const ReminderContent({required this.title, required this.body});

  static const fallback = ReminderContent(
    title: 'İngilizce zamanı 🔥',
    body: 'Bugünkü dersin hazır. Birkaç dakikada serini koru!',
  );

  final String title;
  final String body;

  /// Metinlerdeki "Pace" adını seçili arkadaşa çevirir.
  ReminderContent sayFor(Companion companion) => ReminderContent(
    title: companion.say(title),
    body: companion.say(body),
  );
}

/// Seriye göre kişisel hatırlatma metni.
ReminderContent reminderContentFor({required int streak, required int next}) {
  if (streak <= 0) {
    return const ReminderContent(
      title: 'İngilizce zamanı 🔥',
      body: 'Yeni bir seri başlatmak için birkaç dakika yeter. Pace hazır!',
    );
  }
  if (next - streak == 1) {
    return ReminderContent(
      title: 'Bir gün kaldı: $next günlük seri! ${Emojis.goal}',
      body: 'Bugünkü dersi yaparsan $next günlük hedefe ulaşıyorsun.',
    );
  }
  return ReminderContent(
    title: 'Serin $streak gün 🔥',
    body: 'Bugünkü dersin hazır. Seriyi koparma, birkaç dakika yeter!',
  );
}

/// Günlük çalışma hatırlatması.
///
/// Arayüz olarak ayrıldı: widget testlerinde ve web'de bildirim eklentisinin
/// yerel tarafı yok, orada [NoopReminderService] kullanılır.
abstract class ReminderService {
  /// Bildirim izni ister; verildiyse true.
  Future<bool> requestPermission();

  /// Her gün [time]'da tekrarlayan hatırlatmayı kurar (öncekini değiştirir).
  ///
  /// [skipToday] true ise (bugün zaten çalışıldıysa) ilk bildirim yarın
  /// gelir; sonra her gün tekrarlar.
  Future<void> scheduleDaily(
    TimeOfDay time, {
    ReminderContent content = ReminderContent.fallback,
    bool skipToday = false,
  });

  Future<void> cancel();

  /// Her hafta [weekday] (1 = pazartesi) günü [time]'da tekrarlayan bildirim.
  Future<void> scheduleWeekly({
    required int id,
    required int weekday,
    required TimeOfDay time,
    required ReminderContent content,
  });

  /// [at] anında bir kez gelen bildirim.
  Future<void> scheduleAt({
    required int id,
    required DateTime at,
    required ReminderContent content,
  });

  /// [id]'li bildirimi iptal eder.
  Future<void> cancelId(int id);
}

/// Günlük hatırlatma dışındaki bildirimlerin kimlikleri.
abstract final class NotificationIds {
  static const weeklyReport = 7002;
  static const wordOfDay = 7003;
}

class NoopReminderService implements ReminderService {
  const NoopReminderService();

  @override
  Future<bool> requestPermission() async => true;

  @override
  Future<void> scheduleDaily(
    TimeOfDay time, {
    ReminderContent content = ReminderContent.fallback,
    bool skipToday = false,
  }) async {}

  @override
  Future<void> cancel() async {}

  @override
  Future<void> scheduleWeekly({
    required int id,
    required int weekday,
    required TimeOfDay time,
    required ReminderContent content,
  }) async {}

  @override
  Future<void> scheduleAt({
    required int id,
    required DateTime at,
    required ReminderContent content,
  }) async {}

  @override
  Future<void> cancelId(int id) async {}
}

/// `flutter_local_notifications` ile yerel, sunucusuz hatırlatma.
///
/// Bildirim yerel saat diliminde zamanlanır; yaz saati değişse de aynı
/// duvar saatinde gelir. Android'de "inexact" modda kurulur: sistem pili
/// korumak için bildirimi birkaç dakika kaydırabilir. Kesin alarm izni
/// (SCHEDULE_EXACT_ALARM) Google Play politikası gereği istenmez; o izin
/// yalnızca alarm ve takvim uygulamalarına veriliyor.
class LocalReminderService implements ReminderService {
  LocalReminderService._(this._plugin);

  static const _notificationId = 7001;

  /// Android kanalın sesini ilk kurulumdan sonra değiştirmez; ses
  /// yenilenince kanalın kimliği de yenilenir, eskisi silinir.
  static const _channelId = 'daily_reminder_2';
  static const _extrasChannelId = 'extras_2';
  static const _oldChannels = ['daily_reminder', 'extras_sound', 'extras'];

  /// Pace'in bildirim sesi (res/raw ve iOS paketi: paceora_bildirim.wav).
  static const _sound = RawResourceAndroidNotificationSound('paceora_bildirim');
  static const _darwin = DarwinNotificationDetails(
    sound: 'paceora_bildirim.wav',
  );

  /// Tek renkli bildirim simgesi (res/drawable/ic_stat_paceora.xml).
  static const _smallIcon = 'ic_stat_paceora';

  final FlutterLocalNotificationsPlugin _plugin;

  /// Eklentiyi ve saat dilimi verisini hazırlar.
  ///
  /// Desteklenmeyen platformda ya da hata olursa sessizce [NoopReminderService]
  /// döner; hatırlatma çalışmasa da uygulama açılmalı.
  static Future<ReminderService> create() async {
    if (kIsWeb ||
        !(defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS)) {
      return const NoopReminderService();
    }
    try {
      tzdata.initializeTimeZones();
      final local = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(local.identifier));

      final plugin = FlutterLocalNotificationsPlugin();
      await plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings(_smallIcon),
          // İzin, kullanıcı hatırlatmayı açtığında istenir; açılışta değil.
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          ),
        ),
      );
      final android = plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      for (final id in _oldChannels) {
        await android?.deleteNotificationChannel(channelId: id);
      }
      return LocalReminderService._(plugin);
    } catch (e) {
      debugPrint('Hatırlatma servisi başlatılamadı: $e');
      return const NoopReminderService();
    }
  }

  @override
  Future<bool> requestPermission() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android != null) {
      return await android.requestNotificationsPermission() ?? false;
    }
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (ios != null) {
      return await ios.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          ) ??
          false;
    }
    return false;
  }

  @override
  Future<void> scheduleDaily(
    TimeOfDay time, {
    ReminderContent content = ReminderContent.fallback,
    bool skipToday = false,
  }) async {
    await cancel();

    await _plugin.zonedSchedule(
      id: _notificationId,
      title: content.title,
      body: content.body,
      scheduledDate: nextInstanceOf(
        time,
        tz.TZDateTime.now(tz.local),
        skipToday: skipToday,
      ),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          'Günlük hatırlatma',
          channelDescription: 'Her gün seçtiğin saatte çalışma hatırlatması',
          importance: Importance.high,
          priority: Priority.high,
          icon: _smallIcon,
          color: Color(0xFF5A7414),
          sound: _sound,
        ),
        iOS: _darwin,
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      // Yalnızca saat/dakika eşleşir: her gün tekrarlar.
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  @override
  Future<void> cancel() => _plugin.cancel(id: _notificationId);

  static const _extraDetails = NotificationDetails(
    android: AndroidNotificationDetails(
      _extrasChannelId,
      'Haftalık rapor ve günün kelimesi',
      channelDescription: 'Pazar raporu ve sabah kelime bildirimi',
      importance: Importance.high,
      priority: Priority.high,
      icon: _smallIcon,
      color: Color(0xFF5A7414),
      sound: _sound,
    ),
    iOS: _darwin,
  );

  @override
  Future<void> scheduleWeekly({
    required int id,
    required int weekday,
    required TimeOfDay time,
    required ReminderContent content,
  }) async {
    await _plugin.cancel(id: id);
    final now = tz.TZDateTime.now(tz.local);
    var at = nextInstanceOf(time, now);
    while (at.weekday != weekday) {
      at = tz.TZDateTime(
        at.location,
        at.year,
        at.month,
        at.day + 1,
        time.hour,
        time.minute,
      );
    }
    await _plugin.zonedSchedule(
      id: id,
      title: content.title,
      body: content.body,
      scheduledDate: at,
      notificationDetails: _extraDetails,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
    );
  }

  @override
  Future<void> scheduleAt({
    required int id,
    required DateTime at,
    required ReminderContent content,
  }) async {
    await _plugin.cancel(id: id);
    await _plugin.zonedSchedule(
      id: id,
      title: content.title,
      body: content.body,
      scheduledDate: tz.TZDateTime.from(at, tz.local),
      notificationDetails: _extraDetails,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  @override
  Future<void> cancelId(int id) => _plugin.cancel(id: id);
}

/// [now]'dan sonraki ilk [time] anı — bugün geçtiyse ya da [skipToday]
/// ise yarın.
tz.TZDateTime nextInstanceOf(
  TimeOfDay time,
  tz.TZDateTime now, {
  bool skipToday = false,
}) {
  var scheduled = tz.TZDateTime(
    now.location,
    now.year,
    now.month,
    now.day,
    time.hour,
    time.minute,
  );
  if (skipToday || !scheduled.isAfter(now)) {
    scheduled = tz.TZDateTime(
      now.location,
      now.year,
      now.month,
      now.day + 1,
      time.hour,
      time.minute,
    );
  }
  return scheduled;
}
