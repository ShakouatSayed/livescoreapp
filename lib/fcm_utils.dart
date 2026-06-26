import 'package:firebase_messaging/firebase_messaging.dart';

class FcmUtils {
  static Future<void> initialize() async {
    await FirebaseMessaging.instance.requestPermission(
      sound: true,
      criticalAlert: true,
      announcement: true,
      alert: true,
    );

    // Handle notification

    // foreground -app is visible and running
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print(message.notification?.title);
      print(message.notification?.body);
      print(message.data);

      if (message.data['route'] != null) {
        // navigate to the specific route
      }
    });

    // background -app is running, butot visible n

    // terminated -dead
    FirebaseMessaging.onBackgroundMessage(_handleBackgroundNotification);
  }

  // get firebase token
  // send to backend when login (us)
  static Future<String?> getFormToken() async {
    return FirebaseMessaging.instance.getToken();
  }

  static void onRefresh() {
    FirebaseMessaging.instance.onTokenRefresh.listen((String? newToken) {
      // todo: send to backend api
    });
  }
}

Future<void> _handleBackgroundNotification(RemoteMessage message) async {
  // do whatever want
}
