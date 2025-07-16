class GetVolunteerTasksForAdminModel {
  late int count;
  late List<VolunteerTaskModel> tasks;

  GetVolunteerTasksForAdminModel.fromJson(Map<String, dynamic> json) {
    count = json['count'] ?? 0;
    tasks = [];

    if (json['tasks'] != null) {
      tasks = List<VolunteerTaskModel>.from(
        json['tasks'].map((task) => VolunteerTaskModel.fromJson(task)),
      );
    }
  }
}

class VolunteerTaskModel {
  late int volunteerId;
  late String volunteerName;
  late int taskId;
  String? taskTitle;
  String? taskDescription;
  String? dueDate;
  late String status;
  late String assignedAt;
  String? startedAt;
  String? completedAt;

  VolunteerTaskModel.fromJson(Map<String, dynamic> json) {
    volunteerId = json['volunteer_id'] ?? 0;
    volunteerName = json['volunteer_name'] ?? '';
    taskId = json['task_id'] ?? 0;
    taskTitle = json['task_title'];
    taskDescription = json['task_description'];
    dueDate = json['due_date'];
    status = json['status'] ?? '';
    assignedAt = json['assigned_at'] ?? '';
    startedAt = json['started_at'];
    completedAt = json['completed_at'];
  }
}
