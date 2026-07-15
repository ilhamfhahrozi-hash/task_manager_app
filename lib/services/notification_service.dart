import 'package:flutter_local_notifications/flutter_local_notifications.dart';


class NotificationService {


  static final FlutterLocalNotificationsPlugin
      notifications =
      FlutterLocalNotificationsPlugin();



  static Future<void> initialize() async {


    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings(
          '@mipmap/ic_launcher',
        );


    const InitializationSettings settings =
        InitializationSettings(

          android: androidSettings,

        );



    await notifications.initialize(
      settings: settings,
    );



    await notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();


  }





  static Future<void> showTaskNotification(
      String title,
      String body,
  ) async {


    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(

          'task_manager_channel',

          'Task Manager',

          channelDescription:
              'Notifikasi Task Manager',

          importance:
              Importance.high,

          priority:
              Priority.high,

        );



    const NotificationDetails details =
        NotificationDetails(

          android:
              androidDetails,

        );



    await notifications.show(

      id: 1,

      title: title,

      body: body,

      notificationDetails: details,

    );


  }


}