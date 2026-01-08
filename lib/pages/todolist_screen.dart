import 'package:flutter/material.dart';
import 'package:todo_app/conroller/addlist_controller.dart';

class ToDoScreen extends StatefulWidget {
  const ToDoScreen({super.key});

  @override
  State<ToDoScreen> createState() => _ToDoScreenState();
}

class _ToDoScreenState extends State<ToDoScreen> {
  TextEditingController taskController = TextEditingController();
  final AddListController controller = AddListController();
  bool isText = false;
  @override
  void dispose() {
    taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('To Do List', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: TextField(
              controller: taskController,
              onChanged: (value) {
                setState(() {
                  isText = value.trim().isNotEmpty;
                });
              },
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.blue, width: 2.0),
                ),
                suffixIcon: Icon(Icons.task_rounded, color: Colors.blue),
                labelText: 'Add Task Here',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),

          TextButton(
            style: TextButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              backgroundColor: isText ? Colors.blue : Colors.grey,
              foregroundColor: Colors.white,
            ),
            onPressed: isText
                ? () {
                    if (controller.todoLists.any(
                      (item) =>
                          item.task.toLowerCase() ==
                          taskController.text.trim().toLowerCase(),
                    )) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          backgroundColor: Colors.red,
                          content: Text('Task already exists'),
                        ),
                      );
                      return;
                    }

                    setState(() {
                      controller.addList(taskController.text.trim(), 'Task');
                      taskController.clear();
                      isText = false;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        backgroundColor: Colors.blue,
                        content: Text('Task added successfully'),
                      ),
                    );
                  }
                : null,
            child: Text("Add Task"),
          ),

          SizedBox(height: 20),

          controller.todoLists.isEmpty
              ? Center(child: Text('No tasks added yet.'))
              : Expanded(
                  child: ListView.builder(
                    itemCount: controller.todoLists.length,
                    itemBuilder: (context, index) {
                      var item = controller.todoLists[index];
                      return Card.outlined(
                        color: Colors.white,

                        shadowColor: Colors.amber,
                        margin: EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 5,
                        ),
                        child: ListTile(
                          title: Text(item.taskName),
                          subtitle: Text(
                            item.task,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),

                          trailing: IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                controller.deleteList(index);
                              });
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  backgroundColor: Colors.red,
                                  content: Text('Task deleted successfully'),
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }
}
