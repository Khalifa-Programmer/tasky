class TaskModel {
  final String name;
  final String description;
  final bool isHighPriority;
  bool isCompleted;

  TaskModel({
    required this.name,
    required this.description,
    required this.isHighPriority,
    this.isCompleted = false,
  });
  

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'isHighPriority': isHighPriority,
      'isCompleted': isCompleted,
    };
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      name: json['name'],
      description: json['description'],
      isHighPriority: json['isHighPriority'],
      isCompleted: json['isCompleted'] ?? false,
    );
  }
}
