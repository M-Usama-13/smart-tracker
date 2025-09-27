// import 'package:dosebuddy/resources/general_imports.dart';
// import 'package:timezone/timezone.dart' as tz;
// import 'package:timezone/data/latest_all.dart' as tz;

// class NotificationService {
//   static final FlutterLocalNotificationsPlugin
//   _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
//   static final FirebaseMessaging _firebaseMessaging =
//       FirebaseMessaging.instance;

//   static void initialize() async {
//     // Initialize local notifications
//     const InitializationSettings initializationSettings =
//         InitializationSettings(
//           android: AndroidInitializationSettings('@mipmap/launcher_icon'),
//           iOS: DarwinInitializationSettings(),
//         );
//     _flutterLocalNotificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse:
//           (NotificationResponse notificationResponse) async {
//             if (notificationResponse.payload != null) {
//               debugPrint(
//                 'notification payload: ${notificationResponse.payload}',
//               );
//             }
//           },
//     );

//     // Initialize Firebase messaging
//     _firebaseMessaging.requestPermission(
//       sound: true,
//       badge: true,
//       alert: true,
//       provisional: false,
//     );

//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       print("Got a message whilst in the foreground!");

//       // If the message contains a notification payload, display it
//       if (message.notification != null) {
//         print('Message also contained a notification: ${message.notification}');
//         displayNotification(
//           title: message.notification!.title ?? '',
//           body: message.notification!.body ?? '',
//         );
//       }
//     });

//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       print('A new onMessageOpenedApp event was published!');
//     });

//     tz.initializeTimeZones();
//   }

//   static Future<void> displayNotification({
//     required String title,
//     required String body,
//   }) async {
//     const AndroidNotificationDetails androidPlatformChannelSpecifics =
//         AndroidNotificationDetails(
//           'important_notifications',
//           'My Channel',
//           importance: Importance.max,
//           priority: Priority.high,
//           ticker: 'ticker',
//           color: AppColors.yellow,
//         );
//     const DarwinNotificationDetails iosDetails = DarwinNotificationDetails();
//     const NotificationDetails platformChannelSpecifics = NotificationDetails(
//       android: androidPlatformChannelSpecifics,
//       iOS: iosDetails,
//     );
//     await _flutterLocalNotificationsPlugin.show(
//       0,
//       title,
//       body,
//       platformChannelSpecifics,
//       payload: 'item x',
//     );
//   }

//   static Future<void> scheduleNotification({
//     required int id,
//     required String title,
//     required String body,
//     required DateTime scheduledTime,
//   }) async {
//     const AndroidNotificationDetails androidPlatformChannelSpecifics =
//         AndroidNotificationDetails(
//           'important_notifications',
//           'My Channel',
//           importance: Importance.max,
//           priority: Priority.high,
//           ticker: 'ticker',
//         );
//     const NotificationDetails platformChannelSpecifics = NotificationDetails(
//       android: androidPlatformChannelSpecifics,
//     );
//     await _flutterLocalNotificationsPlugin.zonedSchedule(
//       id,
//       title,
//       body,
//       tz.TZDateTime.from(scheduledTime, tz.local),
//       platformChannelSpecifics,
//       androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//       // uiLocalNotificationDateInterpretation:
//       //     UILocalNotificationDateInterpretation.absoluteTime,
//     );
//   }

//   static Future<void> removeNotification(int id) async {
//     await _flutterLocalNotificationsPlugin.cancel(id);
//   }
// }
