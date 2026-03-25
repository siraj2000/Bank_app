import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const initSettings = InitializationSettings(android: androidSettings);

    await _plugin.initialize(initSettings);

    if (!kIsWeb) {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      await android?.requestNotificationsPermission();
    }

    _initialized = true;
  }

  Future<void> _show({
    required int id,
    required String title,
    required String body,
    required String channelId,
    required String channelName,
  }) async {
    if (!_initialized) return;

    final androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      importance: Importance.high,
      priority: Priority.high,
    );

    final details = NotificationDetails(android: androidDetails);
    await _plugin.show(id, title, body, details);
  }

  Future<void> showCardCreated(String cardLast4) async {
    await _show(
      id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title: 'Card Created',
      body: 'Your virtual card •••• $cardLast4 is ready.',
      channelId: 'cards',
      channelName: 'Cards',
    );
  }

  Future<void> showTransferComplete(String receiver, double amount) async {
    await _show(
      id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title: 'Transfer Complete',
      body: 'Sent $amount to $receiver.',
      channelId: 'transfers',
      channelName: 'Transfers',
    );
  }

  Future<void> showCardFrozen(String cardLast4, {required bool frozen}) async {
    await _show(
      id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title: frozen ? 'Card Frozen' : 'Card Unfrozen',
      body: 'Card •••• $cardLast4 is now ${frozen ? 'frozen' : 'active'}.',
      channelId: 'cards',
      channelName: 'Cards',
    );
  }
}
