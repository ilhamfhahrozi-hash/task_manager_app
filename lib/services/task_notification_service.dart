import 'database_service.dart';
import 'notification_service.dart';


class TaskNotificationService {


  static Future<void> checkDeadline() async {


    final db =
        DatabaseService();


    final tasks =
        await db.getTasks();



    final now =
        DateTime.now();



    for (var task in tasks) {


      if (task.deadline == "-") {
        continue;
      }


      try {


        final deadline =
            DateTime.parse(
              task.deadline,
            );


        final difference =
            deadline
                .difference(now)
                .inDays;



        if (difference <= 1 &&
            task.isDone == false) {


          await NotificationService
              .showTaskNotification(

            "Deadline Dekat",

            "${task.title} segera diselesaikan",

          );


        }


      } catch(e) {


        continue;


      }


    }


  }


}