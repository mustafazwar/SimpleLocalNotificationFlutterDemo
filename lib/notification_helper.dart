import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationHelper {
  static final notification = FlutterLocalNotificationsPlugin();
  static final andriodSetting = AndroidInitializationSettings(
    '@mipmap/ic_launcher',
  );

  static void initialize() async {
    await notification
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();

    await notification.initialize(
      settings: InitializationSettings(android: andriodSetting),
    );
  }

  static void show() async {
    final myNotificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        "channel_Id",
        "channelName",
        importance: Importance.max,
        priority: Priority.high,
      ),
    );
    await notification.show(
      id: 100,
      title: "This is Notification Title",
      body: "This is Notification Body",
      notificationDetails: myNotificationDetails,
    );
  }
}
