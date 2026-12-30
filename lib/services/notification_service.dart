import 'package:material_ui/material_ui.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  static final navigatorKey = GlobalKey<NavigatorState>();

  static final messengerKey = GlobalKey<ScaffoldMessengerState>();

  static Future<void> initialize() async {
    final messaging = FirebaseMessaging.instance;

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      openRandomRecipe();
    });

    FirebaseMessaging.onMessage.listen((message) {
      final notification = message.notification;

      if (notification != null) {
        messengerKey.currentState?.showSnackBar(
          SnackBar(
            content: Text(
              notification.body ??
                  'Discover your recipe of the day!',
            ),
            action: SnackBarAction(
              label: 'View Recipe',
              onPressed: openRandomRecipe,
            ),
            duration: const Duration(seconds: 8),
          ),
        );
      }
    });

    final initialMessage = await messaging.getInitialMessage();

    if (initialMessage != null) {
      openRandomRecipe();
    }

    final settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus ==
        AuthorizationStatus.authorized) {
      debugPrint('Notification permission granted');

      try {
        await messaging.subscribeToTopic('daily_recipes');

        debugPrint('Subscribed to daily_recipes');
      } catch (error) {
        debugPrint('FCM registration error: $error');
      }
    } else {
      debugPrint('Notification permission denied');
    }
  }

  static void openRandomRecipe() {
    navigatorKey.currentState?.pushNamed('/recipe');
  }
}