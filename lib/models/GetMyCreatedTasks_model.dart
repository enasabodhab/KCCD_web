class GetMyCreatedTasksModel {
  late int count;
  late List<TaskModel> tasks;

  GetMyCreatedTasksModel.fromJson(Map<String, dynamic> json) {
    count = json['count'] ?? 0;
    tasks = [];

    if (json['tasks'] != null) {
      for (var item in json['tasks']) {
        tasks.add(TaskModel.fromJson(item));
      }
    }
  }
}
class TaskModel {
  late int id;
  late String title;
  late String description;
  late String dueDate;
  String? assignedAt;
  String? startedAt;
  String? completedAt;
  late String status;
  late String createdBy;
  late int totalAssigned;
  late int inProgressCount;
  late int doneCount;
  late int notReadyCount;
  late int noActionYetCount;

  TaskModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    title = json['title'] ?? '';
    description = json['description'] ?? '';
    dueDate = json['due_date'] ?? '';
    assignedAt = json['assigned_at'];
    startedAt = json['started_at'];
    completedAt = json['completed_at'];
    status = json['status'] ?? '';
    createdBy = json['created_by'] ?? '';
    totalAssigned = json['total_assigned'] ?? 0;
    inProgressCount = json['in_progress_count'] ?? 0;
    doneCount = json['done_count'] ?? 0;
    notReadyCount = json['not_ready_count'] ?? 0;
    noActionYetCount = json['no_action_yet_count'] ?? 0;
  }
}
