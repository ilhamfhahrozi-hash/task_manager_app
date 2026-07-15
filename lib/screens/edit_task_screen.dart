import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/database_service.dart';


class EditTaskScreen extends StatefulWidget {

  final Task task;

  const EditTaskScreen({
    super.key,
    required this.task,
  });


  @override
  State<EditTaskScreen> createState() =>
      _EditTaskScreenState();

}



class _EditTaskScreenState extends State<EditTaskScreen> {


  final DatabaseService dbService = DatabaseService();


  late TextEditingController titleController;
  late TextEditingController descriptionController;



  @override
  void initState() {

    super.initState();


    titleController = TextEditingController(
      text: widget.task.title,
    );


    descriptionController = TextEditingController(
      text: widget.task.description,
    );

  }





  @override
  Widget build(BuildContext context) {


    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Edit Tugas',
        ),

      ),



      body: Padding(

        padding: const EdgeInsets.all(16),


        child: Column(


          children: [



            TextField(

              controller: titleController,

              decoration: const InputDecoration(

                labelText: 'Judul Tugas',

                border: OutlineInputBorder(),

              ),

            ),




            const SizedBox(
              height: 15,
            ),




            TextField(

              controller: descriptionController,

              maxLines: 3,


              decoration: const InputDecoration(

                labelText: 'Deskripsi',

                border: OutlineInputBorder(),

              ),

            ),





            const SizedBox(
              height: 20,
            ),





            ElevatedButton(


              onPressed: () async {



                Task updatedTask = Task(


                  id: widget.task.id,


                  title: titleController.text,


                  description: descriptionController.text,


                  deadline: widget.task.deadline,


                  isDone: widget.task.isDone,


                );




                await dbService.updateTask(
                  updatedTask,
                );



                Navigator.pop(context);



              },



              child: const Text(
                'Update',
              ),



            ),



          ],

        ),

      ),

    );

  }


}