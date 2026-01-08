// ignore_for_file: use_build_context_synchronously

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasky/screens/home_screen.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController taskNameController = TextEditingController();

  final TextEditingController taskDescriptionController =
      TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool isHighPriority = true;
  @override
  void dispose() {
    super.dispose();
    taskNameController.dispose();
    taskDescriptionController.dispose();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Task')),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Task Name",
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          controller: taskNameController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: 'Enter task name',
                            contentPadding: EdgeInsets.all(12.0),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a task name';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Task Description",
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          controller: taskDescriptionController,
                          maxLines: 4,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: 'Enter task description',
                            contentPadding: EdgeInsets.all(12.0),
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "High Priority",
                              style: TextStyle(fontSize: 16),
                            ),
                            // like as work mainAxisAlignment: MainAxisAlignment.end,or mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //Spacer(),
                            Switch(
                              value: isHighPriority,
                              onChanged: (bool value) {
                                setState(() {
                                  isHighPriority = value;
                                });
                              },
                              activeTrackColor: Colors.green,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () async {
                    String taskName = taskNameController.text;
                    String taskDescription = taskDescriptionController.text;
                    if (_formKey.currentState?.validate() ?? false) {
                      final task = <String, dynamic>{
                        'name': taskName,
                        'description': taskDescription,
                        'isHighPriority': isHighPriority,
                      };

                      final pref = await SharedPreferences.getInstance();
                      List<dynamic> tasks = [];
                      final existingTasksString = pref.getString('tasks');
                      if (existingTasksString != null) {
                        tasks = jsonDecode(existingTasksString);
                      }
                      tasks.add(task);
                      String tasksEncode = jsonEncode(tasks);
                      await pref.setString('tasks', tasksEncode);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Task "$taskName" added!')),
                      );
                      Navigator.of(context).pop(true);
                      /*Navigator.pushReplacement(context, 
                      MaterialPageRoute(builder: 
                      (context) => const HomeScreen()) );*/
                    }
                    // Optionally, clear the text fields after adding the task
                    taskNameController.clear();
                    taskDescriptionController.clear();
                  },
                  icon: Icon(Icons.add, color: Colors.white,size: 25,),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.0,
                      vertical: 8.0,
                    ),
                    backgroundColor: Colors.green,
                    fixedSize: Size(MediaQuery.sizeOf(context).width, 40),
                  ),
                  label: Text(
                    'Add Task',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
