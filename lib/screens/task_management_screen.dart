
// Task management screen
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:time_tracker/models/task.dart';
import 'package:time_tracker/providers/task_provider.dart';
import '../widgets/add_task_dialog.dart';

class TaskManagementScreen extends StatefulWidget {
  @override 
  State<TaskManagementScreen> createState() => _TaskManagementScreen();
}

class _TaskManagementScreen extends State<TaskManagementScreen>{

  @override  
  Widget build (BuildContext contex){
    return Scaffold(
      appBar: AppBar(
        title: Text('Manage Tasks'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Consumer<TaskProvider>(
        builder:(context, provider, child) {
          return ListView.builder(
            itemCount: provider.tasks.length,
            itemBuilder: (context, index) {
              final tasks = provider.tasks[index];
              return _delListTask(tasks, provider);
            },
          );
        }
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context, 
            builder: (context) => AddTaskDialog(
              onAdd: (newTask) {
                Provider.of<TaskProvider>(context, listen: false).addTask(newTask);
                Navigator.pop(context);
              },
            )
          );
        },
       tooltip: 'Add Task',
       child: Icon(Icons.add),
      ),
    );
  }


  ListTile _delListTask(Task task, TaskProvider provider) {
    return ListTile(
      title: Text(task.name),
      trailing: IconButton(
        onPressed: () {
          provider.deleteTask(task.id);
        }, 
        icon: Icon(Icons.delete, color: Colors.red,)
      ),
    );
  }
}