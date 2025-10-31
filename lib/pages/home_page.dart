import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:tutorial/data/database.dart';
import 'package:tutorial/util/input_dialog_box.dart';
import 'package:tutorial/util/todo_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //ref to the hive box
  final myBox = Hive.box("mybox");
  ToDoDatabase db = ToDoDatabase();

  @override
  void initState() {
    //if first time, create default data
    if (myBox.get("TODOTASKS") == null) {
      db.createInitialData();
    } else {
      //data exists
      db.loadData();
    }
    super.initState();
  }

  //add task from input to list
  void saveNewTask() {
    setState(() {
      db.toDoTasks.add([textControlls.text, false]);
      textControlls.clear();
    });
    Navigator.of(context).pop();
    db.updateData();
  }

  //delete task
  void deleteTask(int index) {
    setState(() {
      db.toDoTasks.removeAt(index);
    });
    db.updateData();
  }

  //text controller
  TextEditingController textControlls = TextEditingController();

  void checkBoxChanged(bool? value, int index) {
    setState(() {
      db.toDoTasks[index][1] = !db.toDoTasks[index][1];
    });
    db.updateData();
  }

  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return InputDialogBox(
          controller: textControlls,
          onSave: saveNewTask,
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Do?")),
      body: ListView.builder(
        itemCount: db.toDoTasks.length,
        itemBuilder: (context, index) {
          return TodoTile(
            taskName: db.toDoTasks[index][0],
            isComplete: db.toDoTasks[index][1],
            onChanged: (value) => checkBoxChanged(value, index),
            deleteFunction: (context) => deleteTask(index),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        child: Icon(Icons.add),
      ),
    );
  }
}
