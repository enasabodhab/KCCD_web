class ClearKCCDProgramWorkTimesModel {
  late String message;

  ClearKCCDProgramWorkTimesModel({required this.message});

  ClearKCCDProgramWorkTimesModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }
}
