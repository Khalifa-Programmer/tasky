import 'package:flutter/material.dart';
import 'package:tasky/models/task_model.dart';

class TasksListWidget extends StatelessWidget {
  const TasksListWidget({
    super.key,
    required this.task,
    required this.onChanged, required this.message,
  });
  final List<TaskModel> task;
  final Function(bool?, int?) onChanged;
  final String? message;

  @override
  Widget build(BuildContext context) {
    return (task.isEmpty)
                      ? Center(
                          child: Text(
                          message ?? "no tasks found",
                          style: TextStyle(color: Colors.white),
                        )) : ListView.separated(
      separatorBuilder: (context, index) => SizedBox(height: 8),
      padding: EdgeInsets.only(bottom: 80),
      itemCount: task.length,
      itemBuilder: (context, index) {
        final currentTask = task[index];
        // Build each task item , padding instead of speratorBulider
        return Container(
          alignment: Alignment.center,
          height: 56,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Color(0xFF262626),
          ),
          child: Row(
            children: [
              SizedBox(width: 8),
              Checkbox(
                value: currentTask.isCompleted,
                onChanged: (bool? value) async {
                  onChanged(value, index);
                },
                activeColor: Colors.green,
                checkColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      currentTask.name,
                      style: TextStyle(
                        color: currentTask.isCompleted
                            ? Colors.grey
                            : Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        decoration: currentTask.isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        decorationColor: Colors.red,
                        overflow: TextOverflow.ellipsis,
                      ),
                      maxLines: 1,
                    ),
                    if (currentTask.description.isNotEmpty)
                      Text(
                        currentTask.description,
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          overflow: TextOverflow.ellipsis,
                        ),
                        maxLines: 1,
                      ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.more_vert,
                  color: currentTask.isCompleted ? Colors.grey : Colors.white,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
