class getAllTasksModel {
  late bool success;
  late VolunteerTasksData data;
  late Map<String, dynamic> filters;
  late String message;

  getAllTasksModel.fromJson(Map<String, dynamic> json) {
    success = json['success'] ?? false;
    message = json['message'] ?? '';
    filters = json['filters'] ?? {};
    data = VolunteerTasksData.fromJson(json['data'] ?? {});
  }
}

class VolunteerTasksData {
  late List<VolunteerTask> tasks;
  late int totalCount;

  VolunteerTasksData.fromJson(Map<String, dynamic> json) {
    totalCount = json['total_count'] ?? 0;

    tasks = [];
    if (json['tasks'] != null && json['tasks'] is List) {
      for (var element in json['tasks']) {
        tasks.add(VolunteerTask.fromJson(element));
      }
    }
  }
}

class VolunteerTask {
  late int id;
  late int taskId;
  late int volunteerId;
  late int programId;
  late String status;
  late String assignedAt;
  late String? startedAt;
  late String? completedAt;
  late String createdAt;
  late String updatedAt;
  late ProgramInfo programInfo;
  late VolunteerInfo volunteerInfo;
  late UserInfo userInfo;
  late TaskDetails taskDetails;

  VolunteerTask.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    taskId = json['task_id'] ?? 0;
    volunteerId = json['volunteer_id'] ?? 0;
    programId = json['program_id'] ?? 0;
    status = json['status'] ?? '';
    assignedAt = json['assigned_at'] ?? '';
    startedAt = json['started_at'];
    completedAt = json['completed_at'];
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';

    programInfo = ProgramInfo.fromJson(json['program_info'] ?? {});
    volunteerInfo = VolunteerInfo.fromJson(json['volunteer_info'] ?? {});
    userInfo = UserInfo.fromJson(json['user_info'] ?? {});
    taskDetails = TaskDetails.fromJson(json['task_details'] ?? {});
  }
}

class ProgramInfo {
  late int id;
  late String name;
  late String description;

  ProgramInfo.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    name = json['name'] ?? '';
    description = json['description'] ?? '';
  }
}

class VolunteerInfo {
  late int id;
  late String fullName;
  late String age;
  late String gender;
  late String nationalId;
  late String sector;

  VolunteerInfo.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    fullName = json['full_name'] ?? '';
    age = json['age'] ?? '';
    gender = json['gender'] ?? '';
    nationalId = json['national_id'] ?? '';
    sector = json['sector'] ?? '';
  }
}

class UserInfo {
  late int id;
  late String? email;
  late String phone;

  UserInfo.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    email = json['email'];
    phone = json['phone'] ?? '';
  }
}

class TaskDetails {
  late int id;
  late String title;
  late String description;
  late String? priority;
  late String dueDate;

  TaskDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    title = json['title'] ?? '';
    description = json['description'] ?? '';
    priority = json['priority'];
    dueDate = json['due_date'] ?? '';
  }
}