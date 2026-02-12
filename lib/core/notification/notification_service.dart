import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart'; // Updated import
import 'package:go_router/go_router.dart';

import '../constants/shared_preference_keys.dart';
import '../di/service_locator.dart';
import '../navigation/app_routers.dart';
import '../network/errors/dialog_service.dart';
import '../usecase/read_secure_data_usecase.dart';
import '../usecase/save_secure_data_usecase.dart';
import 'models/notification_model.dart';

/// A global ValueNotifier that holds the list of notifications.
/// UI components can listen to this notifier to reactively update when the
/// list of notifications changes (e.g., a new notification arrives or all are cleared).
final notificationNotifier = ValueNotifier<List<NotificationModel>>([]);

/// A helper function to handle the logic of saving a notification to secure storage.
/// This can be called from both the main isolate (via the service) and the
/// background isolate (directly from the background handler).
Future<void> _persistNotification(RemoteMessage message) async {
  final newNotification = NotificationModel(
    messageId: message.messageId,
    title: message.notification?.title,
    body: message.notification?.body,
    data: message.data,
    notificationType: message.data['type'] ?? '',
    defaultCityId: message.data['defaultCityId'],
    spinConfigId: message.data['spinConfigId'],
    coins: message.data['coins'],
    couponsCount: message.data['couponsCount'],
    receivedTime: DateTime.now(),
  );

  if(newNotification.title != null){
    // Use FlutterSecureStorage for persistence.
    const secureStorage = FlutterSecureStorage();
    const storageKey = SharedPreferenceKeys.notifications;

    // Read the existing list of notifications from secure storage.
    final notificationsJson = await secureStorage.read(key: storageKey);
    var currentNotifications = <NotificationModel>[];

    // If there's existing data, decode it from JSON into a list of models.
    if (notificationsJson != null && notificationsJson.isNotEmpty) {
      try {
        final List<dynamic> decodedList = jsonDecode(notificationsJson);
        currentNotifications =
            decodedList.map((item) => NotificationModel.fromJson(item)).toList();
      } catch (e) {
        if (kDebugMode) {
          print("Error decoding notifications from secure storage: $e");
        }
        // If decoding fails, start with a fresh list to avoid corruption.
        currentNotifications = [];
      }
    }

    // Add the new notification to the list.
    currentNotifications.add(newNotification);

    // Encode the updated list back to a JSON string and save it securely.
    await secureStorage.write(
      key: storageKey,
      value: jsonEncode(currentNotifications.map((e) => e.toJson()).toList()),
    );
  }
}


/// A top-level function required by Firebase Messaging to handle messages
/// that are received when the app is in the background or terminated.
///
/// It must not be an anonymous function and must be annotated with `@pragma('vm:entry-point')`.
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Initialize Firebase to ensure that plugins can be used in the background isolate.
  await Firebase.initializeApp();
  if (kDebugMode) {
    print("Handling a background message: ${message.messageId}");
  }
  // Persist the notification using the shared helper function with secure storage.
  await _persistNotification(message);
}

/// A service class to encapsulate all push notification logic.
/// This includes initializing Firebase Messaging, handling token management,
/// processing incoming messages, and persisting notifications to secure storage.
class NotificationService {
  // The main entry point for interacting with Firebase Cloud Messaging.
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  // A plugin for displaying local notifications, primarily used for showing
  // notifications when the app is in the foreground.
  final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  // An instance of FlutterSecureStorage for use throughout the service.
  final _secureStorage = const FlutterSecureStorage();

  // The key used to store the list of notifications in secure storage.
  final _storageKey = SharedPreferenceKeys.notifications;

  /// Initializes the notification service.
  /// This method should be called once when the application starts.
  Future<void> initialize() async {
    // Request notification permissions from the user.
    await _requestPermissions();

    // Configure platform-specific settings for local notifications.
    await _initializeLocalNotifications();

    // Retrieve the unique FCM token for this device and save it securely.
    final token = await getToken();
    await _secureStorage.write(key: SharedPreferenceKeys.fcmToken, value: token ?? "");
    if (kDebugMode) {
      print("FCM Token: $token");
    }
    // Set up the listeners for handling incoming messages.
    _setupMessageHandlers();

    // Load any previously saved notifications from secure storage into the notifier.
    await getNotifications();
  }

