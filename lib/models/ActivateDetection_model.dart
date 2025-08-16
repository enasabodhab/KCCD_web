class ActivateDetectionModel {
  late String message;
  late int tasksCreated;
  late int teamsCreated;
  late int averageFamiliesPerTeam;
  late List<InspectionDetailModel> details;

  ActivateDetectionModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] ?? '';
    tasksCreated = json['tasks_created'] ?? 0;
    teamsCreated = json['teams_created'] ?? 0;
    averageFamiliesPerTeam = json['average_families_per_team'] ?? 0;

    details = [];
    if (json['details'] != null) {
      for (var element in json['details']) {
        details.add(InspectionDetailModel.fromJson(element));
      }
    }
  }
}

class InspectionDetailModel {
  late int taskId;
  late String type;
  late String targetName;
  late List<String> volunteersAssigned;
  late int teamIndex;

  InspectionDetailModel.fromJson(Map<String, dynamic> json) {
    taskId = json['TaskID'] ?? 0;
    type = json['Type'] ?? '';
    targetName = json['TargetName'] ?? '';
    volunteersAssigned = [];
    if (json['VolunteersAssigned'] != null) {
      volunteersAssigned = List<String>.from(json['VolunteersAssigned']);
    }
    teamIndex = json['TeamIndex'] ?? 0;
  }
}
