import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/task_model.dart';
import '../services/database_service.dart';
import 'add_task_screen.dart';
import 'edit_task_screen.dart';
import 'auth/login_screen.dart';


class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();

}



class _HomeScreenState extends State<HomeScreen> {

  final DatabaseService dbService = DatabaseService();

  final User? user = FirebaseAuth.instance.currentUser;


  List<Task> tasks = [];
  List<Task> filteredTasks = [];


  final TextEditingController searchController =
      TextEditingController();



  @override
  void initState() {

    super.initState();

    loadTasks();

  }



  Future<void> loadTasks() async {

    final data = await dbService.getTasks();


    setState(() {

      tasks = data;

      filteredTasks = data;

    });

  }



  void searchTask(String value) {


    final result = tasks.where((task) {


      return task.title
          .toLowerCase()
          .contains(
            value.toLowerCase(),
          );


    }).toList();



    setState(() {

      filteredTasks = result;

    });


  }



  Future<void> deleteTask(int id) async {

    await dbService.deleteTask(id);

    loadTasks();

  }



  Future<void> updateStatus(Task task) async {


    await dbService.updateTaskStatus(

      task.id!,

      !task.isDone,

    );


    loadTasks();

  }





  @override
  Widget build(BuildContext context) {


    return Scaffold(


      appBar: AppBar(


        title: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            const Text(
              "Task Manager",
            ),

            Text(

              user?.email ?? "",

              style: const TextStyle(
                fontSize: 12,
              ),

            ),

          ],

        ),



        actions: [


          IconButton(

            icon: const Icon(
              Icons.logout,
            ),


            onPressed: () async {


              await FirebaseAuth.instance.signOut();


              Navigator.pushAndRemoveUntil(

                context,

                MaterialPageRoute(

                  builder: (context) =>
                      const LoginScreen(),

                ),

                (route) => false,

              );


            },

          )


        ],


      ),



      body: Column(


        children: [


          Padding(

            padding:
                const EdgeInsets.all(10),


            child: TextField(


              controller:
                  searchController,


              onChanged:
                  searchTask,


              decoration:
                  const InputDecoration(


                hintText:
                    "Cari tugas...",


                prefixIcon:
                    Icon(Icons.search),


                border:
                    OutlineInputBorder(),


              ),


            ),


          ),



          Expanded(


            child: filteredTasks.isEmpty


                ? const Center(

                    child: Text(
                      "Belum ada tugas",
                    ),

                  )



                : ListView.builder(


                    itemCount:
                        filteredTasks.length,


                    itemBuilder:
                        (context,index) {


                      final task =
                          filteredTasks[index];



                      return Card(


                        margin:
                            const EdgeInsets.all(8),



                        child: ListTile(



                          leading:
                              Checkbox(


                            value:
                                task.isDone,


                            onChanged:
                                (_) {


                              updateStatus(
                                task,
                              );


                            },


                          ),



                          title:
                              Text(


                            task.title,


                            style:
                                TextStyle(


                              fontWeight:
                                  FontWeight.bold,


                              decoration:


                                  task.isDone


                                      ? TextDecoration
                                          .lineThrough


                                      : TextDecoration
                                          .none,


                            ),


                          ),



                          subtitle:
                              Column(


                            crossAxisAlignment:
                                CrossAxisAlignment.start,


                            children: [


                              Text(
                                task.description,
                              ),


                              const SizedBox(
                                height: 5,
                              ),


                              Text(

                                "Deadline: ${task.deadline}",


                                style:
                                    const TextStyle(
                                  fontSize: 12,
                                ),

                              ),


                            ],


                          ),




                          trailing:
                              Row(


                            mainAxisSize:
                                MainAxisSize.min,


                            children: [


                              IconButton(


                                icon:
                                    const Icon(
                                  Icons.edit,
                                ),



                                onPressed:
                                    () async {


                                  await Navigator.push(


                                    context,


                                    MaterialPageRoute(


                                      builder:
                                          (_) =>
                                              EditTaskScreen(
                                                task: task,
                                              ),


                                    ),


                                  );


                                  loadTasks();


                                },


                              ),




                              IconButton(


                                icon:
                                    const Icon(
                                  Icons.delete,
                                ),


                                onPressed:
                                    () {


                                  deleteTask(
                                    task.id!,
                                  );


                                },


                              ),



                            ],


                          ),



                        ),


                      );


                    },


                  ),


          ),


        ],


      ),




      floatingActionButton:
          FloatingActionButton(


        child:
            const Icon(
          Icons.add,
        ),


        onPressed:
            () async {


          await Navigator.push(


            context,


            MaterialPageRoute(


              builder:
                  (_) =>
                      const AddTaskScreen(),


            ),


          );


          loadTasks();


        },


      ),


    );


  }


}