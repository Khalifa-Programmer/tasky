import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasky/models/task_model.dart';
import 'package:tasky/screens/add_task_screen.dart';
import 'package:tasky/widgets/tasks_list_widget.dart';
import 'package:tasky/widgets/high_priority_tasks_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<TaskModel> task = [];
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    _loadName();
    _loadTasks();
  }

  String fullName = '';

  void _loadName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      fullName = prefs.getString('fullName') ?? 'Guest';
    });
  }

  void _loadTasks() async {
    setState(() {
      isLoading = true;
    });
    //Future.delayed( Duration(milliseconds: 500)); // Simulate loading delay
    final prefs = await SharedPreferences.getInstance();
    final tasksString = prefs.getString('tasks') ?? '[]';
    print("Loaded Tasks String: $tasksString");
    List<TaskModel> tasks = [];
    try {
      final taskAfterDecode = jsonDecode(tasksString) as List<dynamic>;
      print("Decoded Tasks: $taskAfterDecode");
      tasks = taskAfterDecode
          .map((e) => TaskModel.fromJson(e as Map<String, dynamic>))
          .toList();
      print("Mapped Tasks: $tasks");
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
    return Scaffold(
      appBar: AppBar(title: Text('Home Screen')),
      floatingActionButton: SizedBox(
        height: 40,
        child: FloatingActionButton.extended(
          onPressed: () async {
            final bool? result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AddTaskScreen()),
            );
            if (result != null && result) _loadTasks();
          },
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: Color.fromARGB(255, 47, 230, 77),
          label: Text(
            "Add Task",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w400,
              fontSize: 16,
            ),
          ),
          icon: Icon(Icons.add, color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  //backgroundImage: AssetImage("assets/images/person.png"),
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 16, color: Colors.black),
                ),
                SizedBox(width: 20),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'Good Evening , $fullName',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Let\'s complete your tasks,\nOne task at a time.\nOne step closer.',
                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 20),
                SvgPicture.asset(
                  "assets/images/Light.svg",
                  width: 24,
                  height: 24,
                ),
              ],
            ),
            SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Yuhuu ,Your work Is ",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                  fontSize: 20,
                ),
                textAlign: TextAlign.left,
              ),
            ),
            Row(
              children: [
                Text(
                  "almost done !",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                  ),
                ),
                SizedBox(width: 8),
                SvgPicture.asset("assets/images/hi.svg", width: 24, height: 24),
              ],
            ),

            // ACHIEVED TASKS
            SizedBox(height: 10),
            Builder(
              builder: (context) {
                int totalTasks = task.length;
                int completedTasks = task.where((t) => t.isCompleted).length;
                double percentage = totalTasks > 0
                    ? completedTasks / totalTasks
                    : 0.0;

                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF242424),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Achieved Tasks",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "$completedTasks Out of $totalTasks Done",
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 50,
                            height: 50,
                            child: Transform.rotate(
                              angle: -pi / 2,
                              child: SizedBox(
                                width: 48,
                                height: 48,
                                child: CircularProgressIndicator(
                                  value: percentage,
                                  backgroundColor: Colors.grey[800],
                                  strokeWidth: 4,
                                  strokeCap: StrokeCap.round,
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                        Color(0xFF2FE64D),
                                      ),
                                ),
                              ),
                            ),
                          ),
                          Text(
                            "${(percentage * 100).toInt()}%",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 8),
            // HIGH PRIORITY TASKS
            HighPriorityTasksWidget(
              tasks: task.where((t) => t.isHighPriority).toList(),
              onChanged: (value, index) async {
                // Find the original index in the full list
                final highPriorityTasks = task
                    .where((t) => t.isHighPriority)
                    .toList();
                final targetTask = highPriorityTasks[index];
                final originalIndex = task.indexOf(targetTask);

                setState(() {
                  task[originalIndex].isCompleted = value ?? false;
                });

                final prefs = await SharedPreferences.getInstance();
                final tasksString = jsonEncode(
                  task.map((e) => e.toJson()).toList(),
                );
                await prefs.setString('tasks', tasksString);
              },
            ),
            SizedBox(height: 20),
            Expanded(
              child: isLoading
                  ? Center(child: CircularProgressIndicator())
                  : TasksListWidget(
                      message: "no data",
                      task: task,
                      onChanged: (value, index) async {
                        setState(() {
                          task[index!].isCompleted = value ?? false;
                        });
                        final prefs = await SharedPreferences.getInstance();
                        final tasksString = jsonEncode(
                          task.map((e) => e.toJson()).toList(),
                        );

                        await prefs.setString('tasks', tasksString);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
