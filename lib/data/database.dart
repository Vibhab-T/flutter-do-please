import 'package:hive_flutter/hive_flutter.dart';

class ToDoDatabase {
  List toDoTasks = [];

  //ref to the box
  final myBox = Hive.box("mybox");

  //init when it's the first time ever opening this app
  void createInitialData() {
    toDoTasks = [
      ["Add a task", false],
    ];
  }

  void loadData() {
    toDoTasks = myBox.get("TODOTASKS");
  }

  void updateData() {
    myBox.put("TODOTASKS", toDoTasks);
  }
}
