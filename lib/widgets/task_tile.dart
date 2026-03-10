import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../providers/task_provider.dart';

class TaskTile extends StatelessWidget {
  final Task task;

  const TaskTile({super.key, required this.task});

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<TaskProvider>(context, listen:false);

    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        leading: Checkbox(
          value: task.isCompleted,
          onChanged: (_) {
            provider.toggleTask(task);
          },
        ),
        title: Text(
          task.title,
          style: TextStyle(
              decoration: task.isCompleted
                  ? TextDecoration.lineThrough
                  : null),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () {
            provider.deleteTask(task.id);
          },
        ),
      ),
    );
  }
}