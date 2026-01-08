import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasky/models/task_model.dart';
import 'package:tasky/screens/add_task_screen.dart';
import 'package:tasky/screens/main_screen.dart';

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
    //await Future.delayed(Duration(seconds: 5));
    final prefs = await SharedPreferences.getInstance();
    final tasksString = prefs.getString('tasks') ?? '[]';
    if (tasksString.isNotEmpty) {
      final taskAfterDecode = jsonDecode(tasksString) as List<dynamic>;
      final tasks = taskAfterDecode
          .map((e) => TaskModel.fromJson(e as Map<String, dynamic>))
          .toList();
      setState(() {
        task = tasks;
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF181818),
      appBar: AppBar(title: Text('Home Screen')),
      floatingActionButton: SizedBox(
        height: 40,
        child: FloatingActionButton.extended(
          onPressed: () async {
          final bool? result =  await Navigator.push(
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
            SizedBox(height: 10),
            Text(
              "My Tasks",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 8),
            Expanded(
              child: isLoading ? 
              Center(child: 
              //CircularProgressIndicator()
              Text("no tasks found", style: TextStyle(color: Colors.white),
              )) 
              //--- ListView.builder(
              : ListView.separated(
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
                            // Handle checkbox state change
                            setState(() {
                              currentTask.isCompleted = value ?? false;
                            });
                  
                            // Update the task in shared preferences
                            final prefs =
                                await SharedPreferences.getInstance();
                            final updatedTask = task
                                .map((t) => t.toJson())
                                .toList();
                            prefs.setString('tasks', jsonEncode(updatedTask));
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
                            color: currentTask.isCompleted
                                ? Colors.grey
                                : Colors.white,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
