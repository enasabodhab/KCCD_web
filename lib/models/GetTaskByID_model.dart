class GetTaskByIDModel {
  late int id;
  late String title;
  late String description;
  late String dueDate;
  late String createdBy;
  late String assignedAt;
  late String? startedAt;
  late String? completedAt;
  late String status;
  late int totalAssigned;
  late int inProgressCount;
  late int doneCount;
  late int notReadyCount;
  late int noActionYetCount;

  GetTaskByIDModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    title = json['title'] ?? '';
    description = json['description'] ?? '';
    dueDate = json['due_date'] ?? '';
    createdBy = json['created_by'] ?? '';
    assignedAt = json['assigned_at'] ?? '';
    startedAt = json['started_at'];
    completedAt = json['completed_at'];
    status = json['status'] ?? '';
    totalAssigned = json['total_assigned'] ?? 0;
    inProgressCount = json['in_progress_count'] ?? 0;
    doneCount = json['done_count'] ?? 0;
    notReadyCount = json['not_ready_count'] ?? 0;
    noActionYetCount = json['no_action_yet_count'] ?? 0;
  }
}
