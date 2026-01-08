import 'package:todo_app/models/taskmodel.dart';

class AddListController {
  List<TaskItem> todoLists = [];

  void addList(String task , String taskName) async {
    todoLists.add(TaskItem(task: task, taskName: taskName));

    ;
  }

 

  void deleteList(int index) {
    todoLists.removeAt(index);
  }
}