  /// Persists a notification from a RemoteMessage and updates the UI notifier.
  Future<void> addNotification(RemoteMessage message) async {
    // Use the shared helper to save the notification to secure storage.
    await _persistNotification(message);
    // Reload the list from storage to update the UI. This ensures the notifier
    // gets the complete, up-to-date list, including any that arrived
    // while the app was in the background.
    await getNotifications();
  }

  /// Retrieves the list of notifications from secure storage and updates the notifier.
  /// This is typically called on app startup to restore the notification state.
  Future<void> getNotifications() async {
    try{
      final notificationsJson = await _secureStorage.read(key: _storageKey);
      if (notificationsJson != null && notificationsJson.isNotEmpty) {
        try {
          final List<dynamic> decodedList = jsonDecode(notificationsJson);
          notificationNotifier.value = decodedList
              .map((item) => NotificationModel.fromJson(item))
              .toList();
        } catch (e) {
          if (kDebugMode) {
            print("Error decoding notifications from secure storage: $e");
          }
          notificationNotifier.value = [];
        }
      } else {
        // If no notifications are stored, ensure the notifier has an empty list.
        notificationNotifier.value = [];
      }
    }catch (e) {}
  }

  /// Deletes all notifications from secure storage and clears the notifier.
  Future<void> clearAllNotifications() async {
    await _secureStorage.delete(key: _storageKey);
    notificationNotifier.value = [];
    await _localNotificationsPlugin.cancelAll();
  }

