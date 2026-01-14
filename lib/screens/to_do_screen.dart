import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasky/models/task_model.dart';
import 'package:tasky/widgets/tasks_list_widget.dart';

class ToDoScreen extends StatefulWidget {
  const ToDoScreen({super.key});

  @override
  State<ToDoScreen> createState() => _ToDoScreenState();
}

class _ToDoScreenState extends State<ToDoScreen> {
  List<TaskModel> task = [];
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  void _loadTasks() async {
    setState(() {
      isLoading = true;
    });
    Future.delayed(Duration(milliseconds: 500)); // Simulate loading delay
    final prefs = await SharedPreferences.getInstance();
    final tasksString = prefs.getString('tasks') ?? '[]';

    List<TaskModel> tasks = [];
    try {
      final taskAfterDecode = jsonDecode(tasksString) as List<dynamic>;
      tasks = taskAfterDecode
          .map((e) => TaskModel.fromJson(e as Map<String, dynamic>))
          .toList();
      tasks = tasks.where((task) => task.isCompleted == false).toList();
    } catch (e) {
      // If decoding fails, keep tasks as an empty list
      tasks = [];
    }

    setState(() {
      task = tasks;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(18.0),
          child: Text('To Do Tasks', style: TextStyle(fontSize: 24)),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: isLoading
                ? Center(child: CircularProgressIndicator())
                : TasksListWidget(
                    message: "no to do tasks found",
                    task: task,
                    onChanged: (bool? value, int? index) async {
                      setState(() {
                        task[index!].isCompleted = value ?? false;
                      });
                      final prefs = await SharedPreferences.getInstance();
                      final allTasks = prefs.getString('tasks');
                      if (allTasks != null) {
                        final decodedTasks =
                            jsonDecode(allTasks) as List<dynamic>;
                        final updatedTasks = decodedTasks.map((e) {
                          final taskMap = e as Map<String, dynamic>;
                          if (taskMap['id'] == task[index!].id) {
                            taskMap['isCompleted'] = value ?? false;
                          }
                          return taskMap;
                        }).toList();
                        String tasksEncode = jsonEncode(updatedTasks);
                        await prefs.setString('tasks', tasksEncode);
                      }
                      _loadTasks();
                    },
                  ),
          ),
        ),
      ],
    );
  }
}
