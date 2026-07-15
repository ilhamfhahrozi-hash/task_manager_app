import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/task_model.dart';


class DatabaseService {

  static Database? _database;


  Future<Database> get database async {

    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();

    return _database!;

  }



  Future<Database> _initDatabase() async {

    String path = join(
      await getDatabasesPath(),
      'task_manager.db',
    );


    return await openDatabase(

      path,

      version: 1,

      onCreate: (db, version) async {

        await db.execute('''
          CREATE TABLE tasks(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            description TEXT,
            deadline TEXT,
            isDone INTEGER
          )
        ''');

      },

    );

  }



  // TAMBAH TASK
  Future<int> insertTask(Task task) async {

    final db = await database;

    return await db.insert(
      'tasks',
      task.toMap(),
    );

  }



  // AMBIL TASK
  Future<List<Task>> getTasks() async {

    final db = await database;

    final result = await db.query(
      'tasks',
    );


    return result
        .map((data) => Task.fromMap(data))
        .toList();

  }



  // UPDATE TASK
  Future<int> updateTask(Task task) async {

    final db = await database;


    return await db.update(

      'tasks',

      task.toMap(),

      where: 'id = ?',

      whereArgs: [
        task.id,
      ],

    );

  }



  // HAPUS TASK
  Future<int> deleteTask(int id) async {

    final db = await database;


    return await db.delete(

      'tasks',

      where: 'id = ?',

      whereArgs: [
        id,
      ],

    );

  }



  // UPDATE STATUS SELESAI
  Future<int> updateTaskStatus(
      int id,
      bool isDone,
  ) async {

    final db = await database;


    return await db.update(

      'tasks',

      {
        'isDone': isDone ? 1 : 0,
      },

      where: 'id = ?',

      whereArgs: [
        id,
      ],

    );

  }


}