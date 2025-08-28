// class ActivateDetectionModel {
//   late String message;
//   late int tasksCreated;
//   late int teamsCreated;
//   late int averageFamiliesPerTeam;
//   late List<InspectionDetailModel> details;
//
//   ActivateDetectionModel.fromJson(Map<String, dynamic> json) {
//     message = json['message'] ?? '';
//     tasksCreated = json['tasks_created'] ?? 0;
//     teamsCreated = json['teams_created'] ?? 0;
//     averageFamiliesPerTeam = json['average_families_per_team'] ?? 0;
//
//     details = [];
//     if (json['details'] != null) {
//       for (var element in json['details']) {
//         details.add(InspectionDetailModel.fromJson(element));
//       }
//     }
//   }
// }
//
// class InspectionDetailModel {
//   late int taskId;
//   late String type;
//   late String targetName;
//   late List<String> volunteersAssigned;
//   late int teamIndex;
//
//   InspectionDetailModel.fromJson(Map<String, dynamic> json) {
//     taskId = json['TaskID'] ?? 0;
//     type = json['Type'] ?? '';
//     targetName = json['TargetName'] ?? '';
//     volunteersAssigned = [];
//     if (json['VolunteersAssigned'] != null) {
//       volunteersAssigned = List<String>.from(json['VolunteersAssigned']);
//     }
//     teamIndex = json['TeamIndex'] ?? 0;
//   }
// }
class ActivateDetectionModel {
  late String message;
  late DetectionStats stats;
  late List<DetectionTask> tasks;

  ActivateDetectionModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] ?? '';
    stats = DetectionStats.fromJson(json['stats'] ?? {});

    tasks = [];
    if (json['tasks'] != null && json['tasks'] is List) {
      for (var element in json['tasks']) {
        tasks.add(DetectionTask.fromJson(element));
      }
    }
  }
}

class DetectionStats {
  late int totalTasks;
  late int familiesTasks;
  late int sponsorshipRequestsTasks;
  late int teamsCount;
  late int avgTasksPerTeam;

  DetectionStats.fromJson(Map<String, dynamic> json) {
    totalTasks = json['total_tasks'] ?? 0;
    familiesTasks = json['families_tasks'] ?? 0;
    sponsorshipRequestsTasks = json['sponsorship_requests_tasks'] ?? 0;
    teamsCount = json['teams_count'] ?? 0;
    avgTasksPerTeam = json['avg_tasks_per_team'] ?? 0;
  }
}

class DetectionTask {
  late int id;
  late String targetType;
  late String trusteeName;
  late List<String> volunteers;
  late List<VolunteerDetailed> volunteersDetailed;
  late int teamIndex;

  DetectionTask.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    targetType = json['target_type'] ?? '';
    trusteeName = json['trustee_name'] ?? '';

    volunteers = [];
    if (json['volunteers'] != null && json['volunteers'] is List) {
      volunteers = List<String>.from(json['volunteers']);
    }

    volunteersDetailed = [];
    if (json['volunteers_detailed'] != null && json['volunteers_detailed'] is List) {
      for (var element in json['volunteers_detailed']) {
        volunteersDetailed.add(VolunteerDetailed.fromJson(element));
      }
    }

    teamIndex = json['team_index'] ?? 0;
  }
}

class VolunteerDetailed {
  late int volunteerId;
  late String threePartName;

  VolunteerDetailed.fromJson(Map<String, dynamic> json) {
    volunteerId = json['volunteer_id'] ?? 0;
    threePartName = json['ThreePartName'] ?? '';
  }
}