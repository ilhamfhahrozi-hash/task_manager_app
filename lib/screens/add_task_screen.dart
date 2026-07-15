import 'package:flutter/material.dart';

import '../services/database_service.dart';
import '../services/notification_service.dart';
import '../models/task_model.dart';



class AddTaskScreen extends StatefulWidget {

  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() =>
      _AddTaskScreenState();

}



class _AddTaskScreenState extends State<AddTaskScreen> {


  final DatabaseService dbService =
      DatabaseService();



  final titleController =
      TextEditingController();


  final descriptionController =
      TextEditingController();



  DateTime? selectedDate;



  Future<void> saveTask() async {


    if (titleController.text.isEmpty) {

      return;

    }



    Task task = Task(

      title: titleController.text,

      description:
          descriptionController.text,

      deadline:
          selectedDate == null
              ? "-"
              : selectedDate
                  .toString(),

    );



    await dbService.insertTask(task);



    await NotificationService
        .showTaskNotification(

      "Tugas Baru",

      "${task.title} berhasil ditambahkan",

    );



    Navigator.pop(context);



  }





  Future<void> chooseDate() async {


    final date =
        await showDatePicker(

      context: context,

      firstDate:
          DateTime.now(),

      lastDate:
          DateTime(2030),

      initialDate:
          DateTime.now(),

    );



    if (date != null) {

      setState(() {

        selectedDate = date;

      });

    }


  }




  @override
  Widget build(BuildContext context) {


    return Scaffold(


      appBar: AppBar(

        title:
            const Text(
          "Tambah Tugas",
        ),

      ),



      body:
          Padding(

        padding:
            const EdgeInsets.all(16),


        child:
            Column(

          children: [


            TextField(

              controller:
                  titleController,

              decoration:
                  const InputDecoration(

                labelText:
                    "Judul",

              ),

            ),



            TextField(

              controller:
                  descriptionController,

              decoration:
                  const InputDecoration(

                labelText:
                    "Deskripsi",

              ),

            ),



            const SizedBox(
              height: 20,
            ),



            ElevatedButton(

              onPressed:
                  chooseDate,

              child:
                  Text(

                selectedDate == null

                    ? "Pilih Deadline"

                    : selectedDate
                        .toString(),

              ),

            ),



            const SizedBox(
              height: 20,
            ),



            ElevatedButton(

              onPressed:
                  saveTask,

              child:
                  const Text(
                "Simpan",
              ),

            ),


          ],

        ),

      ),

    );


  }


}