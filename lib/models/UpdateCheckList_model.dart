class UpdateCheckListModel {
  final int FamilyID;
  final String message;

  UpdateCheckListModel({
    required this.FamilyID,
    required this.message,
  });

  factory UpdateCheckListModel.fromJson(Map<String, dynamic> json) {
    return UpdateCheckListModel(
      FamilyID: json['FamilyID']  ??0,
      message: json['message'] as String? ?? '',
    );
  }
}