  /// Sets up the stream listeners for different message events.
  void _setupMessageHandlers() {
    // Listener for messages that arrive when the app is in the foreground.
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      if (kDebugMode) {
        print('Got a message whilst in the foreground!');
      }
      if (message.notification != null) {
        if (kDebugMode) {
          print('Message also contained a notification: ${message.notification}');
        }
        final accessToken = await _secureStorage.read(key: SharedPreferenceKeys.accessTokenKey);
        if (accessToken != null) {
          // When in the foreground, we must trigger a local notification manually.
          _showLocalNotification(message);
          // Add the notification to our persistent list.
          addNotification(message);
        }

      }
    });

    // Listener for when a user taps on a notification, opening the app.
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      if (kDebugMode) {
        print('Message opened app: ${message.messageId}');
      }
      addNotification(message);
    });

    // Registers the background message handler.
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Checks if the app was launched from a terminated state by a notification.
    _checkForInitialMessage();
  }

  Future<void> _handleNotificationClick(RemoteMessage message, String? messageId) async {
    final String? type = message.data['type'];
    final String? coins =  message.data['coins'];
    final String? couponsCount = message.data['couponsCount'];

    final accessToken = await _secureStorage.read(key: SharedPreferenceKeys.accessTokenKey);
    if (accessToken != null) {
      // if (type == Constant.notiSpin) {
      //   final saveData = sl<SaveSecureDataUseCase>();
      //   await saveData(key: SharedPreferenceKeys.spinConfigId, value: spinConfigId ?? "");
      //   await saveData(key: SharedPreferenceKeys.userDefaultCityId, value: defaultCityId ?? "");
      //
      //   if (messageId != null) {
      //     await this.deleteNotificationById(messageId);
      //   }
      //   if(sl<DialogService>().navigatorKey.currentContext != null){
      //     showDialog(context: sl<DialogService>().navigatorKey.currentContext!, builder: (BuildContext context) => const SpinWheelDialog());
      //   }
      // }else{
        sl<DialogService>().navigatorKey.currentContext?.push(AppRoutes.notifications, extra: {
          'type': type,
          'messageId': messageId,
          'coins': coins,
          'couponsCount': couponsCount,
        });
     // }
    }
  }


  Future<void> _checkForInitialMessage() async {
    final initialMessage = await _fcm.getInitialMessage();
    if (initialMessage != null) {
      if (kDebugMode) {
        print('Got an initial message: ${initialMessage.messageId}');
      }
      final accessToken = await _secureStorage.read(key: SharedPreferenceKeys.accessTokenKey);
      if (accessToken != null) {
        // Add the notification from the initial message to our list.
        addNotification(initialMessage);
      }

    }
  }


  Future<String?> getToken() async {
    try {
      final token = await _fcm.getToken();
      return token;
    } catch (e) {
      if (kDebugMode) {
        print("Error getting FCM token: $e");
      }
      return null;
    }
  }


  Future<void> deleteNotificationById(String messageId) async {
    final notificationId = messageId.hashCode;
    await _localNotificationsPlugin.cancel(notificationId);
    final jsonString = await sl<ReadSecureDataUseCase>()(key: SharedPreferenceKeys.notifications);

    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      jsonList.removeWhere((item) => item['messageId'] == messageId);
      final saveData = sl<SaveSecureDataUseCase>();
      await saveData(key: SharedPreferenceKeys.notifications, value: jsonEncode(jsonList));
      await getNotifications();
    }
  }

  /// Marks a notification as shown (popup has been displayed)
  /// This prevents the notification from being clickable and excludes it from count
  Future<void> markNotificationAsShown(String messageId) async {
    final jsonString = await sl<ReadSecureDataUseCase>()(key: SharedPreferenceKeys.notifications);

    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      final index = jsonList.indexWhere((item) => item['messageId'] == messageId);
      if (index != -1) {
        jsonList[index]['isShown'] = true;
        final saveData = sl<SaveSecureDataUseCase>();
        await saveData(key: SharedPreferenceKeys.notifications, value: jsonEncode(jsonList));
        await getNotifications();
      }
    }
  }
  Future<void> _initializeLocalNotifications() async {
    // Settings for Android. The icon should be a valid drawable resource.
    const androidInitializationSettings =
    AndroidInitializationSettings("@mipmap/ic_launcher");
    // Settings for iOS.
    const darwinInitializationSettings = DarwinInitializationSettings();

    const initializationSettings = InitializationSettings(
      android: androidInitializationSettings,
      iOS: darwinInitializationSettings,
    );

    await _localNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        if (response.payload != null && response.payload!.isNotEmpty) {
          final Map<String, dynamic> data = jsonDecode(response.payload!);
          final String? messageId = data['messageId'] as String?;
          final message = RemoteMessage(data: data);
          _handleNotificationClick(message, messageId);
        }
      },
    );
  }

  /// Requests notification permissions from the user.
  /// On iOS, this will prompt the user. On Android 13+, it will also prompt.
  /// On older Android versions, permission is granted by default.
  Future<void> _requestPermissions() async {
    final settings = await _fcm.requestPermission();
    if (kDebugMode) {
      print('User granted permission: ${settings.authorizationStatus}');
    }
  }

  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    final messageId = message.messageId;
    if (notification == null || messageId == null) return;

    // 1. Create a mutable copy of the original data payload.
    final payloadData = Map<String, dynamic>.from(message.data);

    // 2. 🎯 Manually insert the messageId into our new map.
    payloadData['messageId'] = messageId;

    const androidNotificationDetails = AndroidNotificationDetails(
      'fayda_notification',
      'Loyal For Locals',
      channelDescription: 'This channel is used for important FaydaMx notifications.',
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
    );

    const iosNotificationDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: iosNotificationDetails,
    );

    final accessToken = await _secureStorage.read(key: SharedPreferenceKeys.accessTokenKey);
    if (accessToken != null) {
      await _localNotificationsPlugin.show(
        messageId.hashCode,
        notification.title,
        notification.body,
        notificationDetails,
        payload: jsonEncode(payloadData),
      );
    }
  }
}
