import 'package:hive_flutter/hive_flutter.dart';

class ToDoDataBase {
  List toDoList = [];

  // reference our box 2
  final _mybox = Hive.box('mybox');

  // run this method if opening app for the first time ever
  void createInititalData() {
    toDoList = [
      ['Do Exercise', false],
      ['Pray 5 times a day', false],
    ];
  }

  // load the data from database if we have already created it

  void loadData() {
    toDoList = _mybox.get('TODOLIST');
  }

  // update the database
  void updateDataBase() {
    _mybox.put('TODOLIST', toDoList);
  }
}
