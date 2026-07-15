import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_options.dart';

import 'services/notification_service.dart';
import 'services/task_notification_service.dart';

import 'screens/home_screen.dart';
import 'screens/auth/login_screen.dart';



void main() async {


  WidgetsFlutterBinding.ensureInitialized();



  await Firebase.initializeApp(

    options:
        DefaultFirebaseOptions.currentPlatform,

  );



  await NotificationService.initialize();



  await TaskNotificationService
      .checkDeadline();



  runApp(
    const MyApp(),
  );


}





class MyApp extends StatelessWidget {


  const MyApp({super.key});



  @override
  Widget build(BuildContext context) {


    return MaterialApp(


      debugShowCheckedModeBanner:
          false,


      title:
          'Task Manager',



      theme:
          ThemeData(

        primarySwatch:
            Colors.blue,

      ),



      home:

          FirebaseAuth.instance.currentUser == null

              ? const LoginScreen()

              : const HomeScreen(),


    );


  }


}