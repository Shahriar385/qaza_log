import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin _notificationsPlugin = FlutterLocalNotificationsPlugin();


  Future<void> initialize() async {

    const AndroidInitializationSettings settings = AndroidInitializationSettings("@drawable/qaza_log_logo_bg_removed");

    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initializationSettings = InitializationSettings(
      android: settings,
      iOS: iosSettings
    );
    
    await _notificationsPlugin.initialize(settings: initializationSettings);
  }


  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    required String payload,
  })async{
    const AndroidNotificationDetails androidPlatformChannelSpecifics = AndroidNotificationDetails(
      'default_channel',
      'Default Channel',
      channelDescription: "This is the default channel",
      importance: Importance.max,
      priority: Priority.high,
      showWhen: true
    );

    const DarwinNotificationDetails iosPlatformChannelSpecifics = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iosPlatformChannelSpecifics
    );

    await _notificationsPlugin.show(id: id, title: title, body: body, notificationDetails: platformChannelSpecifics, payload: payload);

  }



  Future<void> cancelNotification(int id) async {
    await _notificationsPlugin.cancel(id: id);
  }

  Future<void> cancelAllNotification(int id) async {
    await _notificationsPlugin.cancelAll();
  }


}