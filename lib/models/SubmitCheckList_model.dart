class SubmitCheckListModel {
  final int FamilyID;
  final String message;

  SubmitCheckListModel({
    required this.FamilyID,
    required this.message,
  });

  factory SubmitCheckListModel.fromJson(Map<String, dynamic> json) {
    return SubmitCheckListModel(
      FamilyID: json['FamilyID']  ??0,
      message: json['message'] as String? ?? '',
    );
  }
}
