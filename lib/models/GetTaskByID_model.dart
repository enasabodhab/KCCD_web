// class GetTaskByIDModel {
//   late int id;
//   late String title;
//   late String description;
//   late String dueDate;
//   late String createdBy;
//   late String assignedAt;
//   late String? startedAt;
//   late String? completedAt;
//   late String status;
//   late int totalAssigned;
//   late int inProgressCount;
//   late int doneCount;
//   late int notReadyCount;
//   late int noActionYetCount;
//
//   GetTaskByIDModel.fromJson(Map<String, dynamic> json) {
//     id = json['id'] ?? 0;
//     title = json['title'] ?? '';
//     description = json['description'] ?? '';
//     dueDate = json['due_date'] ?? '';
//     createdBy = json['created_by'] ?? '';
//     assignedAt = json['assigned_at'] ?? '';
//     startedAt = json['started_at'];
//     completedAt = json['completed_at'];
//     status = json['status'] ?? '';
//     totalAssigned = json['total_assigned'] ?? 0;
//     inProgressCount = json['in_progress_count'] ?? 0;
//     doneCount = json['done_count'] ?? 0;
//     notReadyCount = json['not_ready_count'] ?? 0;
//     noActionYetCount = json['no_action_yet_count'] ?? 0;
//   }
// }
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
  late List<VolunteerTask> volunteers;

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

    // معالجة المتطوعين
    volunteers = [];
    if (json['volunteers'] != null && json['volunteers'] is List) {
      for (var element in json['volunteers']) {
        volunteers.add(VolunteerTask.fromJson(element));
      }
    }
  }
}

class VolunteerTask {
  late int volunteerTaskId;
  late int volunteerId;
  late String fullName;
  late String age;
  late String gender;
  late String nationalId;
  late String sector;
  late String userEmail;
  late String userPhone;
  late String taskStatus;
  late String assignedAt;
  late String? startedAt;
  late String? completedAt;

  VolunteerTask.fromJson(Map<String, dynamic> json) {
    volunteerTaskId = json['volunteer_task_id'] ?? 0;
    volunteerId = json['volunteer_id'] ?? 0;
    fullName = json['full_name'] ?? '';
    age = json['age'] ?? '';
    gender = json['gender'] ?? '';
    nationalId = json['national_id'] ?? '';
    sector = json['sector'] ?? '';
    userEmail = json['user_email'] ?? '';
    userPhone = json['user_phone'] ?? '';
    taskStatus = json['task_status'] ?? '';
    assignedAt = json['assigned_at'] ?? '';
    startedAt = json['started_at'];
    completedAt = json['completed_at'];
  }
}